# Composio Reference — OS Reference

## Quick Start

```python
from composio import Composio
c = Composio()  # COMPOSIO_API_KEY from env
```

## Connection Management

### List Connected Accounts
```python
accounts = c.connected_accounts.list(limit=100)
# Always follow next_cursor for pagination (default page = 50)
```

### Toolkit Status (as of 2026-09-17 census: 123 accounts)
| Toolkit | Status | Accounts | Notes |
|---------|--------|----------|-------|
| Gmail | ACTIVE | 3 | Pin connected_account_id |
| Calendar | ACTIVE | 3 | Pin connected_account_id |
| GitHub | ACTIVE | 2 | Proxy available |
| Zoho Invoice | ACTIVE | 2 | |
| Slack | ACTIVE | 1 | |
| Supabase | ACTIVE | 1 | |
| Notion | ACTIVE | 1 | Proxy available |
| Airtable | ACTIVE | 1 | Proxy available |
| Google Analytics | ACTIVE | 1 | Proxy available |
| Exa | ACTIVE | 1 | No auth needed |
| Asana | ACTIVE | 1 | Proxy (NO /api/1.0 prefix) |
| HubSpot | ACTIVE | 1 | Proxy available |
| Todoist | ACTIVE | 1 | Proxy available |
| Linear | ACTIVE | 1 | GraphQL POST /graphql |
| Search Console | ACTIVE | 1 | Proxy available |
| Hacker News | NO_AUTH | 1 | Public API |

**Dead**: `composio-core` 0.7.x CLI (HTTP 410 on every call). Do not debug.

## Execute Tools

```python
# Always pin connected_account_id (multiple accounts per toolkit)
result = c.tools.execute(
    slug="GMAIL_SEND_EMAIL",
    args={"to": "...", "subject": "...", "body": "..."},
    connected_account_id="<specific-id>",
    dangerously_skip_version_check=True
)
```

## Proxy (for REST/GraphQL APIs)

```python
# GitHub, Asana, HubSpot, Todoist, Linear, Notion, Airtable, GA, Search Console
result = c.tools.proxy(
    endpoint="/repos/owner/repo/pulls",
    method="GET",
    connected_account_id="<id>"
)

# Asana: NO /api/1.0 prefix — use /projects, /tasks, etc.
# Linear: GraphQL POST to /graphql
```

## Pull Budget & Daemon

- **Daily budget**: 500 tool calls (soft limit)
- **Daemon**: Runs 05:57 (okr-morning-standup), 17:30 (evening brief)
- **Cache**: `OS/Cache/YYYY-MM-DD-<toolkit>.md` (current day only)
- **Archives**: Previous day → `OS/Archives/Cache/`

## Connection Setup Flow

1. User: "Composio connection setup" or "connect Gmail"
2. OS guides to `app.composio.dev` (never paste secrets in chat)
3. Verify: `c.connected_accounts.list()` shows new account
4. Update `OS/Commands.md` with exact slugs + account IDs
5. Test one pull (Calendar events today, Gmail unread count)

## Common Slugs (verify in OS/Commands.md)

| Action | Slug |
|--------|------|
| Gmail: list messages | GMAIL_LIST_MESSAGES |
| Gmail: send | GMAIL_SEND_EMAIL |
| Calendar: list events | GOOGLECALENDAR_LIST_EVENTS |
| GitHub: list PRs | GITHUB_LIST_PULL_REQUESTS |
| Slack: list channels | SLACK_LIST_CHANNELS |
| Todoist: list tasks | TODOIST_GET_TASKS |
| Linear: list issues | LINEAR_GET_ISSUES |
| Exa: search | EXA_SEARCH |

## Failure Handling

- **Connection fails**: Name the gap, keep working from available sources, don't nag reconnects
- **Rate limit**: Back off, use cache, log in Ledger
- **Schema change**: `dangerously_skip_version_check=True` + update Commands.md

## Security

- **Never** paste OAuth tokens, API keys, or secrets in chat
- All credentials through `app.composio.dev` only
- Meeting links/IDs/passcodes never stored in vault
- Credentials-free prep files only