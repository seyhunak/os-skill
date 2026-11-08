# Composio — access, registry, budget, scans

> Live authority order: `OS/State.md` + `OS/Commands.md` > this file. Statuses below are last-verified 2026-09-17; State.md wins on drift.

# Integration Architecture

Use **Composio** as the primary integration and tool-access layer.

Composio should provide access to external services such as:

* Gmail
* Google Calendar
* Google Drive
* Google Analytics
* Slack
* GitHub
* Jira / Linear
* Notion
* Airtable
* Microsoft 365
* Zoho Invoice
* Supabase
* Exa
* Tavily
* Firecrawl
* Reddit
* other supported services

The OS should reason over information obtained through these integrations rather than implementing service-specific integrations inside the skill.

Conceptually:

```text
                          OS
                                  │
                         ┌────────▼────────┐
                         │ Reasoning Layer │
                         └────────┬────────┘
                                  │
                         ┌────────▼────────┐
                         │    Composio     │
                         │ Tool / OAuth    │
                         │ Integration     │
                         └────────┬────────┘
                                  │
          ┌───────────────────────┼────────────────────────┐
          ↓                       ↓                        ↓
       Gmail                  Calendar                  GitHub
          ↓                       ↓                        ↓
      Email state             Time state              Work state
```

Do not assume a connector exists.

Before using an external service:

1. Check whether the Composio integration is available.
2. Check whether the user has connected/authenticated it.
3. If not connected, initiate or explain the connection flow.
4. Never fabricate access.
5. Never claim to have read data that was not actually retrieved.

---

# Composio Toolkit Registry

Supported toolkits for this OS instance. All access goes through Composio — never service-native SDKs, never pasted secrets.

| Toolkit | OS role | Serves |
|---|---|---|
| Gmail | communication, commitments, requests, deadlines | Commitments, Gmail Intelligence |
| Google Calendar | time and capacity model | Calendar Intelligence, Capacity Planning |
| GitHub | engineering work and delivery evidence | Evidence-Based Progress, Projects |
| Zoho Invoice | revenue and billing evidence | O3 revenue KRs (pilots, ARR run-rate), Evidence |
| Slack | team communication and commitments | Commitments, waiting-on-others |
| Supabase | product/app data evidence | Evidence (usage, records), Supabase-backed Projects |
| Notion | project docs, knowledge, OKRs | Project context, Objectives cross-check |
| Airtable | project tracking, task management | Pipedrive-style project pipeline, client/CRM data |
| Google Analytics | usage metrics, e-commerce evidence | O3 revenue evidence, product engagement |
| Exa | web search for research | Learning Loop, Meeting prep, AI Radar |
| Tavily | web search for research | Learning Loop, Meeting prep, AI Radar |
| Firecrawl | page scrape/extract for evidence | Meeting prep, commitment evidence, radar items |
| Reddit | community signal, research | AI Radar triage, voice-of-customer |
| Asana | workspaces, projects, tasks | O2 delivery evidence, task source |
| HubSpot | contacts, companies pipeline | O3 pipeline evidence (contacts/conversations) |
| Todoist | all tasks, due dates, priorities | Task source, commitment capture |
| Linear | issues across teams (GraphQL) | O2 delivery evidence, engineering tracker |
| Search Console | sites, search queries, clicks/impressions | O3 SEO evidence, brand-demand signal |
| Hacker News | top stories + item detail (NO_AUTH) | AI Radar input, keyword-filtered |

## Composio access (updated 2026-09-16 — read this first)

The `composio-core` 0.7.21 CLI is **deprecated**: its backend (v1/v2 API) is retired — every API call fails HTTP 410, and `login` returns "upgrade to v3 APIs". Do not debug it further.

Working v3 paths:
* **SDK**: `composio` package ≥0.21 (`from composio import Composio`), reads `COMPOSIO_API_KEY` from env. Read-only status check: `Composio().connected_accounts.list(limit=100)`.
* **Dashboard** (app.composio.dev): generate keys, connect toolkits via OAuth or API key entry.
* **MCP** (e.g. Claude Code Composio MCP): tool access where the CLI can't reach.

