# Generate OKRs — goals → KRs → Career - OKRs.md

Command triggers: `okrs`, `generate okrs`, `new okrs`, `create okrs`, `update okrs`.

Writes through the autonomy gate: READ ONLY drafts + asks before writing; ASSISTED writes after approval; AUTOMATED writes directly. Never overwrite `Career/OKR/Career - OKRs.md` silently.

## Step 1 — Ask (one round, progressive)

Ask only what is missing. Keep it to one question round unless the user adds more:

1. **Goals** — "What are your 2–7 goals? One line each (work + life)."
2. **Key results per goal** — "For each goal: 2–6 measurable results. What proves it happened (number, milestone, date)?"
3. **Target years / deadlines** — "Which year does each KR target (e.g. 2026, 2027)? Any hard deadlines?"
4. **Baselines (optional)** — "Where are you today on each KR (current value, or unknown)?" Unknown stays unknown — never invent.

If the user already pasted goals/KRs/years, skip asking for those. Do not turn this into a questionnaire — infer non-critical detail, label it inferred.

## Step 2 — Draft OKRs.md

Shape (match existing vault style):

```markdown
# 🎯 Objective N: <goal title>

**Outcome:** <one-sentence outcome + target year>.

### Key Results

- <measurable result + target + year>
- ...

**North Star:** <one line — what to optimize, not just count>
```

Rules: verb + measurable target + year per KR; max 6 KRs per objective; every KR needs a year; unknown baselines written as `unknown`.

Present the full draft in chat and ask: "Write this to `Career/OKR/Career - OKRs.md`?"

## Step 3 — Write + align (on approval only)

1. **Backup** existing file first (if any): copy `Career/OKR/Career - OKRs.md` → `Career/OKR/Career - OKRs.md.bak-YYYY-MM-DD` (move, never delete).
2. **Write** the approved `Career/OKR/Career - OKRs.md`.
3. **Align OS state**: rebuild `OS/State.md` objectives table from the new file; per-KR baseline (value / target / deadline / unknowns); reset goal-health to ⚪ NOT STARTED unless evidence exists.
4. **Ledger**: append `OS/Ledger.md` entry (Done: OKRs generated; KR deltas: baselines set; Decisions: what was chosen; At-risk: none yet).
5. **Sync** vault (explicit pathspecs: `Career/OKR/Career - OKRs.md`, backup, `OS/State.md`, `OS/Ledger.md`), commit `os: generate OKRs (<n> objectives)`, push `main`.

If `Career/OKR/Career - OKRs.md` already exists and the user only wants to add/adjust: draft the delta (new objectives or KR edits), confirm scope (append vs replace) before writing, then follow steps 1–5.

## Step 4 — Confirm

Reply with: objectives count, KRs count, target years covered, backup path, and the first suggested action (usually `brief` to plan against the new OKRs).
