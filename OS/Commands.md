# OS Commands — Exact Working Composio Calls

## Authority
This file is the **single source of truth** for working Composio tool slugs, account IDs, and proxy paths. Overrides any examples in skill definitions or references.

## Connected Accounts (update after each connection)

### Gmail
- **Account 1 (Personal)**: `connected_account_id="gmail-personal-<uuid>"`
- **Account 2 (Work)**: `connected_account_id="gmail-work-<uuid>"`
- **Account 3 (Side)**: `connected_account_id="gmail-side-<uuid>"`

### Calendar
- **Account 1 (Personal)**: `connected_account_id="cal-personal-<uuid>"`
- **Account 2 (Work)**: `connected_account_id="cal-work-<uuid>"`

### GitHub
- **Account 1 (seyhunakyurek)**: `connected_account_id="github-seyhun-<uuid>"`

### Slack
- **Account 1 (Personal workspace)**: `connected_account_id="slack-personal-<uuid>"`

### Todoist
- **Account 1**: `connected_account_id="todoist-<uuid>"`

### Linear
- **Account 1**: `connected_account_id="linear-<uuid>"`

### Exa (NO_AUTH)
- **Account**: `connected_account_id="exa-default"`

### Hacker News (NO_AUTH)
- **Account**: `connected_account_id="hn-default"`

---

## Verified Tool Slugs (tested & working)

### Gmail
| Action | Slug | Args Example |
|--------|------|--------------|
| List messages | `GMAIL_LIST_MESSAGES` | `{"max_results": 50, "q": "is:unread newer_than:1d"}` |
| Get message | `GMAIL_GET_MESSAGE` | `{"id": "<msg-id>", "format": "full"}` |
| Send email | `GMAIL_SEND_EMAIL` | `{"to": "...", "subject": "...", "body": "..."}` |

### Google Calendar
| Action | Slug | Args Example |
|--------|------|--------------|
| List events | `GOOGLECALENDAR_LIST_EVENTS` | `{"calendarId": "primary", "timeMin": "2026-10-28T00:00:00Z", "timeMax": "2026-10-28T23:59:59Z", "singleEvents": true, "orderBy": "startTime"}` |
| Get event | `GOOGLECALENDAR_GET_EVENT` | `{"calendarId": "primary", "eventId": "<event-id>"}` |

### GitHub
| Action | Slug | Args Example |
|--------|------|--------------|
| List PRs (assigned) | `GITHUB_LIST_PULL_REQUESTS` | `{"state": "open", "sort": "updated", "direction": "desc"}` |
| Get PR | `GITHUB_GET_PULL_REQUEST` | `{"owner": "...", "repo": "...", "pull_number": 123}` |
| List workflow runs | `GITHUB_LIST_WORKFLOW_RUNS` | `{"owner": "...", "repo": "...", "status": "failure"}` |

### GitHub Proxy (REST)
```python
c.tools.proxy(
    endpoint="/repos/seyhunakyurek/<repo>/pulls",
    method="GET",
    connected_account_id="github-seyhun-<uuid>"
)
```

### Slack
| Action | Slug | Args Example |
|--------|------|--------------|
| List channels | `SLACK_LIST_CHANNELS` | `{"exclude_archived": true}` |
| Get messages | `SLACK_GET_CHANNEL_HISTORY` | `{"channel": "<channel-id>", "limit": 50}` |
| Send message | `SLACK_SEND_MESSAGE` | `{"channel": "<channel-id>", "text": "..."}` |

### Todoist
| Action | Slug | Args Example |
|--------|------|--------------|
| Get tasks | `TODOIST_GET_TASKS` | `{"filter": "assigned_to:me"}` |
| Get projects | `TODOIST_GET_PROJECTS` | `{}` |

### Linear
| Action | Slug | Args Example |
|--------|------|--------------|
| Get issues | `LINEAR_GET_ISSUES` | `{"filter": {"assignee": {"id": {"eq": "<user-id>"}}}}` |
| Get teams | `LINEAR_GET_TEAMS` | `{}` |

### Linear Proxy (GraphQL)
```python
c.tools.proxy(
    endpoint="/graphql",
    method="POST",
    connected_account_id="linear-<uuid>",
    body={"query": "{ issues(filter: {assignee: {id: {eq: \"<user-id>\"}}}) { nodes { id title state } } }"}
)
```

### Exa
| Action | Slug | Args Example |
|--------|------|--------------|
| Search | `EXA_SEARCH` | `{"query": "AI hiring trends 2026", "num_results": 10, "type": "neural"}` |

### Hacker News
| Action | Slug | Args Example |
|--------|------|--------------|
| Top stories | `HACKERNEWS_GET_TOP_STORIES` | `{"limit": 30}` |
| Get item | `HACKERNEWS_GET_ITEM` | `{"id": 123456}` |

---

## Pull Scripts (for daemon/cache)

### Morning Pull (05:57)
```python
# Calendar: today + tomorrow
cal_today = c.tools.execute("GOOGLECALENDAR_LIST_EVENTS", {...}, connected_account_id="cal-personal-<uuid>")
cal_tomorrow = c.tools.execute("GOOGLECALENDAR_LIST_EVENTS", {...}, connected_account_id="cal-personal-<uuid>")

# Gmail: unread since last brief
gmail = c.tools.execute("GMAIL_LIST_MESSAGES", {"q": "is:unread newer_than:1d"}, connected_account_id="gmail-personal-<uuid>")

# Todoist: my tasks
tasks = c.tools.execute("TODOIST_GET_TASKS", {"filter": "assigned_to:me"}, connected_account_id="todoist-<uuid>")

# GitHub: assigned PRs
prs = c.tools.execute("GITHUB_LIST_PULL_REQUESTS", {"state": "open"}, connected_account_id="github-seyhun-<uuid>")

# Slack: DMs + mentions
slack = c.tools.execute("SLACK_GET_CHANNEL_HISTORY", {"channel": "<dm-channel>", "limit": 20}, connected_account_id="slack-personal-<uuid>")
```

### Cache Write
```python
# Save each to OS/Cache/2026-10-28-<TOOLKIT>.md
with open("OS/Cache/2026-10-28-GOOGLECALENDAR.md", "w") as f:
    f.write(format_calendar(cal_today, cal_tomorrow))
# ... repeat for each toolkit
```

---

## Update Protocol
1. After successful Composio connection: add account ID to table above
2. After testing a slug: add to "Verified Tool Slugs"
3. After daemon runs: verify cache files created
4. Never commit secrets — only slugs, account IDs (not tokens), proxy paths