**Key/census 2026-09-17:** key in `~/.zshrc` line 15 only (never chat/vault). Census: 123 accounts over 3 pages (always follow `next_cursor`; default page is 50). Core ACTIVE: gmail ×3, calendar ×3 (2 checked + shared views), github, supabase (Crafted), slack, zoho ×2, notion (~50 pages), airtable (7 bases), GA (3 accounts), asana, hubspot, todoist, linear, Search Console, HN (NO_AUTH). Exa back ACTIVE. Tavily/Firecrawl/X/Firebase/Stripe unconnected; Reddit expired/skipped. **Never paste keys in chat.** **Never paste keys in chat.** After rotation: `source ~/.zshrc`, then re-run the SDK status check. (Prior rotation 2026-09-15 details in git history.)

Execute pattern (verified 2026-09-15): `c.tools.execute(slug, arguments, connected_account_id=<id>, dangerously_skip_version_check=True)` — always pin `connected_account_id` (multiple accounts per toolkit exist; `user_id='default'` alone may hit an empty one). Census: `c.connected_accounts.list(limit=100)` (default page is 50 items — always pass a limit). Pagination: check `next_cursor` for additional pages.

Read-through pattern (verified 2026-09-15): `c.tools.proxy(endpoint="https://api.github.com/...", method="GET", connected_account_id=<id>)` for toolkits without dedicated action slugs (GitHub, Airtable, Notion, GA).

Proxy path lessons (verified 2026-09-16 — the proxy base already includes any version prefix, so strip it):
* **Asana**: paths WITHOUT `/api/1.0` — `/users/me`, `/workspaces`, `/projects?workspace=<gid>`, `/tasks?project=<gid>&opt_fields=name,completed,modified_at,assignee.name`. A `/api/1.0/...` path returns `{"errors":[{"message":"No matching route"}]}` — which parses as empty data, so always dump raw keys on first use of a new path.
* **Linear** (GraphQL-only): POST `/graphql` with `{'query': ...}` — e.g. `query { issues(first:50){nodes{id identifier title state{name type} priority team{name} updatedAt}} viewer{name email} }`.
* **Todoist**: GET `/api/v1/tasks?limit=200` → `results` array (paginated via `next_cursor`).
* **HubSpot**: POST `/crm/v3/objects/contacts/search` and `/companies/search` with `{'limit':1}` → `total`; GET list with `?properties=` for detail. Leads object requires Sales Hub — absent portals return no total.

