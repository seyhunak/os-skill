import Darwin
import EventKit
import Foundation
import UserNotifications

private let notificationCenter = UNUserNotificationCenter.current()

private struct Configuration {
    let leadTime: TimeInterval
    let lookback: TimeInterval
    let allDayHour: Int
    let includeTitle: Bool
    let soundEnabled: Bool
    let quietStart: Int?
    let quietEnd: Int?
    let selectedCalendars: Set<String>?
    let includeAllCalendarTypes: Bool
    let stateURL: URL
    let logURL: URL

    static func load() -> Configuration {
        let environment = ProcessInfo.processInfo.environment
        let leadMinutes = Int(environment["OS_CALENDAR_REMINDER_LEAD_MINUTES"] ?? "15") ?? 15
        let lookbackMinutes = Int(environment["OS_CALENDAR_REMINDER_LOOKBACK_MINUTES"] ?? "5") ?? 5
        let allDayHour = Int(environment["OS_CALENDAR_REMINDER_ALL_DAY_HOUR"] ?? "9") ?? 9
        let statePath = environment["OS_CALENDAR_REMINDER_STATE_FILE"] ?? "~/Library/Application Support/OS Calendar Reminders/state.json"
        let logPath = environment["OS_CALENDAR_REMINDER_LOG_FILE"] ?? "~/Library/Logs/OS Calendar Reminders/calendar-notifier.log"

        return Configuration(
            leadTime: TimeInterval(max(1, min(120, leadMinutes))) * 60,
            lookback: TimeInterval(max(0, min(30, lookbackMinutes))) * 60,
            allDayHour: max(0, min(23, allDayHour)),
            includeTitle: environment["OS_CALENDAR_REMINDER_INCLUDE_TITLE"].map(Self.bool) ?? false,
            soundEnabled: environment["OS_CALENDAR_REMINDER_SOUND"].map(Self.bool) ?? true,
            quietStart: Self.minutes(environment["OS_CALENDAR_REMINDER_QUIET_START"] ?? "22:00"),
            quietEnd: Self.minutes(environment["OS_CALENDAR_REMINDER_QUIET_END"] ?? "07:00"),
            selectedCalendars: Self.selectedCalendars(environment["OS_CALENDAR_REMINDER_CALENDARS"]),
            includeAllCalendarTypes: environment["OS_CALENDAR_REMINDER_INCLUDE_ALL_CALENDARS"].map(Self.bool) ?? false,
            stateURL: URL(fileURLWithPath: NSString(string: statePath).expandingTildeInPath),
            logURL: URL(fileURLWithPath: NSString(string: logPath).expandingTildeInPath)
        )
    }

    private static func bool(_ value: String) -> Bool {
        let normalized = value.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return normalized == "1" || normalized == "true" || normalized == "yes" || normalized == "on"
    }

    private static func minutes(_ value: String) -> Int? {
        let parts = value.split(separator: ":").map(String.init)
        guard parts.count == 2, let hour = Int(parts[0]), let minute = Int(parts[1]), (0 ... 23).contains(hour), (0 ... 59).contains(minute) else {
            return nil
        }
        return hour * 60 + minute
    }

    private static func selectedCalendars(_ value: String?) -> Set<String>? {
        guard let value, !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return nil
        }
        let selected = Set(value.split(separator: ",").map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty })
        return selected.isEmpty ? nil : selected
    }
}

private struct ReminderState: Codable {
    var notified: [String: Date]

    init() {
        notified = [:]
    }
}

private enum Command: String {
    case run = "--run"
    case test = "--test"
    case status = "--status"
    case requestPermissions = "--request-permissions"
    case help = "--help"
}

@main
private enum CalendarNotifier {
    private static let stateRetention: TimeInterval = 7 * 24 * 60 * 60

    static func main() {
        let arguments = Array(CommandLine.arguments.dropFirst())
        guard let rawCommand = arguments.first, let command = Command(rawValue: rawCommand) else {
            printUsage()
            Darwin.exit(2)
        }

        do {
            switch command {
            case .run:
                try run()
            case .test:
                try requestNotificationPermission()
                try sendNotification(title: "OS Calendar Reminders", body: "Test notification", identifier: "os-calendar-reminders-test")
            case .status:
                printStatus()
            case .requestPermissions:
                try requestEventPermission()
                try requestNotificationPermission()
                print("Calendar and notification permissions requested.")
            case .help:
                printUsage()
            }
        } catch {
            fputs("OS Calendar Reminders: \(error)\n", stderr)
            Darwin.exit(1)
        }
    }

