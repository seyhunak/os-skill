# Onboarding Reference — OS Reference

## Minimum Viable Onboarding (15 minutes)

### Step 1: OKRs (5 min)
```bash
# Create or verify
cat Career/OKR/Career\ -\ OKRs.md
```
- If exists: Read, confirm current
- If missing: Generate from goals using `references/okrs.md` template

### Step 2: Calendar (5 min)
```bash
# Composio connection
# User: "Composio connection setup" → choose Calendar
# Verify: c.connected_accounts.list() shows Calendar account
# Test: Pull today + tomorrow events
```

### Step 3: One Task Source (5 min)
Choose one: **Todoist** | **Linear** | **Asana**
- Connect via Composio
- Pull open tasks assigned to you
- Verify: At least 3 tasks visible

---

## Progressive Onboarding (add as needed)

### Phase 2: Core Communications
| Toolkit | Purpose | Pull |
|---------|---------|------|
| Gmail | Commitments, decisions, blockers | Unread since last brief |
| GitHub | PR reviews, CI, security | Assigned PRs, failed checks |
| Slack | DMs, mentions | Unread DMs + @mentions |

### Phase 3: Business & Data
| Toolkit | Purpose | Pull |
|---------|---------|------|
| Zoho Invoice | Client billing, pipeline | Open invoices, overdue |
| Supabase | App metrics, errors | Daily active users, error rate |
| Google Analytics | Traffic, conversions | Yesterday's sessions, goal completions |

### Phase 4: Radar & Research
| Toolkit | Purpose | Pull |
|---------|---------|------|
| Exa | Strategic search | Weekly: "AI hiring trends 2026" |
| Hacker News | Tech pulse | Daily: front page + show HN |

---

## Onboarding Questions (ask only what changes planning)

| Question | Inferred From | Default |
|----------|---------------|---------|
| Deep-work hours? | Calendar gaps | 09:00-12:00, 14:00-17:00 |
| Time zone? | Calendar tz | Calendar default |
| Meeting buffer? | Meeting density | 15 min |
| Notification channel? | Slack/email presence | Slack DM |

**Label inferred preferences** — don't ask if obvious from calendar.

---

## Verification Checklist (after each phase)

- [ ] OKRs loaded → `Career/OKR/Career - OKRs.md` readable
- [ ] Calendar connected → Today's events in Cache
- [ ] Task source connected → 3+ tasks visible
- [ ] Gmail connected → Unread count > 0 or confirmed zero
- [ ] GitHub connected → Assigned PRs listed
- [ ] Slack connected → DMs/mentions listed
- [ ] `OS/State.md` updated with connection status
- [ ] `OS/Commands.md` updated with exact slugs + account IDs
- [ ] First morning brief runs without fabricated data

---

## First Live Brief (after minimum viable)

Run: `OS morning brief`

Expected output:
1. Today's calendar (meetings + deep-work blocks)
2. OKR health (all ⚪ NOT STARTED until baseline)
3. Top 3 priorities (from onboarding questions)
4. Decisions needed (usually: "Complete onboarding")

Log in Ledger: "Onboarding complete — minimum viable → first live brief"