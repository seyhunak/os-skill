# OKR Reference — OS Reference

## Generate OKRs: Goals → KRs → Target Years

### Structure
```
Objective (O1-O7, max 7)
  ├─ KR1: [metric] from [baseline] to [target] by [YYYY-MM-DD]
  ├─ KR2: [metric] from [baseline] to [target] by [YYYY-MM-DD]
  └─ KR3: [metric] from [baseline] to [target] by [YYYY-MM-DD]
```

### Rules
- **Max 7 objectives** (O1-O7)
- **3 KRs per objective** (ideal), max 5
- **Metric-first**: Every KR has a number, unit, baseline, target, deadline
- **No vague KRs**: "Improve X" → "Increase X from 10 to 25 by 2026-12-31"
- **Source of truth**: `Career/OKR/Career - OKRs.md` (read-only, never restructure)
- **Numbering drift**: If legacy uses O1-O5 vs 7 objectives, treat file as canonical, note drift in Ledger, do not silently relabel

### Example (template)
```
# Career - OKRs.md

## O1: Land Senior/Staff Engineering Role
- KR1: Applications submitted from 0 to 50 by 2026-12-31
- KR2: Interview conversion rate from 0% to 25% by 2026-12-31
- KR3: Offer received from 0 to 2 by 2026-12-31

## O2: German B2 Certification
- KR1: Goethe B2 exam registered from 0 to 1 by 2026-10-31
- KR2: Practice test score from 40% to 75% by 2026-11-30
- KR3: B2 certificate achieved from 0 to 1 by 2026-12-31

## O3: Build AI Product Portfolio
- KR1: Public demos shipped from 0 to 3 by 2026-12-31
- KR2: GitHub stars on portfolio repos from 0 to 500 by 2026-12-31
- KR3: Technical blog posts published from 0 to 12 by 2026-12-31

## O4: Financial Runway Extension
- KR1: Monthly burn rate from $X to $Y by 2026-09-30
- KR2: Passive income from $0 to $Z by 2026-12-31
- KR3: Emergency fund from 3 to 12 months by 2026-12-31

## O5: Health & Energy Optimization
- KR1: Avg sleep from 6.5h to 7.5h by 2026-12-31
- KR2: Weekly exercise sessions from 1 to 4 by 2026-12-31
- KR3: Energy rating (1-10) avg from 5 to 8 by 2026-12-31

## O6: Network & Reputation
- KR1: Meaningful convos/week from 2 to 8 by 2026-12-31
- KR2: Speaking/mentoring sessions from 0 to 6 by 2026-12-31
- KR3: Referrals generated from 0 to 10 by 2026-12-31

## O7: Home & Life Infrastructure
- KR1: UAE residency path defined from 0 to 1 by 2026-10-31
- KR2: Home office setup from 60% to 100% by 2026-11-30
- KR3: Automation coverage (tasks) from 20% to 80% by 2026-12-31
```

### Baseline Protocol (onboarding)
For each KR, capture:
- **Current value** (measure now or "unknown")
- **Target value** (from OKR)
- **Deadline** (from OKR)
- **Unknowns** (what needs investigation)
- **Data source** (where to pull evidence)

### Health Assessment (weekly/monthly)
- Compare current → target trajectory
- Status: 🟢/🟡/🔴/⚪/⏸/✅
- Evidence: specific metric, date, source
- "Insufficient evidence" when unknown — never guess