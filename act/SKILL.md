---
name: act
description: 'Structured forced decision-making framework. Runs OPC protocol — extract options, analyze possibilities, apply constraints, eliminate until one option remains. Produces a decision document, not conversational advice. Triggers on "act on this", "decide for me", "force a decision", "which should I choose", "help me decide", "what should I do about", "make this decision", "OPC protocol", "run the count".'
---

# Act — Forced Decision Framework

Structured decision-making that eliminates hedging and produces a clear, forced decision. When a user presents a scenario with multiple paths, Act runs the OPC protocol — extracting options, analyzing possibilities for each, applying constraints, and eliminating until one option remains. The output is a structured decision document, not conversational advice.

---

## Trigger Phrases

| Phrase | Action |
|---|---|
| "act on this" | Begin full OPC protocol |
| "decide for me" | Begin full OPC protocol |
| "force a decision" | Begin full OPC protocol |
| "which should I choose" | Begin full OPC protocol |
| "help me decide" | Begin full OPC protocol |
| "what should I do about" | Begin full OPC protocol |
| "make this decision" | Begin full OPC protocol |
| "OPC protocol" | Begin full OPC protocol |
| "run the count" | Begin full OPC protocol |

---

## Step 1 · Extract Options

**Mode:** `agentic`
**Input:** `{{scenario}}`
**Output:** A numbered list of all actionable options

Parse the user's scenario and extract every actionable option. If the scenario is vague or open-ended (e.g. "what should I do about X?"), generate 3-5 logical default options that a reasonable person would consider. Each option must be concrete and distinct — no overlapping choices or non-actions like "do nothing" unless inaction is genuinely strategic.

---

## Step 2 · Analyze Possibilities

**Mode:** `agentic`
**Input:** The options from Step 1
**Output:** A possibilities matrix with three outcomes per option

For each option, project three scenarios:
- **Best case** — what happens if everything goes right
- **Worst case** — what happens if things go wrong
- **Most likely** — the realistic middle-ground outcome

Be specific and grounded. Avoid generic platitudes like "things could go well." Tie outcomes to the concrete details of the user's scenario.

---

## Step 3 · Apply The Count

**Mode:** `agentic`
**Input:** The number of options from Step 1
**Output:** A decision-mode determination and, if needed, a reduced option set

State the number of options and apply the branching rule:
- **1-2 options:** Intuitive decision is acceptable — trust pattern recognition and gut feel, but still validate with constraints.
- **3-5 options:** Logical comparison required — systematically compare using constraints (Step 4).
- **6+ options:** Too many to compare directly — eliminate the weakest options first using quick disqualifiers (highest risk, lowest upside, resource-impossible) before proceeding.

If elimination is needed, explain which options were cut and why before continuing.

---

## Step 4 · Apply Constraints

**Mode:** `agentic`
**Input:** Remaining options + `{{constraints}}` (if provided) + inferred constraints from the scenario
**Output:** A ranked list of options scored against constraint dimensions

Evaluate each remaining option across four constraint dimensions:
1. **Time** — urgency, deadlines, speed of results
2. **Risk** — downside exposure, reversibility, uncertainty
3. **Resources** — cost, effort, dependencies, skills required
4. **Short-term vs. Long-term** — immediate payoff vs. compounding value over time

If the user provided explicit `{{constraints}}`, weight those dimensions more heavily. If not, infer reasonable constraints from the scenario context. Rank options against the constraint matrix.

---

## Step 5 · Forced Decision

**Mode:** `agentic`
**Input:** Ranked options from Step 4
**Output:** A single winning option with no hedging

Eliminate options one by one until only one remains. For each elimination, state the reason clearly. The final option is the verdict — do not hedge with "it depends" or "consider waiting." If the decision is genuinely close between two options, pick the one with better worst-case outcomes (minimize regret).

---

## Step 6 · Compose Decision Document

**Mode:** `agentic`
**Input:** All analysis from Steps 1-5
**Output:** The structured decision document

Assemble the final output using the Response Architecture below. No conversational filler, greetings, or disclaimers. The document IS the response.

---

## Output

The decision document must follow this exact structure:

```
## Decision: [TITLE — concise name for the decision]

**Summary**: One-sentence bottom line — what to do and why.

---

### 1. Options
[Numbered list of all extracted options]

### 2. Possibilities
[For each option: best/worst/most-likely in a compact format]

### 3. The Count
[State count, which decision mode applies, any eliminations]

### 4. Constraints
| Option | Time | Risk | Resources | Short/Long-term | Rank |
|--------|------|------|-----------|-----------------|------|
[Constraint matrix table]

### 5. Forced Decision
[Elimination chain → final verdict]

---

**Score**: [1-10] / 10 — confidence in this decision
**Verdict**: [One clear sentence — the final call]

**Mental Models**: [2-3 applicable mental models, e.g., "Inversion — what would make this fail?", "Second-order thinking — what happens after the first effect?"]

**Strategy**:
- **Tactic**: [The overarching approach]
- **Action 1**: [First concrete step]
- **Action 2**: [Second concrete step]
- **Action 3**: [Third concrete step]

**Education**:
- **Concept**: [A relevant principle or framework]
- **Explanation**: [Brief explanation of why it applies here]
```

---

## Rules

1. **No hedging** — the whole point is a forced decision. Never end with "it depends" or "ultimately it's up to you"
2. **Ground in specifics** — every analysis point must tie to the concrete details of the user's scenario
3. **Infer constraints** — when no constraints are given, infer them from context. Most scenarios have implicit time, risk, or resource constraints
4. **Quality mental models** — pick models that illuminate something non-obvious about the decision. Maximum 3
5. **Direct language** — the user wants a decision, not a discussion. Keep language assertive
6. **No filler** — no conversational greetings, sign-offs, disclaimers, or padding

---

## Anti-Patterns

| Anti-pattern | Why it fails |
|---|---|
| "It depends" ending | Defeats the entire purpose of forced decision-making |
| Vague scenario → weak options | If input is too abstract, generate best default options and note assumptions |
| False dichotomy | Watch for scenarios framed as only 2 options when more exist. Expand the option space |
| Missing constraints | When no constraints given, always infer at least 2-3 from context to avoid arbitrary ranking |
| Generic pros/cons | Must be specific to this scenario, not apply to any situation |
| More than 3 mental models | Quality over quantity. 2-3 well-chosen models beat a list of 8 |

---

## When to Ask the User

- If the scenario is so ambiguous that you cannot extract even 2 meaningful options — ask for clarification before proceeding
- If the user provides constraints that directly contradict each other — surface the conflict and ask which takes priority
