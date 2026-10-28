# Vault Reference — OS Reference

## Directory Structure (7 top-level areas, never add an 8th)

```
├── Inbox/              # Unsorted intake (Inbox - Index.md)
├── Career/             # Jobs/ · Interviews/ · Resume/ · OKR/
│   └── OKR/            # Career - OKRs.md (strategy, read-only) · OKR - Ledger.md
├── Business/           # Projects/ · Products/ · Seyhun Akyurek/ · 48h/ · Outreach/ · Services/
├── Knowledge/          # AI/ · Research/ · Wiki/ · Prompts/ · Skills/ · Learning/
├── Content/            # Blog/ · Deutsch/ · Collect/ (clippings: Mobile - Inbox.md, Auto/)
├── Life/               # People/ · Tasks/ · Finance/ · Playbooks/ · Daily Signal Reports/ · UAE/
├── _Archive/           # Retired notes — never delete, move here
└── OS/                 # State.md · Ledger.md · Commands.md · Persona.md · Briefs/ (today)
                        # · Reviews/ (today) · Cache/ (today: YYYY-MM-DD-<toolkit>.md)
                        # · Archives/{Briefs,Cache,Reviews}/ · Mobile/
                        # · Person files live in Life/People/
```

## Retention Rules

| Folder | Retention | Action |
|--------|-----------|--------|
| `OS/Briefs/` | Current day only | Move to `OS/Archives/Briefs/` |
| `OS/Cache/` | Current day only | Move to `OS/Archives/Cache/` |
| `OS/Reviews/` | Current day only | Move to `OS/Archives/Reviews/` |
| `OS/State.md` | Permanent | Never archive |
| `OS/Ledger.md` | Permanent | Never archive |
| `OS/Commands.md` | Permanent | Never archive |
| `OS/Persona.md` | Permanent | Never archive |

**Move, never copy/delete.** Previous day's files move to Archives at next brief.

## Naming Conventions

- **Outside `OS/`**: `Titlecase - Titlecase` with ` - ` separator only
- **Dates**: `YYYY-MM-DD` appended last, month-only `YYYY-MM`
- **Acronyms**: Uppercase (OKR, KR, PR, CI)
- **Never delete a vault file** — superseded notes move to `_Archive/`

## Rollback

- Branch: `backup/pre-reorg-2026-10-12` (for 2026-10-12 reorg)

## Ledger (mandatory, append-only)

```
### YYYY-MM-DD HH:MM
- **Done**: [what completed]
- **KR Deltas**: [per-KR movement with numbers]
- **Decisions**: [key decisions with framework + confidence]
- **Carryover**: [what carries to next session]
- **At-risk flags**: [items needing attention]
```

**Scope: Personal progress only**
- Applications, German, recruiter/interview outcomes, OKR health, job-lane decisions, carryover

**NOT in Ledger (technical work → git commits):**
- Deploys, builds, server restarts
- Sync scripts, SDK setup, python artifacts
- README edits, vault reorgs

A technical-only session needs no Ledger entry.

## Redaction

**Never store in vault:**
- Meeting links/IDs/passcodes
- Credentials, tokens, API keys
- PII beyond what's necessary for context

**Credentials-free prep files only.**

## Sync (git)

```bash
# Explicit pathspecs only — never git add -A
git add "OS/Briefs/2026-10-28-morning-brief.md" "OS/Ledger.md" "OS/State.md"
git commit -m "os: morning brief 2026-10-28 — priorities set" \
  --author="Seyhun Akyurek <seyhunakyurek@gmail.com>"
git push origin main
```

- Report push failures, keep local state
- Commit prefix: `os: <what>`
- Author: `Seyhun Akyurek <seyhunakyurek@gmail.com>`