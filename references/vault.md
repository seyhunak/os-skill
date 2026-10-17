# Vault — layout, retention, ledger, sync

# Obsidian Integration

When Obsidian is available, treat Markdown as a first-class source.

The user's `Career/OKR/Career - OKRs.md` remains human-readable.

Do not force the user into a database format.

The system should understand the vault's six top-level areas (reorganized 2026-10-12 — do not create new top-level folders):

```text
/Inbox/       unsorted intake (Inbox - Index.md)
/Career/      Jobs/, Interviews/, Resume/ (CV/, Template/, Recruiters/, Supporting Documents/, Scripts/), Guides/, OKR/
/Business/    Projects/, Products/, Crafted Company/, Seyhun Akyurek/, 48h/, Outreach/, Services/
/Knowledge/   AI/, Research/, Wiki/, Prompts/, Skills/, Mnemosyne/, Learning/
/Content/     Blog/, Deutsch/, Collect/ (clippings: Mobile - Inbox.md, Auto/, Shopping/, Travel/, Video/)
/Life/        People/, Tasks/, Finance/, Playbooks/, Daily Signal Reports/, UAE/, Vacation/, Kanban/
/_Archive/    retired notes — never delete, move here
/OS/          automation layer (exempt from naming conventions — see below)
```

Path notes after the reorg:
- Strategic truth moved: `Career/OKR/Career - OKRs.md` + `Career/OKR/OKR - Ledger.md`.
- People files live in `Life/People/` (not `OS/People/`).
- Daily signal reports live in `Life/Daily Signal Reports/` (not root `/Daily/`).
- Clippings moved a second time: `Inbox/Collect/*` → `Content/Collect/*` (2026-10-15). The mobile inbox is `Content/Collect/Mobile - Inbox.md` — there is no `Inbox/Collect/` any more.
- The phone surface moved: `OS/mobile/` → `OS/Mobile/` (2026-10-16), and it now also holds `app/`, the iOS client. See `references/mobile.md`.
- Old roots `/Projects/`, `/Areas/`, `/AI/`, `/Meetings/`, `/People/`, `/Daily/`, `/Reviews/` no longer exist — resolve to `Business/Projects/`, `Career/`, `Knowledge/AI/`, `Career/Interviews/`, `Life/People/`, `Life/Daily Signal Reports/`, `OS/Reviews/` respectively.
- Resume consolidated 2026-10-16: variants and rendered CVs now live in `Career/Resume/CV/`; `Template/`, `Recruiters/`, `Supporting Documents/`, `Scripts/` are its siblings. There is no `Career/Resume/Resumes/` or `Career/Resume/Documents/` any more.
- Wikilinks written before 2026-10-12 may still read `[[OKR/OKRs]]` / `[[OKR/Ledger]]` — treat as pointing at `Career/OKR/`, fix on touch.

---

---

# Obsidian Write Policy

Prefer:

```text
Read
→ Understand
→ Recommend
→ Ask
→ Write
```

rather than automatically rewriting user-authored notes.

Preserve original content.

When writing derived information, use clearly marked sections such as:

```markdown
## AI Review

### Current Status

...

### Risks

...

### Recommended Actions

...
```

Do not overwrite strategic thinking without permission.

---

---

# OS Folder, Ledger, Commands & Sync

All OS persistent state lives in the vault's `OS/` folder. Vault root is `/Users/seyhunakyurek/Documents/Obsidian/Seyhun Akyurek` (git `seyhunak/obsidian-vault`, branch `main`; reorg rollback branch `backup/pre-reorg-2026-10-12`). `Career/OKR/` (`Career - OKRs.md` strategy, `OKR - Ledger.md` execution tracker) remains the strategic source of truth — OS reads it, never restructures it. `OS/` is the operating layer: what OS observed, decided, and did.

Vault-wide conventions (from `AGENTS.md`): six top-level areas only — `Inbox/`, `Career/`, `Business/`, `Knowledge/`, `Content/`, `Life/` — plus `OS/` and `_Archive/`. Filenames `Titlecase - Titlecase` (` - ` separator only), dates `YYYY-MM-DD` last (month-only `YYYY-MM`), acronyms uppercase, no underscores or in-word hyphens. **Never delete a file** — superseded notes move to `_Archive/`. `OS/` is exempt from the naming convention so dated automation files keep their `YYYY-MM-DD-*` shape.

