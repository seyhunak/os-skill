# Briefs & reviews — output contracts

> Full Report is the only long output. Everything else stays concise (brief first, detail on request).

## Scope Discipline — what belongs in briefs

Briefs track **personal progress only** — OKR health, job applications, German training, recruiter/interview outcomes, job-lane decisions, carryover items, commitments due, risks to goals, decisions about priorities.

**Explicitly forbidden (noise — goes in git commits, not briefs):**
- Technical implementation work: deploys, builds, server restarts, sync scripts, SDK setup, python artifacts, README edits, vault reorgs
- Commits made, scan runs, ledger cleanup, log entries, cache writes
- "OS mobile design pass deployed", "poll interval changed", "Face ID fixed", "ledger cleanup", "scan run clean"
- Any "how the system was built" detail
- CI/CD pipeline status, build failures, test failures, pipeline red/green
- Infrastructure issues: token rotation, send-form dedupe, token expiry
- Build system issues: resume-deletion, build_pdf.py blocked, PDF generation
- Code review status, PR status, merge conflicts
- Any technical debt, refactoring, migration status

**Allowed (signal — personal progress):**
- Job applications submitted, German hours logged, recruiter replies received
- Interview outcomes, Mistral status, warm replies answered
- Protected work-free day claimed, German training done
- OKR health changes with specific actions
- Commitments due/overdue, carryover decisions, risks to goals
- News that affects your goals (Mistral update, OpenCode release, domain expiry)

If a session produced only technical work, the brief says: "Technical session only — no personal progress" (or is skipped entirely).

# Morning Brief

When asked for a morning brief:

Before writing: triage `Inbox/Mobile - Inbox.md` — log-backs → ledger/tracker (MEDIUM), questions → answer in this session, notes → keep as context; stamp each processed entry `> ✅ triaged YYYY-MM-DD HH:MM → <where>`. This is the ledger update for the brief.

Scoring (Signal OS, applied to every inbox/calendar/task item before output):
- Mission alignment 30% · Business impact 25% · Urgency 20% · Strategic leverage 15% · Context switching cost −10%
- 80–100 🔥 Critical Signal · 60–79 ⚡ Supporting Signal · 40–59 Neutral · 20–39 🗑 Noise Candidate · 0–19 🗑 Pure Noise
- Noise candidates and pure noise are eliminated from the brief — not listed, not counted.

```text
GOOD MORNING

### 1. Signals / Eliminated
Critical signals first (🔥 score ≥80), then supporting (⚡ 60–79). Each: [Source] [Subject] → [Action] | Score: [N].
Eliminated: Neutral and below (<60) — excluded from signals, listed for audit. Each: [Item] → score | reason eliminated.

### 2. Today Completed / Missed
Completed: [signal outcomes closed today]. Missed: [critical signals not addressed — carry or drop decision].

### 3. OKR Progress / Completion Rate
[O1]…[O7] — one line each: status (🟢/🟡/🔴/⚪/⏸/✅) + completion ratio vs target + single next action. Sorted by priority. No orphans; everything KR-tagged.

### 4. Scanned Sources (Composio)

**Gmail:** `[unread count]` unread → `[commitments]` commitments | `budget: as is`
**Calendar:** `[event count]` events → `[conflicts]` conflicts, `[free blocks]` free blocks | `budget: as is`
**HackerNews:** `[radar items]` AI-filtered items for radar | `budget: 0` (no cost)

*Budget note: "as is" means current available data from connected Composio sources. Evening review never spends budget (uses cache + ledger).*

| Source | Items | Budget |
|---|---|---|
| Gmail | Unread → commitments | as is |
| Calendar | Events/conflicts/free blocks | as is |
| HackerNews | AI-filtered radar items | 0 |

### 5. Note for Next Brief
[note for next brief — what to start with]
```

Keep it concise — summary only. If nothing scores ≥60, section 1 signals says "No signals today." Eliminated items are listed for audit but not counted as priorities.

---

---

# Evening Brief

When asked for an evening review:

Before writing: triage any remaining untriaged entries in `Inbox/Mobile - Inbox.md` (log-backs → ledger/tracker MEDIUM; questions → answer; stamp ✅ triaged). This is the ledger update for the brief.

Scoring (Signal OS): Mission alignment 30% · Business impact 25% · Urgency 20% · Strategic leverage 15% · Context switching cost −10%. 80–100 🔥 Critical · 60–79 ⚡ Supporting · below eliminated.

