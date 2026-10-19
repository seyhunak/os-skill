# OS — Personal Operating System

![version](https://img.shields.io/badge/version-2.0.2-blue)
![license](https://img.shields.io/badge/license-MIT-green)
![composio](https://img.shields.io/badge/composio-v3_API-orange)
![platform](https://img.shields.io/badge/platform-macOS_%7C_Claude_Code_%7C_OpenCode-lightgrey)
![skill](https://img.shields.io/badge/skill-SKILL.md_%2B_references-purple)

An agent skill that turns a coding assistant (Claude Code, Codex, OpenCode, or any skill-compatible agent) into your **Personal Operating System**: it connects your goals, communications, time, and work evidence — then tells you what deserves attention, executes digital tasks, delegates with clarity, and logs everything as evidence.

> **Fewer things. Better choices. More execution. Clear evidence. Continuous adjustment.**

- 📖 **Docs site:** `https://seyhunak.github.io/os-skill/` *(GitHub Pages — see [Docs](#docs-website-github-pages))*
- 🧭 **Operating persona:** [`references/Persona.md`](./references/Persona.md) — who the operator is becoming; every brief, review, and recommendation is guided through it
- 📜 **Full operating manual:** [`SKILL.md`](./SKILL.md) (slim v2 router, ~120 lines) + [`references/`](./references) (decide · composio · onboarding · intelligence · briefs · vault · mobile · okrs + live vault-state mirror) + [`act/`](./act) (vendored source of the forced count)
- 🧾 **License:** [MIT](./LICENSE.md)
- 🗒️ **Changelog:** see [Changelog](#changelog) below

---

## Table of contents

- [Why OS exists](#why-os-exists)
- [Persona: who you are becoming](#persona-who-you-are-becoming)
- [How it works](#how-it-works)
- [Security, performance, LLM cost & os-mobile](#security-performance-llm-cost--os-mobile)
- [Commands](#commands)
- [Delegate without micromanaging](#delegate-without-micromanaging)
- [Weekly horizon check](#weekly-horizon-check)
- [Architecture & integrations](#architecture--integrations)
- [Toolkit registry](#toolkit-registry)
- [Daily pull budget & caching](#daily-pull-budget--caching)
- [Toolkit scans](#toolkit-scans)
- [Reports & briefs](#reports--briefs)
- [Installation](#installation)
- [Composio setup](#composio-setup)
- [Obsidian vault layout](#obsidian-vault-layout)
- [Live vault-state mirror](#live-vault-state-mirror)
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
5. **Execute** digital work itself via integrations, delegate physical-world work to you with a log-back loop — and hand outcomes to other people with a verification loop.
6. **Prove** progress with evidence (tool outputs and numbers), never activity theater.
7. **Review** daily and weekly against a long-term horizon, then adjust — so drift gets caught in days, not quarters.

---

## Persona: who you are becoming

OS doesn't just track tasks — it guides you toward the operator you want to be. That direction lives in one file, in your words, read every session:

**`OS/Persona.md`** (mirrored here as [`references/Persona.md`](./references/Persona.md)):

> Think deeply. Choose carefully. Move quickly. Build technically credible solutions. Give capable people autonomy. Maintain high standards. Focus time on the highest-leverage problems. Learn continuously. Build systems that scale beyond you.

The full brief covers 23 traits — first principles, high-leverage problems, long-term direction translated into this week's actions, technical credibility, product closeness, reversible-fast / irreversible-careful, "done" vs production-good, exceptional people, autonomy with clarity, directness, leverage over effort, continuous reallocation of attention, outcomes over activity, ambition grounded in shipped reality — plus the leadership balance (technical depth · strategic judgment · product understanding · execution speed · talent/delegation · clear communication · high standards · long-term thinking).

How OS applies it (derived guidance, not user text):

- **Priorities** are leverage-ranked, max 3, each KR-mapped or an explicit drop candidate.
- **Misses** are named with numbers and reasons — ideas challenged, never the person.
- **Reversible** steps run fast; **irreversible** ones stay gated. Never blurred.
- **Lists that never shrink are fiction** — `defer`/`drop` are first-class verbs, and a 3-day-uncarried item gets a verdict, not a bigger counter.
- **Wrong fast** — stale reads are corrected openly when live pulls contradict them.
- Intensity is never imitated for its own sake. The thing being built is ambition + rigor + leverage + autonomy + relentless focus on important outcomes.

The trait list is user canon — OS reads it, never restructures it. The 5–10yr direction lines (which the [weekly horizon check](#weekly-horizon-check) reads) live there too.

---

## How it works

Every interaction runs one cycle:

```
OBSERVE → UNDERSTAND → CONNECT → PRIORITIZE → PLAN
→ EXECUTE → COLLECT EVIDENCE → MEASURE → REVIEW → ADJUST
```

| Phase | What happens |
|---|---|
| **Observe** | Reads OKRs, persona, state, then Gmail, Calendar, GitHub, Zoho Invoice, Slack, Supabase via [Composio](https://composio.dev) (v3 API). At most **one live pull per toolkit per day**; everything else reads the vault cache. |
| **Understand** | Classifies mail (action / waiting-on-you / waiting-on-other / info / newsletter / low-value / no-action), extracts commitments, deadlines, owners, and evidence. Calendar becomes the capacity model (meetings vs. execution time). |
| **Connect** | Every finding maps to one of your OKRs (`[O1]`…`[O7]`). Anything serving no KR is labeled `[UNALIGNED — drop/defer candidate]` instead of becoming a task. |
| **Prioritize** | Attention ≈ strategic importance × urgency × deviation from target × dependency impact × consequence of delay × confidence. Output: **max 3 daily priorities**, leverage-ranked through the persona. |
| **Plan** | Anchors tasks to real calendar blocks; surfaces overcommitment with tradeoffs (move / reduce scope / delegate / defer / cancel / renegotiate). Never solves overload with a longer list. |
| **Execute** | *Digital* tasks (fetch, search, list, query) run immediately through Composio. *Physical* tasks (train, study, calls, travel) are delegated to you precisely — verb + object + outcome + duration — and only count when you log back. Outcomes owned by *others* go through [`delegate`](#delegate-without-micromanaging) with a verification date. |
| **Log** | Every session appends one entry to `OS/Ledger.md` (done · KR deltas · decisions · carryover · at-risk flags) and syncs the vault via explicit-pathspec commit + push. Numbers over adjectives; unknown stays unknown. |
| **Review** | Morning brief, evening brief, weekly review with [horizon check](#weekly-horizon-check), monthly review, and on-demand full reports. Behavior-vs-goals drift is surfaced honestly. |

Every decision — brief, scan, review, or a genuine either-or — runs one framework: [`references/decide.md`](./references/decide.md). The spine is **GOAL → CONSTRAINTS → OPTIONS → RISKS → DECIDE → ACT → REVIEW**. Steps 3–5 switch to the **forced count** (options → possibilities → count → constraints → forced decision → decision document) when the choice is real. OS decides **why / what / when**; the count decides **which**. Verdicts return to the ledger with confidence scores and owned actions.

---

## Security, performance, LLM cost & os-mobile

### os-mobile (phone companion)

A tailnet-only web page (`OS/Mobile/server.py`, binds `127.0.0.1:8765`, exposed via `tailscale serve`) plus an Expo/React Native iOS companion app. It reads the brief, ledger, inbox, and browses the whole vault offline; the only write it performs is appending timestamped entries to `Inbox/Mobile - Inbox.md` via `POST /log`.

- **Security:** token auth via `hmac.compare_digest` (constant-time); token file forced to `0600`; `vault_path()` enforces `relative_to(ROOT)` (no traversal); `/raw` capped at 50 MB; headers `nosniff` + `no-referrer` + `no-store`. Token travels in the URL query (known leak risk, deferred). App stores the token in SecureStore (iOS keychain); Face ID/Touch ID gate after 60s background; `forget()` wipes keychain, PageCache, and WebView storage. Web target falls back to `localStorage` (weaker — desk convenience only).
- **Performance:** `ThreadingHTTPServer` + gzip; offline manifest cached 30s; `_VIEW_CACHE` is an LRU `OrderedDict` capped at 500; search caps reads at 300 KB / 8,000 files. Client mirrors the whole vault into IndexedDB (offline pack), syncs every 2h by default (configurable via `os.sync.interval`) with a `since` version check; removed the old 10-min full WebView reload. `AbortController` timeouts: 5s probe, 8s fetch.
- **LLM cost:** **$0.** os-mobile is a viewer/cache — no model calls. Bandwidth is the real cost (full-vault syncs on mobile data).

### Security (OS core)

- Vault is a private git repo; secrets/OAuth keys live only in `~/.zshrc`/env, never in chat or vault. `.gitignore` excludes agent config dirs, `node_modules`, `.DS_Store`, workspace state.
- os-mobile token redaction: meeting links/IDs/passcodes never stored; credentials-free prep files only.
- Ledger/briefs track **personal progress only** — technical work lives in git commits, never in briefs (no "how the system was built" detail).

### Performance (OS core)

- Daily pull budget: at most one live pull per toolkit per day; everything else reads `OS/Cache/`. Evening review never pulls.
- Daemon (`os-summary.sh`, launchd every 3h) is cache-only — zero pulls, zero writes, quiet hours 23:00–07:00.
- Compressed prompts (`OS/Mobile/compressed_prompts.py`) cut input tokens 5–10× by reading references/caches/inbox on demand.

### LLM / token cost

| Operation | Turns | Cost |
|---|---|---|
| Morning brief (live, 6 pulls) | 3–5 | $0.30–$0.50 |
| Evening brief (cache-only) | 1 | $0.10 |
| Full report | 5–8 | $0.50–$0.80 |
| **Monthly (daily use)** | | **~$12–$18** |

Agent turns billed at $0.10/turn (agent-engine). Composio pulls are quota-based (not per-call). Ledger logs `Turns:` per entry for visibility.

### Use cases

- **Daily:** morning/evening briefs, overwhelm protocol, mobile capture → auto-triaged ledger.
- **Job search (O1):** application tracker (evidenced vs. claimed, conversion), duplicate detection, warm-thread tracking, interview prep, posting scans.
- **Goals & discipline:** OKR health (🟢/🟡/🔴/⚪/⏸/✅), German 3h/day + training, protected work-free day, consulting revenue ($0-day counter, invoices, domain expiry).
- **Operations:** nudge/waiting-on decisions, meeting prep, time-blocking, delegation with verification, stale-item revival, people files, cost/spend vs. cap.
- **Knowledge/vault:** full vault browse on phone (offline), search across names + contents, decision documents via forced-elimination count.
- **Infrastructure:** os-mobile tailnet access, offline vault mirror, new-brief banner, Face ID gate, appearance control, pull-to-refresh.

---


Invoke the skill (`OS`), then say any of these. Replies stay concise (brief first, detail on request) unless the command is the full report.

| Say | Command | Output |
|---|---|---|
| `brief`, `morning`, `morning brief`, `today`, `what should I do today` | **Morning brief** | 3 priorities · calendar constraints · commitments due/overdue · goal-health changes · risks · AI radar (max 3) · one recommendation → `OS/Briefs/YYYY-MM-DD-morning.md` |
| `evening`, `evening review`, `wrap up`, `end of day` | **Evening brief** | Completed / missed / why / learned / carryover / drop / tomorrow's 3 → `OS/Briefs/YYYY-MM-DD-evening.md` + ledger entry |
| `overwhelmed`, `too much to do`, `don't know where to start` | **Overwhelm protocol** | Stops new work; surfaces 3 highest-leverage actions + what can wait + what to drop. Reply only. |
| `week ahead`, `weekly plan`, `weekly review` | **Weekly** | Strategic focus · top outcomes · commitments · at-risk items · calendar constraints · stop/defer list · **horizon check** → `OS/Reviews/YYYY-Wxx.md` |
| `log`, `log progress`, `sync`, `update os` | **Log & sync** | Appends ledger entry + commits + pushes the vault |
| `report`, `full report`, `status` | **Full Report** | Scans all live sources, maps everything to OKRs, ranked attention list, open tasks with `OS`/`YOU` owners, schedule, commitments & waiting-on, evidence log, dropped/deferred, act checklist → `OS/Reviews/YYYY-MM-DD-report.md`. The one output allowed to be long. |
| `scan gmail` / `calendar` / `zoho` / `github` / `supabase` / `slack` / `ga` (+ asana, hubspot, todoist, linear, search_console, hackernews) | **Toolkit scan** | Cache-first read → KR-tagged findings → concrete actions. Never a raw dump. |
| `decide`, `act on this`, `decide for me`, `which should I choose` | **Decision routing** | OPC protocol → decision document; verdict logged, actions owned |
| `delegate <outcome> to <name>` | **Delegate** | Drafted handoff (outcome + constraints + non-goals + verification date), gated before sending, logged — see below |
| `nudge` / `waiting on` | **Nudge** | Oldest waiting-on → Act nudge-or-drop → draft or ledger drop. Never auto-sends. |
| `prep <meeting>` | **Prep** | Purpose · participants · history · open questions · outcome · prep checklist |
| `block` / `timebox` | **Block** | Priorities → proposed calendar events, confirmed per event |
| `followup` | **Followup** | Draft from outcome notes + history; sending separately gated |
| `defer` / `drop <item>` | **Defer / Drop** | Ledger-logged with reason — no silent decay |
| `cost` / `spend` | **Cost** | Spend vs monthly cap, burn rate, cheapest lever; warns at 80% |
| `people <name>` | **People** | `OS/People/<name>.md`: context, threads, last touch, next move + **capability read** (capability · curiosity · ownership · integrity, one evidence line each) |
| `stale` | **Stale** | Rot list (>14d) across all sources → Act-ready revive-or-drop feed |
| `okrs` / `generate okrs` / `new okrs` | **Generate OKRs** | Asks goals → KRs → target years → drafts `OKR/OKRs.md` → writes on approval + aligns State/baseline |

---

## Delegate without micromanaging

`delegate <outcome> to <name>` hands an outcome to a capable person and gets out of the way:

1. **Draft** — what "done" looks like, hard constraints, explicit non-goals, one check-in date. Gated before it goes anywhere.
2. **Log** — the handoff lands in the ledger with the verification date as its follow-up trigger.
3. **Verify the outcome, never the process** — the check-in inspects the result against "done". Autonomy with clarity.
4. **No silent decay** — an unverified handoff past its date becomes a `nudge` candidate automatically.

Owner choice is fed by `people` files, whose capability read accumulates hiring/delegation judgment over time (demonstrated capability, curiosity, ownership, integrity — each with one evidence line, never adjectives alone). No command can interview anyone or build culture — only repeated delegation with clear outcomes does that. OS tracks the repetitions; you create the culture.

---

## Weekly horizon check

Every weekly plan and review answers one standing question from the persona (long-term direction → this week):

> **Does this week's 3–5 serve the 5–10yr direction?**

The direction lives as 3 lines in `OS/Persona.md` (OKR north stars until written there). A week that doesn't serve it is replanned — or explicitly logged as a maintenance week *with reason*. Never silently off-course.

---

## Architecture & integrations

All external access goes through **Composio** — never service-native SDKs, never pasted secrets.

```
                  OS
                          │
                 ┌────────▼────────┐
                 │ Reasoning Layer │
                 │  (this skill +  │
                 │   persona lens) │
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
- **Proxy reads** (GitHub/Asana/HubSpot/Todoist/Linear/Notion/Airtable/GA/Search Console): `c.tools.proxy(endpoint, method, connected_account_id=...)` — Asana paths take no `/api/1.0` prefix; Linear is GraphQL POST `/graphql`.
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

Bonus toolkits observed in the reference setup: Sheets, Docs, Tasks, Vercel, LeadIQ, Calendly, SerpApi, Bugsnag.

**Write policy (default READ ONLY):** safe reads (fetch/list/search/get/query) run freely. Consequential writes — posts, invoices, product writes, calendar creates, outbound emails, sent handoffs — require explicit confirmation unless pre-authorized. An explicit task order ("do X") authorizes that job's low-risk reversible steps, but never irreversible ones.

**Known call-shape lessons** (in [`references/Commands.md`](./references/Commands.md)): `c.tools.proxy` takes `body=`, not `data=`; `SLACK_FETCH_CONVERSATION_HISTORY` needs an explicit `limit` or it silently returns `[]`; Asana paths take no `/api/1.0` prefix; paginate `connected_accounts.list` (default page is 50). A zero-result pull must be confirmed by a second call shape before it is recorded as a zero.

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
- **Evening brief** — `TODAY`: completed / missed / why / learned / carryover / drop / tomorrow (3). Ledger entry appended. A list carried 3+ days without execution gets a verdict (defer/drop), not a bigger counter.
- **Full Report** (`report`/`status`) — executive summary (≤5 lines) · goal health per KR with evidence and deltas · ranked attention list · open tasks · schedule anchored to real blocks · commitments & waiting-on (explicit vs inferred, with ages) · evidence log (tool outputs, counts, IDs) · dropped/deferred with reasons · guide-to-act checklist (numbered physical actions + what OS already executed digitally).
- **Weekly / monthly reviews** — wins, KR progress, stalled projects, time allocation, goal drift, things to stop doing, next week's 3–5 priorities, **horizon check**.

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

Then invoke with `OS`, `brief`, `evening`, `status`, `delegate`, or `overwhelmed`.

**Verify the install:**

```bash
ls ~/.claude/skills/os ~/.agents/skills/os 2>/dev/null
head -5 ~/.agents/skills/os/SKILL.md   # frontmatter: name: os, version: 2.0.2
ls ~/.agents/skills/os/references      # briefs.md composio.md decide.md intelligence.md mobile.md okrs.md onboarding.md vault.md + Commands/Ledger/Persona/State mirrors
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
    ├── State.md     # baseline: KR summary, connections, autonomy, preferences + persona pointer
    ├── Persona.md   # who you are becoming (verbatim user canon + derived OS guidance)
    ├── Ledger.md    # append-only OS progress log (one entry per session)
    ├── Briefs/      # current day only: YYYY-MM-DD-morning.md, YYYY-MM-DD-evening.md + active prep files
    ├── Reviews/     # current day only: YYYY-MM-DD-report.md, YYYY-Wxx.md, YYYY-MM.md
    ├── Cache/       # current day only: YYYY-MM-DD-<toolkit>.md (daily pulls, distilled facts)
    ├── People/      # per-person files (created on first reference): context, threads, capability read
    └── Archives/    # retired Briefs/Cache/Reviews files from previous days
        ├── Briefs/
        ├── Cache/
        └── Reviews/
```

**Retention policy:** `Briefs/`, `Cache/`, and `Reviews/` hold only the **current day's** files. When a new day's brief/cache is generated, the previous day's files move to `OS/Archives/<subfolder>/` (move, never copy, never delete). `Ledger.md` and `State.md` are continuous and never archive.

**Sync rule:** every vault write ends with an explicit-pathspec commit + push — never `git add -A` (keeps `.env` and drafts out):

```bash
export OBSIDIAN_VAULT="/path/to/vault"
git -C "$OBSIDIAN_VAULT" add "OS/Ledger.md" "OS/State.md" "OS/Briefs/..." "OS/Reviews/..."
git -C "$OBSIDIAN_VAULT" commit -m "os: <what changed>"
git -C "$OBSIDIAN_VAULT" push origin main
```

---

## Live vault-state mirror

`references/` in this repo carries two kinds of files:

| Kind | Files | Rule |
|---|---|---|
| **Skill docs** (canon here) | `briefs.md`, `composio.md`, `decide.md`, `intelligence.md`, `mobile.md`, `okrs.md`, `onboarding.md`, `vault.md` | Byte-mirrors of the installed skill; verify with `diff -r` before pushing |
| **Vault-state snapshot** (canon in the vault) | `Commands.md`, `Ledger.md`, `State.md`, `Persona.md` | Point-in-time mirror of the live `OS/` folder; re-synced on request, never auto-updated |

The vault is the only writable canon for state. This repo is the canon for skill behavior. Both are private — account IDs and history stay out of public.

---

## Autonomy levels

| Level | Meaning |
|---|---|
| `READ ONLY` (default) | Analyze and recommend; you decide. Vault writes need per-case approval. |
| `ASSISTED` | Create drafts, tasks, plans, proposed calendar blocks; write after approval. |
| `AUTOMATED` | Execute explicitly pre-authorized low-risk actions directly. |

Consequential external actions (send, cancel, commit you to someone, apply, purchase, delete, sent handoffs) always require explicit confirmation unless pre-authorized. The agent recommends; you decide. Secrets never touch chat.

---

## A day with OS (example)

```
Morning   You: "brief"
          OS: pulls each toolkit once, caches to OS/Cache/,
              writes OS/Briefs/...-morning.md —
              3 leverage-ranked priorities, calendar, risks,
              one recommendation. Horizon: does today serve the 5yr line?

Midday    You: "scan gmail"
          OS: cache hit — classifies, extracts 2 commitments [O1][O3],
              proposes nudges. You approve one; OS executes via Composio.

Afternoon You: "delegate onboarding checklist to Deniz"
          OS: drafts handoff (outcome + constraints + non-goals +
              Friday verification), you approve, OS logs it with
              Friday as the follow-up trigger.

Evening   You: "German 30m done, 3 apps sent, no Clario prep yet"
          OS: instruct→log-back→ledger loop; appends OS/Ledger.md
              (O1 72→75), writes OS/Briefs/...-evening.md,
              commits + pushes. Undecided items get verdicts, not counters.
```

---

## Syncing this repo

Source of truth for day-to-day skill edits is the installed skill. To publish:

```bash
cp ~/.agents/skills/os/SKILL.md ./SKILL.md   # or from ~/.claude/skills/os/
cp -r ~/.agents/skills/os/references ./references   # skill docs only — or copy files explicitly to keep the vault-state mirror intact
git add SKILL.md references README.md docs act
git commit -m "os: <what changed>"
git push origin main
```

`SKILL.md` + skill-doc `references/` here mirror the installed skill — check with `diff -r` before pushing. Vault-state files (`Commands.md`, `Ledger.md`, `State.md`, `Persona.md`) are snapshots — refresh with an explicit copy from the vault, never `cp -r`.

---

## Changelog

### v2.0.2 (2026-10-16)
- **Vault map corrected against the 2026-10-16 consolidation.** `Career/Resume/` no longer holds loose `Resume - *.md` variants and no longer has `Resumes/` or `Documents/`: variants and rendered CVs live in `Career/Resume/CV/`, with `Template/`, `Recruiters/`, `Supporting Documents/` and `Scripts/` as siblings. `Career/Contacts/` never existed and is gone from the map; `Content/Collect/` now lists Shopping, Travel and Video alongside Auto.
- **The two resume automation hooks are recorded as broken, not as working.** `build_pdf.py` and `score_ats.py` still glob `Career/Resume/Resume - *.md`, which matches nothing after the move. The vault README and `references/vault.md` both say so and mark the one-line fix as owed, so no future session cites a hook that cannot find its input.
- **Version drift fixed:** the README badge and install-verification example both claimed 2.0.0 while `SKILL.md` said 2.0.1.

### v2.0.1 (2026-10-16)
- **Reorg path fixes.** The mobile inbox is `Inbox/Mobile - Inbox.md` — clippings moved a second time, out of `Inbox/Collect/`. Read-first step 6 and the vault maps in `SKILL.md` / `references/vault.md` now say so; the old path is documented as dead, not silently dropped.
- **New `references/mobile.md`** — the phone surface: tailnet URL, `~/.os-mobile-token` (mode 600), LaunchAgent `com.seyhun.os-mobile`, the `?theme=auto|light|dark` parameter, the one file the page may write, and the token-redaction rule. Wired into the router table and the `OS/` folder map, which now lists `Mobile/` (page + iOS app).
- **Why a mobile doc at all:** the phone became a real OS surface — it files log-backs that the next session triages — and none of it was written down outside this machine.
- **The app↔page contract is recorded too:** setup prefills the tailnet URL (so a fresh install pastes only the token, into the keychain), and the app frames the page with `?embed=1` so the page drops its own brand row — the shell bar already carries the mark, name and masked host. A documented contract is what stops the next session "fixing" the missing header.

### Unreleased (persona-guided OS)
- **Single decision framework.** `references/decide.md` is now the whole decision authority: the spine **GOAL → CONSTRAINTS → OPTIONS → RISKS → DECIDE → ACT → REVIEW** runs on every OS task, and steps 3–5 switch to the vendored Act **forced count** when the choice is genuine. Replaces the two-process split (`decide.md` + `decisions.md` with a boundary clause); `references/decisions.md` is deleted, `act/` stays only as the upstream source of the count. Loaded as Read-first #1.
- New **`delegate <outcome> to <name>`** lifecycle command — drafted handoffs (outcome + constraints + non-goals + verification date), gated, ledger-logged; overdue check-ins become `nudge` candidates.
- **`people` capability read** — per-person files record capability/curiosity/ownership/integrity with one evidence line each; feeds owner choice for delegation.
- **Weekly horizon check** — every plan and review answers whether the week's 3–5 serve the 5–10yr direction (`OS/Persona.md`); off-course weeks are replanned or logged as maintenance weeks with reason.
- **Operating persona** — `OS/Persona.md` saved verbatim as user canon + derived OS guidance; wired into `State.md`, loaded every session via Read-first.
- **Vault-state mirror** — `references/Commands.md`, `Ledger.md`, `State.md`, `Persona.md` snapshot the live vault (point-in-time, re-synced on request).
- **Evening-brief discipline** — 3-day-uncarried items get verdicts (defer/drop), not bigger counters; briefs on quiet, deadline-free days are optional.

### v2.0.0 (2026-09-17)
- Slim router: `SKILL.md` 1,895 → ~120 lines; details moved to `references/` (progressive disclosure, lower token cost).
- Fixed duplicate `Weekly Planning Output` header; merged 4 overlapping onboarding sections into one flow.
- Synced registry with 2026-09-17 census (123 accounts): Exa ACTIVE, Search Console/HN/Asana/HubSpot/Todoist/Linear/Notion/Airtable/GA live; Tavily/Firecrawl/X unconnected; Reddit expired.
- Composio: pagination via `next_cursor` (default page 50), multi-account pinning (Gmail ×3, Calendar ×3), Asana no-prefix + Linear GraphQL proxy lessons, onboarding/reconnect pull-budget exception.
- Added redaction rule (meeting links/IDs/passcodes never in vault), `OKR/OKRs.md` primacy + numbering-drift rule, pointer to `OS/Commands.md` as live runbook.
- Tightened trigger description (no longer fires on pure dev tasks).
- New: `references/decisions.md` summary of vendored Act OPC protocol.
- New: `okrs` / `generate okrs` command (goals → KRs → target years → `OKR/OKRs.md` + State/baseline alignment).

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
No. It reduces load: max 3 daily priorities, explicit drop lists, verdicts instead of counters, and a default action of *ignore* for low-relevance input.

**Does it replace my OKRs / projects / calendar?**
No — it reads them. Your Obsidian `OKRs.md` stays the strategic source of truth; OS never restructures it.

**What is the persona?**
Your description of the operator you want to become, stored verbatim in `OS/Persona.md`. OS guides every brief and recommendation through it — leverage-ranked priorities, direct misses with numbers, reversible-fast / irreversible-gated — without imitating intensity for its own sake.

**What if an integration isn't connected?**
OS says so, names the gap, and keeps working from available sources. It never fabricates reads.

**What does it do with my data?**
Retrieves only what's needed for the current task, caches distilled facts (not raw dumps) in your own vault, and never reproduces sensitive content when a derived fact suffices. The repo mirror is private, like the vault.

**Why Composio v3, not the CLI?**
The `composio-core` 0.7.x CLI targets a retired backend (HTTP 410 on every API call). The v3 SDK (`composio` ≥ 0.21) and dashboard are the working paths.

**Which agents does it work with?**
Any agent that loads `SKILL.md`-style skills: Claude Code (`~/.claude/skills/os/`), OpenCode and others (`~/.agents/skills/os/`).

---

## Roadmap

- [x] Meeting prep packs (`prep` — purpose · participants · history · open questions · desired outcome)
- [x] Weekly review against the ledger (now with horizon check)
- [x] Delegation with verification loop (`delegate` + `people` capability read)
- [ ] 5–10yr direction lines in `OS/Persona.md` (the horizon check's missing input)
- [ ] Calendar write-back (proposed blocks → confirmed events, gated)
- [ ] More evidence adapters (Jira, Drive — Linear/Notion/Airtable/GA connected)
- [ ] Per-repo engineering setup guide (`docs/engineering.md`)

---

## Contributing

Small, reviewable PRs. Keep `SKILL.md` + skill-doc `references/` exact mirrors of the working installed skill; put guides and site changes in `README.md`/`docs/`. Vault-state snapshots (`Commands.md`, `Ledger.md`, `State.md`, `Persona.md`) refresh only by explicit copy from the vault. Never commit secrets, tokens, or public vault content — this repo stays private while it carries state.

---

## License

[MIT](./LICENSE.md) — © 2026 Seyhun Akyurek. See the license file for terms.