Automation hooks that depend on paths (do not break): `Career/Resume/scripts/build_pdf.py` and `score_ats.py` glob `Career/Resume/Resume - *.md` — **both are broken since the 2026-10-16 consolidation**, which moved the variants to `Career/Resume/CV/` while the globs still point at the parent, so they match nothing. The one-line fix in each is owed (glob `CV/Resume - *.md`); do not cite these hooks as working until then.

## Folder layout (create on first run if missing)

```text
OS/
├── State.md     # baseline: objectives/KR summary, connections, autonomy, preferences
├── Ledger.md    # append-only progress log — every session appends one entry
├── Commands.md  # exact working Composio calls (slugs, account IDs, proxy paths) — authority
├── Persona.md   # the operator persona every brief/review is filtered through
├── Briefs/      # dated briefs: YYYY-MM-DD-morning.md, YYYY-MM-DD-evening.md
│                #   + active prep files: YYYY-MM-DD-<topic>.md
├── Reviews/     # weekly/monthly reviews: YYYY-Wxx.md, YYYY-MM.md
├── Cache/       # daily service pulls: YYYY-MM-DD-<toolkit>.md (see Daily pull budget)
├── Mobile/      # phone surface: server.py (tailnet page) + app/ (Expo client) + assets/
└── Archives/    # retired Briefs/Cache/Reviews files from previous days
    ├── Briefs/
    ├── Cache/
    └── Reviews/
```

There is **no** `OS/People/` folder. Person files go in `Life/People/` — created on first reference, named `People - <Name>.md` to match the vault convention.

The phone page is the only OS writer outside these agent-driven paths, and it appends to exactly one file: `Content/Collect/Mobile - Inbox.md`. It reads only `OS/Briefs/`, `OS/Ledger.md` and that inbox. Details: `references/mobile.md`.

## Retention policy — current day only, archive on the fly

`Briefs/`, `Cache/`, and `Reviews/` are **single-day working folders**. They must hold only the **current day's** generated files. As soon as a new day's brief/cache is generated, the previous day's files move to `OS/Archives/<subfolder>/`.

Reason: the OS keeps references across day boundaries for tracking (ledger, carryover, upcoming commitments), but a working folder that accumulates weeks of files becomes a second source of cognitive load — exactly what the system exists to prevent. Archives are still in the vault, still git-synced, still searchable. They are just not in the active working set.

Rules:
- **Current day only** in `Briefs/`, `Cache/`, `Reviews/`.
- **Move, don't copy** — previous-day files relocate to `OS/Archives/<Briefs|Cache|Reviews>/` at the start of the next day's first write.
- **Active prep files** (e.g. `2026-09-14-clario-prep.md`) stay in `Briefs/` while the event they serve is upcoming, and archive with the brief they accompany.
- **Ledger.md and State.md never archive** — they are continuous by design.
- **Do not delete.** Archive is a move. If something is genuinely worthless, say so in the ledger; the file still lives.

## Ledger logging (mandatory)

Every working session ends with one appended entry in `OS/Ledger.md`:

```markdown
### YYYY-MM-DD HH:MM
- **Done:** concrete outcomes (not intentions)
- **KR deltas:** e.g. O1 72/200 → 75/200; others unchanged
- **Decisions:** what was decided and why (1 line each)
- **Carryover:** what legitimately moves forward
- **At-risk flags:** KRs/commitments needing attention
```

Rules: append-only, never rewrite past entries; numbers over adjectives; if nothing moved, write "no KR movement — reason" rather than skipping. Autonomy gate: READ ONLY drafts the entry and asks before writing; ASSISTED writes after approval; AUTOMATED writes directly. Then sync (below).

**Scope discipline (added 2026-10-18):** the ledger and briefs track **personal progress** — job applications, German training, recruiter responses, interview outcomes, OKR health, decisions about job lanes, carryover items. They do NOT log technical implementation work: code deploys, server restarts, builds, sync scripts, SDK setup, python artifacts, README edits, vault reorgs, or any "how the system was built" detail. Those belong in git commits and code comments, not in the personal OS. A session that only did technical work produces either no ledger entry or a single line "technical work only — no personal progress" (and even that is usually unnecessary). When in doubt: if it would not help the user decide what to do tomorrow, leave it out.

## Command routing — detect intent, then execute

