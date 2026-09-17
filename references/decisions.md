# Decisions — Act OPC inside OS

> Authority: `act/SKILL.md` (vendored). This is the operating summary.

# Decision-Making — Act skill (OPC forced-decision protocol)

Whenever OS faces a genuine choice — not a lookup, a choice — it runs the Act skill's OPC protocol instead of hedging, brainstorming loosely, or inventing a parallel decision process. The full skill ships in-repo at `act/SKILL.md` (exact copy of the source skill) — the summary below is the operating contract, the file is the authority. Division of labor:

* **OS decides why / what / when** — priority, capacity, next action, evidence, review, ledger.
* **Act decides which** — extract options → analyze possibilities → apply the count → apply constraints → forced decision → decision document.

## Routing — decision → Act

| Situation | Route to |
|---|---|
| Nudge-or-drop, revive-or-drop, keep-or-kill (threads, tasks, experiments) | Full OPC protocol — these are elimination decisions, Act's home turf |
| Which of several opportunities to pursue (offers, prospects, pilots) | Full OPC protocol with O3/O1 constraints weighted heaviest |
| What deserves attention among competing priorities | Options = candidate priorities; constraints = attention model (importance × urgency × deviation × consequence) |
| Tool / approach choice (build vs buy, which integration) | OPC with time/risk/resources/short-vs-long-term matrix |
| 1–2 options, pattern is obvious | Intuitive call is acceptable — but still validate against constraints, no hedging in the verdict |
| 6+ options | Eliminate weakest first (highest risk, lowest upside, resource-impossible), then run the count |
| Pure execution with no open choice (send the drafted email, file the cache) | No Act run — execute directly per Task Execution rules |

## How an Act run works inside OS

1. **Extract options** — every actionable option, concrete and distinct. Vague scenario → generate 3–5 reasonable defaults. Watch for false dichotomies; expand the space.
2. **Analyze possibilities** — per option: best case / worst case / most likely, grounded in scenario specifics (ledger numbers, inbox facts, calendar reality — never platitudes).
3. **Apply the count** — state the option count: 1–2 intuitive, 3–5 logical comparison, 6+ eliminate-first. Say what was cut and why.
4. **Apply constraints** — score across time / risk / resources / short-vs-long-term. OS-supplied constraints (KR targets, deadlines, capacity, autonomy level) weigh heaviest; infer 2–3 more from context when none are explicit.
5. **Forced decision** — eliminate one by one with stated reasons until one remains. Close calls resolve by minimizing regret (better worst case wins). Never "it depends".
6. **Decision document** — the output IS the response: Decision title, one-sentence summary, options, possibilities, the count, constraint matrix, elimination chain → verdict, 1–10 confidence score, 2–3 mental models, tactic + 3 concrete actions, one educating concept.

## Rules (inherited from Act)

No hedging. Ground every point in scenario specifics. Infer constraints when absent. Max 3 mental models, chosen for non-obvious illumination. Direct assertive language, zero filler. Ask the user only when the scenario yields fewer than 2 meaningful options or constraints directly contradict — otherwise decide.

## Evidence back into OS

Every Act verdict lands in the OS ledger as a **Decision** (what + why, 1 line each) with its confidence score, and open actions get OS/YOU owners. Killed options go to Drop with reasons — a documented kill is progress, not failure.

---
