# OS State — baseline

> Operating-layer state for the OS skill. Strategic truth lives in `OKR/OKRs.md` — this file tracks how OS is configured and what it last knew.

## Objectives (from OKR/OKRs.md)

| # | Objective | Last known signal |
|---|---|---|
| O1 | Land a Senior AI Leadership Role (UAE/KSA/EU, AED 456K+) | ~127/200 applications (MEDIUM — 23 rows unconfirmed); **Wise ADVANCED to Product interview Fri 09-25 09:00–09:45 London** (hiring lead, £115–150K ≈ AED 528–687K — clears floor); Clario at hiring manager, follow-up 10d overdue |
| O2 | High-Leverage AI Execution Leader | feedback ask pending 12+ days |
| O3 | Repeatable Consulting Revenue Engine | LuLu/Wio nudge pending 12+ days |
| O4 | AI-Native Personal Operating System | Despatch UAE experiment in-flight, checkpoint Sep 6 unknown |
| O5 | Financial & Geographic Optionality | insufficient evidence |
| O6 | Functional Discipline (German 3h/day, train 3×/wk) | German slipping 3+ days |
| O7 | Life AI Makes Bigger | insufficient evidence |

## Connections (v3 SDK check — key VALID as of 2026-09-17, 123 accounts over 3 pages; Exa back ACTIVE)

| Source | Status |
|---|---|
| Obsidian / OKRs | connected (local read) |
| Gmail via Composio | LIVE — 3 ACTIVE accounts (0 unread, 10 msgs 3d as of 9/15) |
| Google Calendar via Composio | 2 ACTIVE accounts (clear today except Grok Bot livestream) |
| Slack via Composio | 1 ACTIVE (sehunakyurek workspace, empty #general) |
| Asana via Composio | ✅ ACTIVE (9/16) — Seyhun Akyürek, 2 workspaces: seyhunak + hnasoft.com |
| HubSpot via Composio | ✅ ACTIVE (9/16) — 1 contact, 2 companies; leads object n/a on portal |
| Todoist via Composio | ✅ ACTIVE (9/16) — 0 tasks (empty list, verified) |
| Linear via Composio | ✅ ACTIVE (9/16) — team Seyhunak, 1 issue (SEY-12, Canceled, Jun 2026) |
| Search Console via Composio | ✅ ACTIVE (9/16) — 3 sites; letstalk-ai.com brand queries live, seyhunakyurek.com 0 queries |
| Hacker News via Composio | ✅ LIVE (9/16) — NO_AUTH, no account; top-stories + item detail, AI keyword filter for radar |
| Zoho Invoice via Composio | 2 ACTIVE (0 invoices, 0 estimates, 0 contacts) |
| GitHub via Composio | LIVE — authenticated as Seyhun Akyurek, proxy reads verified |
| Supabase via Composio | LIVE — project "Crafted" (ACTIVE_HEALTHY), agent_engine 0 rows |
| Exa via Composio | ✅ ACTIVE (9/17) — back in census; radar gap closed, first scan on request |
| Notion via Composio | ✅ ACTIVE (9/15) — ~50 pages incl "My Projects", "Objectives", "Technology Stack" |
| Airtable via Composio | ✅ ACTIVE (9/15) — 7 bases incl Project Tracker, Technology Roadmap, Agile Product Planning |
| Google Analytics | ✅ ACTIVE (9/15) — 3 accounts: seyhunakyurek.com, rubybooks, letstalk |
| Stripe | SKIPPED by user (9/15) |
| Firebase | not connected — no managed auth; add via dashboard (Firebase Web API Key) |
| Shopify | 26 ACTIVE connections (layer-9903 store from 9/12); additional stores via dashboard |
| Tavily | not connected — no managed auth config; add via dashboard (API key) |
| Firecrawl | not connected — no managed auth config; add via dashboard (API key) |
| Reddit | EXPIRED — skipped per user |
| Crustdata | EXPIRED (non-OS toolkit) |
| X | no auth config — not connected |

**Connecting new toolkits (2026-09-15):**
- Notion + Airtable: OAuth links generated via `c.connected_accounts.link()`. **Both now ACTIVE (9/15)** — user completed authorization. Notion has ~50 pages (My Projects, Objectives, Technology Stack). Airtable has 7 bases (Project Tracker, Technology Roadmap, Agile Product Planning, etc.).
- Tavily + Firecrawl: No managed auth config. Add via dashboard with API keys.
- Firebase: No managed auth. SKIPPED by user (9/15).
- Google Analytics: ✅ ACTIVE (9/15) — 3 accounts found: seyhunakyurek.com, rubybooks, letstalk. Awaiting first data pull.
- Stripe: SKIPPED by user (9/15).
- Shopify: 26 ACTIVE connections already exist. SKIPPED adding more (9/15).

SDK notes: `composio` ≥0.21.1 (`from composio import Composio`, reads `COMPOSIO_API_KEY` from env). Execute pattern: `c.tools.execute(slug, arguments, connected_account_id=<id>, dangerously_skip_version_check=True)` — always pin `connected_account_id`. Pagination: `c.connected_accounts.list(limit=100)` (default page is 50 items — always pass limit). For GitHub/Supabase read-through: `c.tools.proxy(endpoint=..., method=..., connected_account_id=<id>)`.

**Key rotation 2026-09-16:** user-supplied fresh key (`ak_q26cm...`, full value only in `~/.zshrc` line 15, never in vault). Verified via SDK: 50 connected accounts, core ACTIVE (gmail ×3, calendar ×3, github, supabase, slack, zoho ×2, notion, airtable, GA). Exa absent. **Never paste keys in chat.**

## Autonomy

READ ONLY (chosen 2026-09-10). OS analyzes and recommends; user decides. Vault writes need explicit approval per case.

## Preferences

Persona: `OS/Persona.md` — the operator I am becoming (first-principles, high-leverage, technically credible, high standards, outcomes over activity, systems that scale beyond me). OS guides every brief, review, and recommendation through it: leverage-ranked priorities, direct misses with numbers, reversible-fast / irreversible-gated, shrink lists that never execute. Intensity never imitated for its own sake.

Working hours: unknown. Deep-work / meeting / notification preferences: unknown — infer from behavior, label as inferred.