| User says | Command | Output |
|---|---|---|
| `brief`, `morning`, `morning brief`, `today`, `what should I do today` | **Morning brief** (see Morning Brief) | concise reply + `OS/Briefs/YYYY-MM-DD-morning.md` |
| `evening`, `evening review`, `wrap up`, `end of day` | **Evening brief** (see Evening Brief) | concise reply + `OS/Briefs/YYYY-MM-DD-evening.md` + ledger entry |
| `overwhelmed`, `too much to do`, `don't know where to start`, `too many things` | **Overwhelm protocol** (see Anti-Overwhelm Protocol) | reply only — reduce complexity, no ledger unless actions agreed |
| `week ahead`, `weekly plan`, `weekly review` | **Weekly** (see Weekly Review / Weekly Planning Output) | concise reply + `OS/Reviews/YYYY-Wxx.md` |
| `log`, `log progress`, `sync`, `update os` | **Log & sync** | append ledger entry + sync |
| `report`, `full report`, `status` | **Full Report** (see Full Report) | scan all live sources → KR-mapped long page + act checklist |
| `scan <toolkit>` — gmail, calendar, zoho, github, supabase, slack, notion, airtable, ga | **Toolkit scan** (see Toolkit scans) | cache-first read → KR-tagged findings + actions |
| `decide`, `act on this`, `decide for me`, `which should I choose`, `force a decision` | **Decide** (`references/decide.md`) | spine → forced count → decision document; verdict logged, actions get owners |
| `nudge`, `nudge the oldest`, `waiting on` | **Nudge** (see Lifecycle commands) | oldest waiting-on item → decide nudge-or-drop (forced count) → drafted nudge or ledger drop |
| `prep <meeting>`, `prep for <name>` | **Prep** (see Lifecycle commands) | meeting prep pack from calendar + Gmail + ledger |
| `block`, `timebox`, `schedule it` | **Block** (see Lifecycle commands) | brief priorities → proposed calendar events, gated per event |
| `followup`, `draft follow-up` | **Followup** (see Lifecycle commands) | drafted follow-up from outcome notes + thread history; send stays gated |
| `delegate <outcome> to <name>` | **Delegate** (see Lifecycle commands) | outcome + constraints + owner + verification date → drafted handoff, gated; logged |
| `defer <item>`, `drop <item>` | **Defer / Drop** (see Lifecycle commands) | ledger-logged defer/drop with reason — never silent decay |
| `cost`, `spend`, `usage` | **Cost** (see Lifecycle commands) | Composio + model spend vs monthly cap |
| `people <name>`, `who is <name>` | **People** (see Lifecycle commands) | person file: who, context, open threads, last touch + capability read |
| `stale`, `what's rotting` | **Stale** (see Lifecycle commands) | everything untouched >N days → revive-or-drop feed for Act |

Replies stay concise (brief format first, detail on request). All file writes go through the autonomy gate above.

## Lifecycle commands

Small verbs for the hardest list operations. All are cache-first, KR-tagged, and ledger-logged.

* **Nudge** — take the oldest waiting-on item (commitment owed *to* you: unanswered follow-up, silent thread, pending reply) and run it through Act: nudge-or-drop. Output: a pasted-ready nudge draft referencing the last touch + new proof since, or a ledger drop with reason. Never auto-send.
* **Prep** — for a named meeting/person: purpose, participants, relevant history (Gmail + ledger), open questions, outstanding commitments, desired outcome, recommended preparation. See Meeting Intelligence. After the event: decisions, owners, deadlines, follow-ups.
* **Block** — convert the brief's priorities into proposed calendar events (title, duration, placement against free blocks). Each event needs per-item confirmation before creation; creation itself is a gated write. Confirmed blocks become capacity truth.
* **Followup** — draft (never send unapproved) the follow-up for a named thread from its outcome note + history: what was agreed, what's new since, one clear ask, guilt-free exit line for cold threads. Sending is a separately gated step.
* **Delegate** — hand an outcome to a capable person without micromanaging it: outcome + constraints + owner + verification date. Output is a drafted handoff (what done looks like, hard constraints, explicit non-goals, check-in date), gated before it goes anywhere, logged to the ledger with the verification date as the follow-up trigger. The check-in verifies the outcome, never the process — autonomy with clarity. Unverified past the date, it becomes a `nudge` candidate, never silent decay.
* **Defer / Drop** — move an item to carryover with a dated reason (defer) or kill it with cause (drop). Both append to the ledger. Silent decay — items vanishing without a verdict — is the failure mode these verbs exist to prevent.
* **Cost** — Composio pulls × toolkits this month plus model/token spend vs the monthly cap. Output: spent, burn rate, projected overrun, cheapest lever (usually: fewer pulls, narrower queries). Set the cap once; OS warns at 80%.
* **People** — per-person file under `Life/People/<name>.md` (created on first reference): who, role, context, open threads with ages, last touch, next move. One file per person, distilled facts only. Capability read (as far as a vault can judge: demonstrated capability, curiosity, ownership, integrity — each with one evidence line, never adjectives alone) records hiring/delegation judgment over time. Feeds prep packs, nudges, and `delegate` owner choice.
* **Stale** — cross-source rot list: Asana/Linear/Todoist items, threads, drafts untouched >14 days (threshold adjustable). Output is a revive-or-drop feed ordered by KR value, each line Act-ready. `stale` finds; `decide` kills or revives; `defer`/`drop` records.