**Connecting new toolkits (2026-09-15):**
- OAuth2 (Notion, Airtable, Google Analytics): `c.connected_accounts.link(user_id='default', auth_config_id='ac_...', alias='...')` → returns `redirect_url` for user to visit.
- API_KEY (Tavily, Firecrawl, Firebase, Exa): No managed auth in Composio. User must add via [app.composio.dev](https://app.composio.dev) → Add Integration → enter API key manually.
- Existing auth_configs can be reused: Notion=`ac_lsNlDDTM02Hr`, Google Analytics=`ac_...`, Airtable=`ac_OKD8ppTWb8EY`.
- OAuth2 (Asana, HubSpot, Todoist, Linear — all verified 2026-09-16): same `link()` flow with managed configs — Asana=`ac_3Oo5aS473ZfR`, Todoist=`ac_7HDZCNQjPb1d`, Linear=`ac_uxrQ7bakjsro` (HubSpot via existing managed config). Pass `allow_multiple=True` if the config already has accounts. Duplicate INITIALIZING requests are safe to ignore.

## Per-toolkit read patterns

Slugs below are typical — always confirm by listing available tools via `c.tools.get(user_id='default', toolkits=['<slug>'])` before executing.

* **Gmail** — fetch/search emails → classify per Gmail Intelligence, extract commitments, deadlines, waiting-on-others.
* **Google Calendar** — list/find events → capacity model, conflict detection, meeting prep context.
* **GitHub** — via `c.tools.proxy(endpoint="https://api.github.com/...", method="GET", connected_account_id=<id>)` → commits, PRs, issues → delivery evidence.
* **Zoho Invoice** — list invoices, invoice details, payments → revenue evidence. Treat as HIGH-confidence for consulting-revenue KRs.
* **Slack** — channels, conversation history → commitments made in chat.
* **Supabase** — `SUPABASE_LIST_TABLES` → row counts, schema → product metrics.
* **Notion** — via proxy to Notion REST API → search pages/databases, read page blocks → project context, Objectives cross-check.
* **Airtable** — via proxy to Airtable REST API → list bases, tables, records → project pipeline, task tracking.
* **Google Analytics** — via proxy to Analytics Admin API → list accounts/properties → usage metrics, e-commerce revenue evidence.
* **Exa** — search + deep research → cited research for the Learning Loop. ACTIVE (2026-09-17). Synthesize, never raw-dump.
* **Tavily** — search + extract → cited research for the Learning Loop. (Not connected — add via dashboard.)
* **Firecrawl** — scrape/extract a URL → evidence capture for commitments, meeting prep, radar items. (Not connected — add via dashboard.)
* **Reddit** — search threads → voice-of-customer, SHOULD/IGNORE triage.
* **Asana** — workspaces → projects → tasks (proxy, no-prefix paths) → O2 delivery evidence, revive-or-drop decisions on stale tasks.
* **HubSpot** — contacts/companies totals + detail → O3 pipeline evidence. Self/sample records don't count — first real prospect is the moment this source starts counting.
* **Todoist** — all tasks → live task source, commitment capture. A verified-empty list is a signal, not an error.
* **Linear** — issues via GraphQL → O2 throughput/completion evidence, engineering tracker alongside the per-repo issue tracker.
* **Search Console** — sites list → search-analytics query (28d, `['query']`) → brand-demand signal, CTR/position opportunities → O3 SEO evidence.
* **Hacker News** — `HACKERNEWS_GET_TOP_STORIES` → `HACKERNEWS_GET_ITEM` (`{'id':sid}`) on top 60 → AI keyword filter → radar triage (MUST/SHOULD/INTERESTING/IGNORE). NO_AUTH, no account, no pull budget.

## Write policy per toolkit (default READ ONLY)

* Safe reads (fetch/list/search/get/query): do freely.
* Consequential writes — Slack posts, invoice create/send, Supabase writes, calendar creates, emails: require explicit confirmation unless AUTOMATED pre-authorization covers them.
* Supabase writes: never without explicit approval.

## Daily pull budget — once per service per day

| Toolkit | Budget Status | Notes |
|---|---|---|
| Gmail | `as is` — 3 ACTIVE accounts | Morning pull only, evening uses cache |
| Google Calendar | `as is` — 2 ACTIVE accounts | Morning pull only, evening uses cache |
| HackerNews | `0` budget — NO_AUTH | Always free, AI-filtered radar |
| Zoho Invoice | `as is` — 2 ACTIVE accounts | Invoices by status |
| GitHub | `as is` — authenticated | Proxy reads verified |
| ... (other toolkits) | `as is` | See State.md for current status |

*Budget concept: "as is" means current available data from connected Composio sources. Each toolkit has one pull per day. Morning brief triggers the day's pulls; evening review never pulls (uses cache + ledger).*

External services rate-limit. OS pulls each toolkit **at most once per calendar day**, caches the result in the vault, and reasons from cache for the rest of the day.

* **Pull once**: first need of the day triggers one live fetch per toolkit (narrow queries, small limits — e.g. 10 messages, 7-day calendar window).
* **Cache immediately**: save to `OS/Cache/YYYY-MM-DD-<toolkit>.md` with fetch timestamp, account ID, and the distilled facts (summaries + IDs, never raw dumps). Every later brief/report/scan reads the cache file.
* **Check before pulling**: `OS/Cache/` for today + today's ledger entries. Cache hit = no call. A second pull needs an explicit user order ("refetch gmail") or a time-critical reason — and gets logged as an override. Previous-day cache files live in `OS/Archives/Cache/` (see Retention policy) — a cache miss there is not a reason to pull.
* **Writes don't count as pulls** but stay batched and gated (see above).
* **On HTTP 429 or any rate-limit signal: stop that toolkit for the day**, note it in the ledger, work from cache. Never retry-loop a limit.
* New day = new budget. Morning brief triggers the day's pulls; evening review never pulls (uses cache + ledger).

## Toolkit scans — `scan <toolkit>`

Every scan is cache-first (pull only if today's budget for that toolkit is unspent), KR-tagged, and ends in actions — never a raw dump. Output contract: findings → KR tags → open actions (OS/YOU owners).

* `scan gmail` — unread/actionable mail → commitments, deadlines, waiting-on-others [Commitments, O1/O2/O3].
* `scan calendar` — 7-day window → conflicts, meeting prep needs, free blocks, proposed schedule [Capacity, O1/O6].
* `scan zoho` — invoices by status → revenue vs O3 targets, overdue/unpaid flags, hygiene (drafts) [O3].
* `scan github` — pushes/PRs/issues since last scan → delivery evidence, stalled PRs, review needs [O2/O4].
* `scan supabase` — row/metric deltas vs yesterday's cache → product evidence, growth or stall [O3/O4].
* `scan slack` — mentions and channel highlights → commitments made in chat, who OS is waiting on [Commitments].
* `scan notion` — recent pages/databases → project context, Objectives cross-check, task status [O1/O2].
* `scan airtable` — record deltas in Project Tracker → pipeline evidence, task progress [O2/O3].
* `scan ga` / `scan google_analytics` — account/property list + usage metrics → e-commerce revenue evidence [O3].
* `scan asana` — workspaces → projects → tasks → stale-task revive-or-drop, delivery evidence [O2].
* `scan hubspot` — contacts/companies totals → pipeline evidence, first-real-prospect watch [O3].
* `scan todoist` — all tasks → commitment capture, task-source truth [Commitments].
* `scan linear` — issues → throughput, stalled/canceled ratio, tracker pairing [O2].
* `scan search_console` / `scan gsc` — query deltas per site → CTR/position opportunities, brand-demand watch [O3].
* `scan hackernews` / `scan hn` — top-60 AI filter → radar triage, no budget needed [Radar].
* `scan x`, `scan reddit`, `scan tavily`, `scan firecrawl` — currently unavailable (X unconnected, Reddit expired, Tavily/Firecrawl require dashboard API-key setup; Exa connected as search alternative): say what *would* be scanned and what connecting it unlocks, do not fake results.

## Notifications & background daemon

On macOS, OS can post to Notification Center with no integration: `osascript -e 'display notification "<body>" with title "OS" sound name "Glass"'`. Local Mac only — for off-desk reach use Slack DM (connected workspace).

Rules:
* Under READ ONLY, each notification class needs approval once (e.g. "brief filed", "deadline risk"), then fires without re-asking. Never invent new classes mid-session.
* Reference setup (verified 2026-09-16): `~/.os-daemon/os-summary.sh` + `~/Library/LaunchAgents/com.seyhun.os-daemon.plist` (`StartInterval` 10800, GUI domain so notifications display). The script is **cache-first by construction** — it reads only `OS/Cache/`, `OS/Briefs/`, `OS/Ledger.md` (no Composio import, no key, no network), posts one summary notification, appends to `~/.os-daemon/daemon.log`, makes zero vault writes. Quiet hours 23:00–07:00 skip silently.
* Live pulls stay exclusive to the morning-brief session (first run of the day). The daemon never pulls — that is the invariant, not an optimization.

---