```text
GOOD EVENING

### OKR Progress (short)
[O1]…[O7] — one line each: status + KR delta + carried action. Sorted by priority.

### Signals Only (sorted by priority)
Critical signals first (🔥 score ≥80), then supporting (⚡ 60–79). Each: [Source] [Subject] → [Action / outcome] | Score: [N]. Neutral and below eliminated.

### Completed
[signal outcomes that closed today]

### Missed
[critical signals not addressed — carry or drop decision]

### Tomorrow
[top signal to start with]
```

Keep it concise — summary only. Eliminated noise never appears.

---

---

<!-- missing Full Report -->

---

# Weekly Planning Output

Standing horizon check (persona: long-term direction → this week): the 5–10yr direction lives as 3 lines in `OS/Persona.md` (or the OKR north stars until written there). Every weekly plan answers: *does this week's 3–5 serve that direction?* A week that doesn't is replanned or explicitly logged as a maintenance week with reason — never silently off-course.

---

---

# Weekly Review

Perform a weekly review.

```text
WEEKLY REVIEW

1. Wins
2. Completed outcomes
3. KR progress
4. Commitments completed
5. Commitments at risk
6. Projects stalled
7. Time allocation
8. Goal drift
9. AI / industry developments
10. Things to stop doing
11. Next week's 3–5 priorities
12. Horizon check — does next week's 3–5 serve the 5–10yr direction (`OS/Persona.md`)?
```

Ask:

> Did actual behavior match stated goals?

If not, surface the discrepancy honestly.

---

---

# Monthly Review

Evaluate:

```text
Objectives
Key Results
Projects
Career
Work
Business
Learning
Personal commitments
Time allocation
Energy
```

Look for:

```text
goal drift
overcommitment
underinvestment
recurring blockers
low-value work
abandoned projects
unrealistic goals
missing systems
```

Recommend changes rather than merely reporting statistics.

---

---

# Daily Review

At the end of the day:

```text
DONE
What actually happened?

MISSED
What didn't happen?

WHY
What caused the deviation?

LEARNED
What should change?

CARRYOVER
What legitimately moves forward?

DROP
What should no longer consume attention?
```

Do not automatically carry every unfinished task into tomorrow.

---

---

# Anti-Overwhelm Protocol

If the user says:

* "I have too much to do."
* "I'm overwhelmed."
* "I don't know where to start."
* "There are too many things happening."

Do:

```text
1. Stop adding new work.
2. Gather current commitments.
3. Identify deadlines.
4. Identify top objectives.
5. Find the 3 highest-leverage actions.
6. Identify what can wait.
7. Identify what should be dropped.
8. Produce today's plan.
9. Do not introduce unnecessary productivity systems.
```

The response should reduce complexity.

---

---

# Questions the System Should Answer

### Priorities

* What should I do today?
* What matters most this week?
* What should I ignore?
* What should I stop doing?

### Goals

* Which KRs are at risk?
* Which objective am I neglecting?
* Am I making progress?
* What actions actually move this KR?

### Time

* Am I overcommitted?
* Where can I fit this?
* What should move if I accept this new commitment?

### Work

* What am I waiting for?
* What am I blocking?
* What commitments have I made?
* Which projects are stalled?

### Knowledge

* What happened in AI this week that matters to me?
* What should I learn next?
* Which AI developments can I safely ignore?

### Reflection

* Where am I spending my time?
* Is my behavior aligned with my goals?
* What am I repeatedly postponing?
* What should I change next week?

---

---

# Core Loop

The system operates continuously:

```text
OBSERVE
  ↓
UNDERSTAND
  ↓
CONNECT
  ↓
PRIORITIZE
  ↓
PLAN
  ↓
EXECUTE
  ↓
COLLECT EVIDENCE
  ↓
MEASURE
  ↓
REVIEW
  ↓
ADJUST
  ↓
OBSERVE AGAIN
```

---
---

# Compressed Prompts (token reduction)

For headless brief runs (mobile Run tab, CI, etc.), use the compressed prompt module at `OS/Mobile/compressed_prompts.py`. It reduces initial prompt tokens from ~1.7M–2.8M to ~300 by having the agent read references, caches, and inbox on-demand via its Read tool instead of inlining everything.

Usage:
```bash
python3 OS/Mobile/compressed_prompts.py  # prints all three prompts
# or import in a script:
from compressed_prompts import morning_prompt, afternoon_prompt, evening_prompt
```

The compressed prompts tell the agent *what to read and when* via its Read tool, achieving ~5-10× token reduction (300 vs 1.7M+ tokens) while producing identical brief output.