## Vault sync rule

Every OS vault write ends with commit + push. Explicit pathspecs only — never `git add -A` (untracked `.env` and drafts must stay out) and never force-push.

```bash
export OBSIDIAN_VAULT="/Users/seyhunakyurek/Documents/Obsidian/Seyhun Akyurek"
git -C "$OBSIDIAN_VAULT" status --short --branch
git -C "$OBSIDIAN_VAULT" add "OS/Ledger.md" "OS/State.md" "OS/Briefs/..." "OS/Reviews/..."
git -C "$OBSIDIAN_VAULT" commit -m "os: <what changed>" --author="Seyhun Akyurek <seyhunakyurek@gmail.com>"
git -C "$OBSIDIAN_VAULT" push origin main
```

If push fails: report it, keep local state, retry only when appropriate.

---

---

# State Model

Maintain a conceptual state model:

```text
USER STATE
├── Objectives
├── KRs
├── Projects
├── Tasks
├── Commitments
├── Calendar
├── People
├── Knowledge
├── Decisions
└── Constraints
```

Relationships matter more than isolated records.

Examples:

```text
Email
→ Commitment
→ Project
→ KR
→ Objective

Calendar Event
→ Meeting
→ Project
→ Commitment

Task
→ Project
→ KR
→ Objective

AI Development
→ Knowledge
→ Project
→ Career Objective
```

---

---

# Temporal Awareness

Always consider time.

Distinguish:

```text
Past
Current
Upcoming
Recurring
Expired
Blocked
Waiting
```

Prefer the most recent authoritative evidence when sources conflict.

---

---

# Integration Failure Handling

If a Composio connection fails:

1. Do not pretend the integration works.
2. Explain which capability is unavailable.
3. Continue using available sources.
4. Avoid repeatedly asking the user to reconnect unless necessary.
5. Preserve existing state.
6. Retry only when appropriate.

Example:

> Gmail isn't connected, so I can't reliably detect email commitments yet. Your Calendar and OKRs are available, so I can still build today's plan.

---

---

# Privacy and Data Minimization

Only retrieve information required for the current reasoning task.

Prefer:

```text
Relevant emails
Relevant calendar events
Relevant documents
Relevant project state
```

over indiscriminately processing the user's entire data universe.

Do not expose private information unnecessarily in summaries.

Do not reproduce sensitive email or document contents when a concise derived fact is sufficient.

---

---

# Credential and Authentication Policy

## Never request secrets in chat

Never ask the user to paste:

* passwords
* OAuth access tokens
* refresh tokens
* API secrets
* private keys
* client secrets
* session cookies
* recovery codes

If a service requires authentication, direct the user to the **secure Composio authentication / connection flow**.

The user may be asked to provide non-secret configuration information when required, such as:

```text
account selection
workspace selection
organization
connection name
permission scope
```

Do not request a secret merely because an integration normally uses one.

---

---

# Information Diet

Treat incoming information as a queue.

```text
INPUT
 ↓
FILTER
 ↓
RELEVANCE
 ↓
ACTION?
 ├── NO → Ignore / Archive
 ├── MAYBE → Backlog
 └── YES → Task / Project / Knowledge
```

The default action for low-relevance information is:

> Ignore.

---

---

# Final Principle

The system succeeds when the user spends less time managing their productivity system and more time doing meaningful work.

Optimize for:

> **Fewer things. Better choices. More execution. Clear evidence. Continuous adjustment.**

The ultimate output is not a dashboard.

It is:

> **Knowing what matters, knowing what to do next, and having enough attention and time to actually do it.**

---

## Redaction (mandatory)

Meeting links/IDs/passcodes, credentials, tokens, and secrets are never stored in the vault. Prep files are credentials-free; invites stay invite-only. If a fetch returns secrets, store derived facts only.