    private static func run() throws {
        let configuration = Configuration.load()
        try ensureParentDirectories(for: configuration)
        try withStateLock(at: configuration.stateURL.appendingPathExtension("lock")) {
            try requestEventPermission()
            try requestNotificationPermission()

            let store = EKEventStore()
            let now = Date()
            let queryStart = now.addingTimeInterval(-24 * 60 * 60)
            let queryEnd = now.addingTimeInterval(configuration.leadTime + 24 * 60 * 60)
            let predicate = store.predicateForEvents(withStart: queryStart, end: queryEnd, calendars: nil)
            let calendars = try calendars(from: store, configuration: configuration)
            let calendarSet = Set(calendars.map(\.calendarIdentifier))
            let events = store.events(matching: predicate).filter {
                guard $0.status != .canceled, let calendar = $0.calendar else { return false }
                return calendarSet.contains(calendar.calendarIdentifier)
            }.sorted { $0.startDate < $1.startDate }

            var state = try loadState(from: configuration.stateURL)
            state.notified = state.notified.filter { now.timeIntervalSince($0.value) < stateRetention }
            var changed = false
            let formatter = DateFormatter()
            formatter.dateFormat = "HH:mm"
            formatter.locale = Locale.current

            for event in events {
                guard let targetDate = reminderDate(for: event, configuration: configuration) else { continue }
                let timeInterval = targetDate.timeIntervalSince(now)
                guard timeInterval >= -configuration.lookback, timeInterval <= configuration.leadTime else { continue }
                guard !isQuietTime(now: now, configuration: configuration) else { continue }

                let key = deduplicationKey(for: event, targetDate: targetDate)
                guard state.notified[key] == nil else { continue }

                let title = configuration.includeTitle && !(event.title ?? "").isEmpty ? event.title! : "Calendar reminder"
                let body = "Starts at \(formatter.string(from: targetDate))"
                try sendNotification(title: title, body: body, identifier: "os-calendar-reminders.\(key)")
                state.notified[key] = now
                changed = true
                log("notified \(key)", configuration: configuration)
            }

            if changed {
                try saveState(state, to: configuration.stateURL)
            }
        }
    }

    private static func calendars(from store: EKEventStore, configuration: Configuration) throws -> [EKCalendar] {
        let available = store.calendars(for: .event)
        let filtered = available.filter { calendar in
            if configuration.includeAllCalendarTypes {
                return true
            }
            return calendar.calendarType == .event
        }

        guard let selected = configuration.selectedCalendars else {
            return filtered
        }

        return filtered.filter { calendar in
            selected.contains(calendardIdentifier: calendar.calendarIdentifier) || selected.contains(calendar.title)
        }
    }

    private static func selected(_ value: Set<String>, contains calendardIdentifier: String) -> Bool {
        value.contains(calendardIdentifier)
    }

    private static func reminderDate(for event: EKEvent, configuration: Configuration) -> Date? {
        if event.isAllDay {
            var components = Calendar.current.dateComponents([.year, .month, .day], from: event.startDate)
            components.hour = configuration.allDayHour
            components.minute = 0
            components.second = 0
            return Calendar.current.date(from: components)
        }
        return event.startDate
    }

    private static func deduplicationKey(for event: EKEvent, targetDate: Date) -> String {
        let calendarIdentifier = event.calendar?.calendarIdentifier ?? "unknown-calendar"
        let occurrence = event.startDate.timeIntervalSinceReferenceDate
        let revision = event.lastModifiedDate?.timeIntervalSinceReferenceDate ?? Double(event.sequence)
        return "\(calendarIdentifier)|\(event.eventIdentifier)|\(occurrence)|\(revision)"
    }

    private static func isQuietTime(now: Date, configuration: Configuration) -> Bool {
        guard let quietStart = configuration.quietStart, let quietEnd = configuration.quietEnd else {
            return false
        }
        let components = Calendar.current.dateComponents([.hour, .minute], from: now)
        let current = (components.hour ?? 0) * 60 + (components.minute ?? 0)
        if quietStart <= quietEnd {
            return current >= quietStart && current < quietEnd
        }
        return current >= quietStart || current < quietEnd
    }

