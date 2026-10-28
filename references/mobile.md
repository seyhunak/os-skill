# Mobile Reference — OS Reference

## Phone Access

### Tailnet Page
- URL: `https://os.tailnet-<id>.ts.net` (configured via Tailscale)
- Serves: Today's brief, quick capture, ledger view
- Auth: Tailscale SSO (no separate login)

### iOS App (Shortcuts-based)
- **Morning Brief**: Runs `OS morning brief` → displays on widget
- **Quick Capture**: Appends to `Inbox/Mobile - Inbox.md` via SSH/git
- **Evening Brief**: Runs `OS evening brief` → displays summary
- **Ledger View**: Reads `OS/Ledger.md` (last 5 entries)

### LaunchAgent (macOS)
- `~/Library/LaunchAgents/com.seyhun.os-brief.plist`
- Triggers: 06:00 (morning), 18:00 (evening)
- Runs: `cd /Users/seyhunakyurek && python -m os_brief morning`

### Token Management
- GitHub PAT (for git push from mobile): stored in iOS Keychain
- Composio API key: NOT on mobile — daemon runs on macOS
- Tailscale: auto-managed

## Mobile Inbox Processing

### Inbox/Mobile - Inbox.md
- Unsorted capture from phone (voice, photo, text)
- **Triage every session**: Items without `✅ triaged` marker

### Triage Rules
| Entry Type | Action | Confidence | Target |
|------------|--------|------------|--------|
| Log-back (done X) | Append to Ledger/Tracker | MEDIUM | `OS/Ledger.md` or project tracker |
| Question | Answer in this session | — | Inline response + `✅ triaged` |
| Task idea | Tag [O#] or [UNALIGNED] → Briefs | — | `OS/Briefs/today` or Inbox |
| Contact note | Add to `Life/People/<Name>.md` | HIGH | Person file |

### Triage Marker Format
```
> ✅ triaged YYYY-MM-DD HH:MM → <where it went>
```

### Empty Inbox = Nothing to Do
Missing or empty `Inbox/Mobile - Inbox.md` is never an error — just nothing to process.