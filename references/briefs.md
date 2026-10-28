# Brief Formats — OS Reference

## Morning Brief Format

### Header
- **Date**: YYYY-MM-DD
- **Generated**: HH:MM (auto)
- **Mode**: Live (Composio pulls) | Cached (vault only) | Manual

### 1. Overnight Context (from Cache + live pulls)
- **Calendar**: Today's meetings (time, title, attendees, prep needed)
- **Gmail**: New commitments, decisions needed, blockers (since last brief)
- **Slack**: DMs/mentions requiring response
- **GitHub**: PR reviews assigned, CI failures, security alerts
- **Task sources** (Todoist/Linear/Asana): New urgent items, deadline changes

### 2. OKR Health Check (from Career/OKR/Career - OKRs.md + evidence)
| Objective | KR | Status | Evidence | Deviation |
|-----------|-----|--------|----------|-----------|
| O1 | KR1 | 🟢/🟡/🔴/⚪/⏸/✅ | Specific metric | ±X% |
| ... | ... | ... | ... | ... |

Status definitions: 🟢 ON TRACK · 🟡 NEEDS ATTENTION · 🔴 AT RISK · ⚪ NOT STARTED · ⏸ PAUSED · ✅ ACHIEVED

### 3. Today's Top 3 Priorities (max 3)
Derived from: explicit instruction > OKR deviation > commitment/deadline > calendar > project state > history

1. **Priority 1** — [O#] — verb + object + outcome — by HH:MM
2. **Priority 2** — [O#] — verb + object + outcome — by HH:MM
3. **Priority 3** — [O#] — verb + object + outcome — by HH:MM

### 4. Capacity & Constraints
- **Meeting load**: X hrs (Y deep-work blocks available)
- **Energy**: High/Medium/Low (from sleep/calendar pattern)
- **Hard constraints**: Travel, appointments, time zones

### 5. Decisions Needed (from decide.md framework)
| Decision | Options | Criteria | Recommendation |
|----------|---------|----------|----------------|
| ... | ... | ... | ... |

### 6. Quick Wins / Delegation Candidates
- [ ] Task — delegate to [who] / automate via [tool]
- [ ] Task — 5-min completion

---

## Evening Brief Format

### Header
- **Date**: YYYY-MM-DD
- **Generated**: HH:MM
- **Mode**: Manual | Auto-reflect

### 1. Day Summary
- Narrative (2-3 sentences)

### 2. Completed Today
- [x] Task — outcome — [O#] — evidence link

### 3. Evidence Collected
- Specific metrics, links, responses received

### 4. OKR Health Check (same table as morning, updated)

### 4. Job Pipeline Updates (if applicable)
| Company | Stage | Status | Next Action |

### 5. Carryover → Tomorrow
| Item | Source | Priority | Action |

### 6. Decisions Made
| Decision | Framework | Confidence |

### 7. Tomorrow's Top 3 Priorities (pre-populated for morning)

### 8. Ledger Entry (append to OS/Ledger.md)

---

## Weekly Review Format (Sunday)

### 1. Week Summary (OKR deltas, decisions, evidence)
### 2. Objective-by-Objective Deep Dive
### 3. Pattern Recognition (what worked, what didn't)
### 4. Next Week's Focus (3 objectives max)
### 5. Ledger Entry

---

## Monthly Review Format (1st of month)

### 1. Month Summary (KR trajectories, major decisions)
### 2. Strategic Adjustments (OKR changes, priority shifts)
### 3. System Health (vault, connections, rituals)
### 4. Next Month's Focus
### 5. Ledger Entry

---

## Overwhelm Protocol

**Trigger**: >5 active priorities, >3 urgent deadlines, or "I don't know where to start"

### Steps
1. **Dump**: Write everything in Inbox/Mobile - Inbox.md
2. **Tag**: [O#] or [UNALIGNED] for each item
3. **Filter**: Keep only [O1-O3] items due this week
4. **Sequence**: Order by (deadline × consequence × dependency)
5. **Commit**: Top 3 only. Rest → defer/delegate/drop
6. **Communicate**: Stakeholder updates on deferred items

---

## Report/Status Format (on demand)

### For [stakeholder/context]
- **Ask**: What decision does this enable?
- **Scope**: [timeframe] + [objectives] + [metrics]
- **Format**: Bullet + evidence + confidence
- **No**: Dashboards, raw data, adjectives without numbers