    private static func requestEventPermission() throws {
        let store = EKEventStore()
        let status = EKEventStore.authorizationStatus(for: .event)
        if status == .authorized || status == .fullAccess {
            return
        }
        if status == .denied || status == .restricted {
            throw NSError(domain: "OSCalendarNotifier", code: 1, userInfo: [NSLocalizedDescriptionKey: "Calendar access is denied in System Settings."])
        }

        let semaphore = DispatchSemaphore(value: 0)
        var granted = false
        var permissionError: Error?
        if #available(macOS 14.0, *) {
            store.requestFullAccessToEvents { result, error in
                granted = result
                permissionError = error
                semaphore.signal()
            }
        } else {
            store.requestAccess(to: .event) { result, error in
                granted = result
                permissionError = error
                semaphore.signal()
            }
        }
        semaphore.wait()
        if let permissionError {
            throw permissionError
        }
        if !granted {
            throw NSError(domain: "OSCalendarNotifier", code: 2, userInfo: [NSLocalizedDescriptionKey: "Calendar access was not granted."])
        }
    }

    private static func requestNotificationPermission() throws {
        let semaphore = DispatchSemaphore(value: 0)
        var granted = false
        var permissionError: Error?
        notificationCenter.requestAuthorization(options: [.alert, .sound]) { result, error in
            granted = result
            permissionError = error
            semaphore.signal()
        }
        semaphore.wait()
        if let permissionError {
            throw permissionError
        }
        if !granted {
            throw NSError(domain: "OSCalendarNotifier", code: 3, userInfo: [NSLocalizedDescriptionKey: "Notification access is denied in System Settings."])
        }
    }

    private static func sendNotification(title: String, body: String, identifier: String) throws {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        content.userInfo = ["source": "os-calendar-reminders"]
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: nil)
        let semaphore = DispatchSemaphore(value: 0)
        var notificationError: Error?
        notificationCenter.add(request) { error in
            notificationError = error
            semaphore.signal()
        }
        semaphore.wait()
        if let notificationError {
            throw notificationError
        }
    }

    private static func loadState(from url: URL) throws -> ReminderState {
        guard FileManager.default.fileExists(atPath: url.path) else {
            return ReminderState()
        }
        let data = try Data(contentsOf: url)
        let state = try JSONDecoder().decode(ReminderState.self, from: data)
        return state
    }

    private static func saveState(_ state: ReminderState, to url: URL) throws {
        let data = try JSONEncoder().encode(state)
        try data.write(to: url, options: .atomic)
        try FileManager.default.setAttributes([.posixPermissions: NSNumber(value: Int16(0o600))], ofItemAtPath: url.path)
    }

    private static func ensureParentDirectories(for configuration: Configuration) throws {
        let manager = FileManager.default
        for url in [configuration.stateURL.deletingLastPathComponent(), configuration.logURL.deletingLastPathComponent()] {
            try manager.createDirectory(at: url, withIntermediateDirectories: true, attributes: [.posixPermissions: NSNumber(value: Int16(0o700))])
        }
    }

    private static func withStateLock(at url: URL, operation: () throws -> Void) throws {
        let descriptor = Darwin.open(url.path, O_CREAT | O_RDWR, 0o600)
        guard descriptor >= 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno), userInfo: nil)
        }
        guard flock(descriptor, LOCK_EX | LOCK_NB) == 0 else {
            Darwin.close(descriptor)
            return
        }
        defer {
            flock(descriptor, LOCK_UN)
            Darwin.close(descriptor)
        }
        try operation()
    }

    private static func log(_ message: String, configuration: Configuration) {
        let line = "\(ISO8601DateFormatter().string(from: Date())) \(message)\n"
        guard let data = line.data(using: .utf8) else { return }
        try? FileManager.default.createDirectory(at: configuration.logURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        if let handle = try? FileHandle(forWritingTo: configuration.logURL) {
            try? handle.seekToEnd()
            try? handle.write(contentsOf: data)
            try? handle.close()
        } else {
            try? data.write(to: configuration.logURL, options: .atomic)
        }
    }

    private static func printStatus() {
        let eventStatus = EKEventStore.authorizationStatus(for: .event)
        let notificationStatus = notificationCenter.notificationSettings().authorizationStatus
        print("Calendar authorization: \(eventStatus)")
        print("Notification authorization: \(notificationStatus)")
        print("Launch with: launchctl kickstart -k gui/\(getuid())/com.seyhunakyurek.os-calendar-notifier")
    }

    private static func printUsage() {
        print("Usage: OSCalendarNotifier [--run|--test|--status|--request-permissions|--help]")
    }
}
