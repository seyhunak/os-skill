# OS — AI Chief of Staff & Personal Operating System

An agent skill that turns a coding assistant into your Chief of Staff: it connects goals, communications, time, and work evidence — then tells you what deserves attention, executes digital tasks, and logs everything as evidence.

> Fewer things. Better choices. More execution. Clear evidence. Continuous adjustment.

## How it works

Every interaction runs one cycle:

```
OBSERVE → UNDERSTAND → CONNECT → PRIORITIZE → PLAN
→ EXECUTE → LOG → REVIEW → ADJUST
```

- **Observe** — reads Obsidian OKRs, Gmail, Calendar, GitHub, Supabase, Zoho Invoice, Slack via [Composio](https://composio.dev).
- **Prioritize** — attention = importance × urgency × deviation × consequence. Maximum 3 daily priorities.
- **Execute** — digital tasks run through Composio tools; physical-world tasks are delegated to you with a log-back loop.
- **Log** — every session appends to `OS/Ledger.md` in the Obsidian vault and syncs via git. Evidence over activity; unknown stays unknown.

## Commands

| Say | What happens |
|---|---|
| `brief`, `morning`, `today` | Morning brief: 3 priorities, calendar, commitments, risks, AI radar |
| `evening`, `wrap up` | Evening review: done / missed / why / carryover / drop |
| `overwhelmed` | Anti-overwhelm: 3 highest-leverage actions, what to drop |
| `week ahead` | Weekly plan + review |
| `scan gmail` | Classify inbox, extract commitments and deadlines |
| `build …`, `implement …`, `fix …` | Routed to [mattpocock/skills](https://github.com/mattpocock/skills) engineering flow (grill → spec → tickets → implement → review) |
| `log`, `sync` | Append ledger entry + push vault repo |
| `report`, `full report`, `status` | Full long-page report: all live sources scanned, mapped to OKRs, open tasks, schedule, act checklist |

## Install

Copy the skill into your agent's skills directory (folder name must stay `os`):

```bash
mkdir -p ~/.claude/skills/os
cp SKILL.md ~/.claude/skills/os/SKILL.md
# and/or
mkdir -p ~/.agents/skills/os
cp SKILL.md ~/.agents/skills/os/SKILL.md
```

Then invoke with `OS`, `brief`, `evening`, or `overwhelmed`.

## Composio setup

1. Fresh API key from the Composio dashboard → `export COMPOSIO_API_KEY=...` in `~/.zshrc`.
2. Verify with the v3 SDK (`composio` ≥ 0.21): `Composio().connected_accounts.list(limit=100)`.
3. Connect toolkits via dashboard OAuth or `connected_accounts.link()`; check status anytime with the same call.
4. The old `composio-core` 0.7.x CLI is deprecated (its v1/v2 backend returns HTTP 410) — don't use it.

Supported toolkits: Gmail, Google Calendar, GitHub, Zoho Invoice, Slack, Supabase, X, Tavily, Firecrawl, Reddit (plus Sheets/Docs/Tasks, HubSpot, Exa).

## Vault layout

OS state lives in the Obsidian vault under `OS/` (the `OKR/` folder remains the untouched strategic source):

```
OS/
├── State.md    # baseline, connections, autonomy, preferences
├── Ledger.md   # append-only session log
├── Briefs/     # YYYY-MM-DD-morning.md / -evening.md
└── Reviews/    # weekly / monthly
```

Every vault write ends with an explicit-pathspec commit + push — never `git add -A`.

## Autonomy

Default is **READ ONLY**: OS analyzes and recommends; you decide. An explicit "do X" authorizes that job's low-risk steps; irreversible or external-consequence actions (send, publish, pay, delete) always confirm first. Physical-world tasks run a delegate-and-log-back loop. Secrets never touch chat.

## Syncing this repo

Source of truth for day-to-day edits is the installed skill. To publish:

```bash
cp ~/.agents/skills/os/SKILL.md ./SKILL.md
git add SKILL.md README.md
git commit -m "os: <what changed>"
git push origin main
```

## Full instructions

[`SKILL.md`](./SKILL.md) — the complete operating manual (attention model, capacity planning, meeting/commitment intelligence, evidence rules, onboarding, privacy).
