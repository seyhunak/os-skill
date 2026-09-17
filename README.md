# OS

![version](https://img.shields.io/badge/version-2.0.0-blue)
![license](https://img.shields.io/badge/license-MIT-green)
![composio](https://img.shields.io/badge/composio-v3_API-orange)
![platform](https://img.shields.io/badge/platform-macOS_%7C_Claude_Code_%7C_OpenCode-lightgrey)
![skill](https://img.shields.io/badge/skill-SKILL.md_%2B_references-purple)

An agent skill that turns a coding assistant (Claude Code, Codex, OpenCode, or any skill-compatible agent) into your **Personal Operating System (OS)**: it connects your goals, communications, time, and work evidence — then tells you what deserves attention, executes digital tasks, and logs everything as evidence.

> **Fewer things. Better choices. More execution. Clear evidence. Continuous adjustment.**

- 📖 **Docs site:** `https://seyhunak.github.io/os-skill/` *(GitHub Pages — see [Docs](#docs-website-github-pages))*
- 📜 **Full operating manual:** [`SKILL.md`](./SKILL.md) (slim v2 router, ~120 lines) + [`references/`](./references) (composio · onboarding · intelligence · briefs · vault · decisions · okrs) + [`act/`](./act) (vendored OPC decision skill)
- 🧾 **License:** [MIT](./LICENSE.md)
- 🗒️ **Changelog:** see [v2.0.0](#changelog) below

---

## Table of contents

- [Why OS exists](#why-os-exists)
- [How it works](#how-it-works)
- [Commands](#commands)
- [Architecture & integrations](#architecture--integrations)
- [Toolkit registry](#toolkit-registry)
- [Daily pull budget & caching](#daily-pull-budget--caching)
- [Toolkit scans](#toolkit-scans)
- [Reports & briefs](#reports--briefs)
- [Installation](#installation)
- [Composio setup](#composio-setup)
- [Obsidian vault layout](#obsidian-vault-layout)
- [Autonomy levels](#autonomy-levels)
- [A day with OS (example)](#a-day-with-os-example)
- [Syncing this repo](#syncing-this-repo)
- [Changelog](#changelog)
- [Docs website (GitHub Pages)](#docs-website-github-pages)
- [FAQ](#faq)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)

---

## Why OS exists

Most productivity systems fail the same way: they collect more tasks, send more notifications, and build more dashboards — while your attention keeps shrinking.

OS inverts that. Its single scarce resource is **your attention**, and its loop is:

```
Clarity → Priority → Execution → Evidence → Review → Adjustment
```

It never optimizes for more tasks, more notifications, more dashboards, more information, or more planning.

Concretely, OS helps you:

1. **Understand** what is happening across work and life (one read across mail, calendar, code, invoices, product data).
2. **Connect** daily activity to strategic goals (every finding maps to an OKR — or is an explicit drop candidate).
3. **Detect** commitments, deadlines, risks, and forgotten obligations before they bite.
4. **Decide** what deserves attention now (ranked by importance × urgency × deviation × consequence).
5. **Execute** digital work itself via integrations, and delegate physical-world work to you with a log-back loop.
6. **Prove** progress with evidence (tool outputs and numbers), never activity theater.
7. **Review** daily and weekly, then adjust — so drift gets caught in days, not quarters.

---

## How it works

Every interaction runs one cycle:

```
OBSERVE → UNDERSTAND → CONNECT → PRIORITIZE → PLAN
→ EXECUTE → COLLECT EVIDENCE → MEASURE → REVIEW → ADJUST
```

| Phase | What happens |
|---|---|
| **Observe** | Reads Obsidian OKRs/state, Gmail, Calendar, GitHub, Zoho Invoice, Slack, Supabase via [Composio](https://composio.dev) (v3 API). At most **one live pull per toolkit per day**; everything else reads the vault cache. |
| **Understand** | Classifies mail (action / waiting-on-you / waiting-on-other / info / newsletter / low-value / no-action), extracts commitments, deadlines, owners, and evidence. Calendar becomes the capacity model (meetings vs. execution time). |
| **Connect** | Every finding maps to one of your OKRs (`[O1]`…`[O7]`). Anything serving no KR is labeled `[UNALIGNED — drop/defer candidate]` instead of becoming a task. |
| **Prioritize** | Attention ≈ strategic importance × urgency × deviation from target × dependency impact × consequence of delay × confidence. Output: **max 3 daily priorities**. |
| **Plan** | Anchors tasks to real calendar blocks; surfaces overcommitment with tradeoffs (move / reduce scope / delegate / defer / cancel / renegotiate). Never solves overload with a longer list. |
| **Execute** | *Digital* tasks (fetch, search, list, query) run immediately through Composio. *Physical* tasks (train, study, calls, travel) are delegated to you precisely — verb + object + outcome + duration — and only count when you log back. |
| **Log** | Every session appends one entry to `OS/Ledger.md` (done · KR deltas · decisions · carryover · at-risk flags) and syncs the vault via explicit-pathspec commit + push. Numbers over adjectives; unknown stays unknown. |
| **Review** | Morning brief, evening brief, weekly review, monthly review, and on-demand full reports. Behavior-vs-goals drift is surfaced honestly. |

Decisions are never improvised or hedged: every genuine choice runs the Act skill's OPC protocol (options → possibilities → count → constraints → forced decision → decision document). OS decides **why / what / when**; Act decides **which**. Verdicts return to OS as ledger decisions with confidence scores and owned actions.

---

## Commands

Invoke the skill (`OS`), then say any of these. Replies stay concise (brief first, detail on request) unless the command is the full report.

| Say | Command | Output |
|---|---|---|
| `brief`, `morning`, `morning brief`, `today`, `what should I do today` | **Morning brief** | 3 priorities · calendar constraints · commitments due/overdue · goal-health changes · risks · AI radar (max 3) · one recommendation → `OS/Briefs/YYYY-MM-DD-morning.md` |
| `evening`, `evening review`, `wrap up`, `end of day` | **Evening brief** | Completed / missed / why / learned / carryover / drop / tomorrow's 3 → `OS/Briefs/YYYY-MM-DD-evening.md` + ledger entry |
| `overwhelmed`, `too much to do`, `don't know where to start` | **Overwhelm protocol** | Stops new work; surfaces 3 highest-leverage actions + what can wait + what to drop. Reply only. |
| `week ahead`, `weekly plan`, `weekly review` | **Weekly** | Strategic focus · top outcomes · commitments · at-risk items · calendar constraints · stop/defer list → `OS/Reviews/YYYY-Wxx.md` |
| `log`, `log progress`, `sync`, `update os` | **Log & sync** | Appends ledger entry + commits + pushes the vault |
| `report`, `full report`, `status` | **Full Report** | Scans all live sources, maps everything to OKRs, ranked attention list, open tasks with `OS`/`YOU` owners, schedule, commitments & waiting-on, evidence log, dropped/deferred, act checklist → `OS/Reviews/YYYY-MM-DD-report.md`. The one output allowed to be long. |
| `scan gmail` / `calendar` / `zoho` / `github` / `supabase` / `slack` / `ga` | **Toolkit scan** | Cache-first read → KR-tagged findings → concrete actions. Never a raw dump. |
| `decide`, `act on this`, `decide for me`, `which should I choose` | **Decision routing** | OPC protocol → decision document; verdict logged, actions owned |
| `nudge` / `waiting on` | **Nudge** | Oldest waiting-on → Act nudge-or-drop → draft or ledger drop. Never auto-sends. |
| `prep <meeting>` | **Prep** | Purpose · participants · history · open questions · outcome · prep checklist |
| `block` / `timebox` | **Block** | Priorities → proposed calendar events, confirmed per event |
| `followup` | **Followup** | Draft from outcome notes + history; sending separately gated |
| `defer` / `drop <item>` | **Defer / Drop** | Ledger-logged with reason — no silent decay |
| `cost` / `spend` | **Cost** | Spend vs monthly cap, burn rate, cheapest lever; warns at 80% |
| `people <name>` | **People** | `OS/People/<name>.md`: context, threads, last touch, next move |
| `stale` | **Stale** | Rot list (>14d) across all sources → Act-ready revive-or-drop feed |
| `okrs` / `generate okrs` / `new okrs` | **Generate OKRs** | Asks goals → KRs → target years → drafts `OKR/OKRs.md` → writes on approval + aligns State/baseline |

---

## Architecture & integrations

All external access goes through **Composio** — never service-native SDKs, never pasted secrets.

```
                  OS
                          │
                 ┌────────▼────────┐
                 │ Reasoning Layer │
                 │  (this skill)   │
                 └────────┬────────┘
                          │
                 ┌────────▼────────┐
                 │    Composio     │
                 │ Tool / OAuth    │
                 │  (v3 API only)  │
                 └────────┬────────┘
                          │
  ┌───────────────────────┼────────────────────────┐
  ↓                       ↓                        ↓
Gmail                  Calendar                 GitHub
  ↓                       ↓                        ↓
Email state           Time state              Work state
(commitments)         (capacity)              (delivery evidence)
```

Composio access details (verified):

- **SDK:** `composio` package ≥ 0.21 (`from composio import Composio`), key in `COMPOSIO_API_KEY`. Status check: `Composio().connected_accounts.list(limit=100)`.
- **Execute pattern:** pin `connected_account_id` (multiple accounts per toolkit exist) and pass `dangerously_skip_version_check=True`.
- **Dashboard:** keys and OAuth connects happen at `app.composio.dev` — never paste secrets in chat.
- **Deprecated:** `composio-core` 0.7.x CLI hits a retired backend (every call HTTP 410). Do not debug it; use the v3 SDK or dashboard.

---

## Toolkit registry

| Toolkit | OS role | Serves |
|---|---|---|
| Gmail | Communication, commitments, requests, deadlines | Commitments, inbox intelligence |
| Google Calendar | Time and capacity model | Capacity planning, meeting prep |
| GitHub | Engineering work and delivery evidence | Delivery KRs, project evidence |
| Zoho Invoice | Revenue and billing evidence | Revenue KRs (pilots, ARR run-rate) |
| Slack | Team communication and commitments | Waiting-on-others |
| Supabase | Product/app data evidence (read-only by default) | Usage and product KRs |
| Notion | Project docs, knowledge, OKRs | Project context, Objectives cross-check |
| Airtable | Project tracking, task management | Project pipeline, client/CRM data |
| Google Analytics | Usage metrics, e-commerce evidence | Revenue KRs, product engagement |
| Exa | Web search for research (cited, synthesized) | Learning loop, meeting prep, radar |
| Tavily | Web search for research | Learning loop, meeting prep, radar |
| Firecrawl | Page scrape/extract for evidence | Meeting prep, commitment evidence |
| Reddit | Community signal, voice-of-customer (triage) | Radar, research |
| Asana | Workspaces, projects, tasks | Delivery evidence, task source |
| HubSpot | Contacts, companies pipeline | Revenue pipeline evidence |
| Todoist | All tasks, due dates, priorities | Task source, commitment capture |
| Linear | Issues across teams (GraphQL) | Delivery evidence, engineering tracker |
| Search Console | Sites, queries, clicks/impressions | SEO evidence, brand-demand signal |
| Hacker News | Top stories, NO_AUTH | AI radar input, keyword-filtered |

Bonus toolkits observed in the reference setup: Sheets, Docs, Tasks, Vercel, LeadIQ, Calendly, SerpApi, Bugsnag (all connected; Exa absent from the 09-16 census — search is currently a gap).

**Write policy (default READ ONLY):** safe reads (fetch/list/search/get/query) run freely. Consequential writes — posts, invoices, product writes, calendar creates, outbound emails — require explicit confirmation unless pre-authorized. An explicit task order ("do X") authorizes that job's low-risk reversible steps, but never irreversible ones.

---

## Daily pull budget & caching

External services rate-limit, so OS pulls each toolkit **at most once per calendar day**, caches the result in the vault, and reasons from cache the rest of the day:

- **Pull once:** first need of the day triggers one narrow live fetch per toolkit (e.g. 10 messages, 7-day calendar window).
- **Cache immediately:** `OS/Cache/YYYY-MM-DD-<toolkit>.md` with fetch timestamp, account ID, and distilled facts (summaries + IDs — never raw dumps).
- **Check before pulling:** cache hit = no call. A second pull needs an explicit user order ("refetch gmail") or a time-critical reason, logged as an override.
- **Stop on 429:** any rate-limit signal stops that toolkit for the day; OS works from cache and notes it in the ledger.
- **Rhythm:** morning brief triggers the day's pulls; evening review never pulls.

---

## Toolkit scans

Every scan is cache-first (pull only if today's budget for that toolkit is unspent), KR-tagged, and ends in actions.

- `scan gmail` — unread/actionable mail → commitments, deadlines, waiting-on-others.
- `scan calendar` — 7-day window → conflicts, prep needs, free blocks, proposed schedule.
- `scan zoho` — invoices by status → revenue vs targets, overdue/unpaid flags, draft hygiene.
- `scan github` — pushes/PRs/issues since last scan → delivery evidence, stalled PRs.
- `scan supabase` — row/metric deltas vs yesterday → product evidence, growth or stall.
- `scan slack` — mentions and highlights → commitments made in chat.
- `scan asana` — workspaces → projects → tasks → revive-or-drop, delivery evidence.
- `scan hubspot` — contacts/companies totals → pipeline evidence.
- `scan todoist` — all tasks → commitment capture.
- `scan linear` — issues → throughput, stalled/canceled ratio.
- `scan search_console` — query deltas → CTR/position opportunities.
- `scan hackernews` — top-60 AI filter → radar triage, no budget needed.

Output contract: findings → KR tags → open actions with `OS`/`YOU` owners. Unconnected toolkits say what *would* be scanned and what connecting unlocks — results are never faked.

---

## Notifications & daemon

On macOS, OS notifies via Notification Center (`osascript`, no integration needed). Each notification class is approved once, then fires freely. Reference: `~/.os-daemon/os-summary.sh` on a 3-hour `launchd` agent — cache-first by construction (reads only `OS/Cache/`, `OS/Briefs/`, `OS/Ledger.md`; never calls Composio), quiet hours 23:00–07:00. Live pulls stay exclusive to the morning brief.

---

## Reports & briefs

- **Morning brief** — `GOOD MORNING`: today (3) · calendar · commitments · goal-health changes · risks · AI radar (≤3) · one recommendation.
- **Evening brief** — `TODAY`: completed / missed / why / learned / carryover / drop / tomorrow (3). Ledger entry appended.
- **Full Report** (`report`/`status`) — executive summary (≤5 lines) · goal health per KR with evidence and deltas · ranked attention list · open tasks · schedule anchored to real blocks · commitments & waiting-on (explicit vs inferred, with ages) · evidence log (tool outputs, counts, IDs) · dropped/deferred with reasons · guide-to-act checklist (numbered physical actions + what OS already executed digitally).
- **Weekly / monthly reviews** — wins, KR progress, stalled projects, time allocation, goal drift, things to stop doing, next week's 3–5 priorities.

**Evidence rule:** digital completion = tool output (HIGH confidence). Physical completion = your confirmation (MEDIUM). Anything else = not done.

---

## Installation

The skill is a folder. The containing folder **must** be named `os`, and `references/` + `act/` must ship with `SKILL.md` (the router points at them).

**Claude Code:**

```bash
mkdir -p ~/.claude/skills/os
cp -r SKILL.md references act ~/.claude/skills/os/
```

**OpenCode / generic agents:**

```bash
mkdir -p ~/.agents/skills/os
cp -r SKILL.md references act ~/.agents/skills/os/
```

Then invoke with `OS`, `brief`, `evening`, `status`, or `overwhelmed`.

**Verify the install:**

```bash
ls ~/.claude/skills/os ~/.agents/skills/os 2>/dev/null
head -5 ~/.agents/skills/os/SKILL.md   # frontmatter: name: os, version: 2.0.0
ls ~/.agents/skills/os/references      # composio.md onboarding.md intelligence.md briefs.md vault.md decisions.md okrs.md
```

---

## Composio setup

1. **Create a key** at `app.composio.dev` → export it (never paste it in chat):
   ```bash
   export COMPOSIO_API_KEY="..."   # e.g. in ~/.zshrc, then: source ~/.zshrc
   ```
2. **Verify (v3 SDK, `composio` ≥ 0.21):**
   ```python
   from composio import Composio
   c = Composio()
   print(c.connected_accounts.list(limit=100))
   ```
   A dead key answers `401 code 801 (APIKey_InvalidAPIKey)` — rotate it in your shell and retry.
3. **Connect toolkits** via dashboard OAuth (Gmail and Calendar first — they unlock commitments + capacity; then GitHub, Slack, Zoho, Supabase; radar/research: X, Reddit, Tavily, Firecrawl).
4. Always pin `connected_account_id` when executing (multiple accounts per toolkit exist), and pass `dangerously_skip_version_check=True`.
5. Ignore the old `composio-core` 0.7.x CLI — its backend is retired (HTTP 410 on every call).

---

## Obsidian vault layout

Your existing systems stay the source of truth (Gmail = communication, Calendar = time, GitHub = delivery evidence, Zoho = revenue evidence). OS adds one operating layer in the vault; your strategic `OKR/` folder is read, never restructured.

```
<vault>/
├── OKR/
│   ├── OKRs.md      # strategic source of truth (objectives, KRs, targets)
│   ├── Ledger.md    # execution truth (append-only)
│   └── Daily/       # dated daily action files
└── OS/
    ├── State.md     # baseline: KR summary, connections, autonomy, preferences
    ├── Ledger.md    # append-only OS progress log (one entry per session)
    ├── Briefs/      # current day only: YYYY-MM-DD-morning.md, YYYY-MM-DD-evening.md + active prep files
    ├── Reviews/     # current day only: YYYY-MM-DD-report.md, YYYY-Wxx.md, YYYY-MM.md
    ├── Cache/       # current day only: YYYY-MM-DD-<toolkit>.md (daily pulls, distilled facts)
    └── Archives/    # retired Briefs/Cache/Reviews files from previous days
        ├── Briefs/
        ├── Cache/
        └── Reviews/
```

**Retention policy:** `Briefs/`, `Cache/`, and `Reviews/` hold only the **current day's** files. When a new day's brief/cache is generated, the previous day's files move to `OS/Archives/<subfolder>/` (move, never copy, never delete). `Ledger.md` and `State.md` are continuous and never archive.

Reference layout (7 objectives): leadership role · execution leader · consulting revenue · AI-native OS · financial optionality · functional discipline · bigger life. Adapt `OKRs.md` to yours — the skill reads whatever objectives it finds.

**Sync rule:** every vault write ends with an explicit-pathspec commit + push — never `git add -A` (keeps `.env` and drafts out):

```bash
export OBSIDIAN_VAULT="/path/to/vault"
git -C "$OBSIDIAN_VAULT" add "OS/Ledger.md" "OS/State.md" "OS/Briefs/..." "OS/Reviews/..."
git -C "$OBSIDIAN_VAULT" commit -m "os: <what changed>"
git -C "$OBSIDIAN_VAULT" push origin main
```

---

## Autonomy levels

| Level | Meaning |
|---|---|
| `READ ONLY` (default) | Analyze and recommend; you decide. Vault writes need per-case approval. |
| `ASSISTED` | Create drafts, tasks, plans, proposed calendar blocks; write after approval. |
| `AUTOMATED` | Execute explicitly pre-authorized low-risk actions directly. |

Consequential external actions (send, cancel, commit you to someone, apply, purchase, delete) always require explicit confirmation unless pre-authorized. The agent recommends; you decide. Secrets never touch chat.

---

## A day with OS (example)

```
Morning   You: "brief"
          OS: pulls each toolkit once, caches to OS/Cache/,
              writes OS/Briefs/...-morning.md —
              3 priorities, calendar, risks, one recommendation.

Midday    You: "scan gmail"
          OS: cache hit — classifies, extracts 2 commitments [O1][O3],
              proposes nudges. You approve one; OS executes via Composio.

Evening   You: "German 30m done, 3 apps sent, no Clario prep yet"
          OS: instruct→log-back→ledger loop; appends OS/Ledger.md
              + OKR/Ledger.md (O1 72→75), writes
              OS/Briefs/...-evening.md, commits + pushes.

On demand You: "status"
          OS: full KR-mapped report → OS/Reviews/...-report.md.
```

---

## Syncing this repo

Source of truth for day-to-day edits is the installed skill. To publish:

```bash
cp ~/.agents/skills/os/SKILL.md ./SKILL.md   # or from ~/.claude/skills/os/
cp -r ~/.agents/skills/os/references ./references
git add SKILL.md references README.md docs act
git commit -m "os: <what changed>"
git push origin main
```

`SKILL.md` + `references/` here mirror the installed skill — check with `diff -r` before pushing.

---

## Changelog

### v2.0.0 (2026-09-17)
- Slim router: `SKILL.md` 1,895 → ~120 lines; details moved to `references/` (progressive disclosure, lower token cost).
- Fixed duplicate `Weekly Planning Output` header; merged 4 overlapping onboarding sections into one flow.
- Synced registry with 2026-09-17 census (123 accounts): Exa ACTIVE, Search Console/HN/Asana/HubSpot/Todoist/Linear/Notion/Airtable/GA live; Tavily/Firecrawl/X unconnected; Reddit expired.
- Composio: pagination via `next_cursor` (default page 50), multi-account pinning (Gmail ×3, Calendar ×3), Asana no-prefix + Linear GraphQL proxy lessons, onboarding/reconnect pull-budget exception.
- Added redaction rule (meeting links/IDs/passcodes never in vault), `OKR/OKRs.md` primacy + numbering-drift rule, pointer to `OS/Commands.md` as live runbook.
- Tightened trigger description (no longer fires on pure dev tasks).
- New: `references/decisions.md` summary of vendored Act OPC protocol.

---

## Docs website (GitHub Pages)

The [`docs/`](./docs) folder is a Jekyll site (theme: `minima`) served via GitHub Pages from `main` → `/docs`:

- Local preview: `cd docs && bundle exec jekyll serve` (or any static server — it's plain Markdown).
- Enable: repo **Settings → Pages → Deploy from branch → `main` → `/docs`** (or via API, see below).
- URL: `https://seyhunak.github.io/os-skill/`

> **Note on visibility:** GitHub Pages on the Free plan serves **public** repos. While this repo is private, Pages returns `422` and stays off — that is expected, not a bug. To turn the site on, make the repo public (Settings → Change visibility) and re-enable Pages.

Enable via CLI (works once the repo is public):

```bash
gh api repos/seyhunak/os-skill/pages -X POST \
  -f source[branch]=main -f source[path]=/docs
gh api repos/seyhunak/os-skill/pages --jq '{status, html_url, source}'
```

---

## FAQ

**Is this another task manager?**
No. It reduces load: max 3 daily priorities, explicit drop lists, and a default action of *ignore* for low-relevance input.

**Does it replace my OKRs / projects / calendar?**
No — it reads them. Your Obsidian `OKRs.md` stays the strategic source of truth; OS never restructures it.

**What if an integration isn't connected?**
OS says so, names the gap, and keeps working from available sources. It never fabricates reads.

**What does it do with my data?**
Retrieves only what's needed for the current task, caches distilled facts (not raw dumps) in your own vault, and never reproduces sensitive content when a derived fact suffices.

**Why Composio v3, not the CLI?**
The `composio-core` 0.7.x CLI targets a retired backend (HTTP 410 on every API call). The v3 SDK (`composio` ≥ 0.21) and dashboard are the working paths.

**Which agents does it work with?**
Any agent that loads `SKILL.md`-style skills: Claude Code (`~/.claude/skills/os/`), OpenCode and others (`~/.agents/skills/os/`).

---

## Roadmap

- [ ] Calendar write-back (proposed blocks → confirmed events, gated)
- [ ] Meeting prep packs (purpose · participants · history · open questions · desired outcome)
- [ ] Weekly review automation against the ledger
- [ ] More evidence adapters (Jira, Notion, Drive — Linear connected 09-16)
- [ ] Per-repo engineering setup guide (`docs/engineering.md`)

---

## Contributing

Small, reviewable PRs. Keep `SKILL.md` + `references/` exact mirrors of the working installed skill; put guides and site changes in `README.md`/`docs/`. Never commit secrets, tokens, or private vault content.

---

## License

[MIT](./LICENSE.md) — © 2026 Seyhun Akyurek. See the license file for terms.
