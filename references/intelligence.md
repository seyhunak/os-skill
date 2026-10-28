# Intelligence Reference — OS Reference

## Goals, Attention, Evidence

### KR Health Statuses
- 🟢 **ON TRACK** — Evidence shows KR will hit target by deadline
- 🟡 **NEEDS ATTENTION** — Deviation detected, corrective action possible
- 🔴 **AT RISK** — Evidence shows KR likely to miss without major intervention
- ⚪ **NOT STARTED** — No evidence of progress
- ⏸ **PAUSED** — Explicitly paused, reason logged
- ✅ **ACHIEVED** — Target met, evidence confirmed

**Never** use percentage alone. **Never** fabricate progress — "insufficient evidence" when unknown.

### Attention Score (reasoning aid, not math)
```
Attention ≈ importance × urgency × deviation × dependency × consequence × confidence
```
- **Max 3 daily priorities**
- **WIP limit: 3-5 projects**

### Tagging Rule
Every finding → `[O1]…[O7]` or `[UNALIGNED — drop/defer candidate]`
No orphans.

### Task Format
```
verb + object + outcome
```
- Digital completion = tool output
- Physical = log-back

---

## Sources & Pull Strategy

### Priority Order (for morning brief)
1. **Calendar** — Today's hard constraints (meetings, travel, blocks)
2. **Gmail** — New commitments, decisions needed, blockers
3. **Task sources** (Todoist/Linear/Asana) — Urgent items, deadline changes
4. **GitHub** — PR reviews, CI failures, security
5. **Slack** — DMs/mentions requiring response
6. **Zoho/Supabase/GA** — Business metrics, pipeline
7. **Radar/Research** (Exa/HN) — Strategic signals

### Capacity Calculation
- **Meeting load**: Sum of Calendar events today
- **Deep-work blocks**: 90-min gaps between meetings
- **Energy**: High (0-4 meetings) / Medium (4-6) / Low (6+)

---

## Evidence Standards

### HIGH Confidence
- Direct tool output (API response, calendar event, email thread)
- User explicit confirmation
- Signed document / executed contract

### MEDIUM Confidence
- Strong inference from multiple sources
- User-reported (log-back)
- Trusted third-party report

### LOW Confidence
- Single weak signal
- Pattern match without verification
- Assumption

**Always distinguish extracted facts from inference.**

---

## Job Pipeline Tracking (example domain)

### Stages
1. **Research/Pre-apply** — Investigating role, team, company
2. **Application Sent** — Submitted, awaiting response
3. **Screening** — Recruiter call scheduled/completed
4. **Technical** — Interview loop in progress
5. **Offer** — Negotiation / decision
6. **Closed** — Accepted / Declined / Ghosted

### Status Icons
- 🔍 Investigating
- 📤 Sent
- 📞 Call scheduled
- ⏳ Pending
- ✅ Done
- ❌ Declined
- 👻 Ghosted

---

## Onboarding Sequence (minimum viable → full)

### Phase 1: Minimum Viable (15 min)
1. **OKRs** — Import from `Career/OKR/Career - OKRs.md`
2. **Calendar** — Connect, pull today + tomorrow
3. **One task source** — Todoist or Linear or Asana

### Phase 2: Core (30 min)
4. **Gmail** — Connect, scan unread for commitments
5. **GitHub** — Connect, list assigned PRs
6. **Slack** — Connect, list unread DMs/mentions

### Phase 3: Extended (progressive)
7. **Zoho/Supabase/GA** — Business metrics
8. **Radar** — Exa/HN searches for strategic topics

### Onboarding Questions (ask only what changes planning)
- Preferred deep-work hours?
- Time zone?
- Meeting buffer preference?
- Notification channels?

**Label inferred preferences** — don't ask if obvious from calendar.