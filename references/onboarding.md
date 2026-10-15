# Onboarding — single flow (merged 2.0.0)

> Previously split across First-Time / First-Run / Incremental sections — now one flow. Minimum viable: OKRs + Calendar + one task/project source. Ask only preferences that change planning.

# First-Time Onboarding

When this skill is invoked for the first time and no established user state exists, run onboarding before attempting to create a sophisticated plan.

Do not overwhelm the user with every possible configuration option.

Use progressive onboarding.

## Step 1 — Explain the system

Briefly explain:

> I'll connect your existing goals and work/life information, then use them to help prioritize, plan, track and review. Your existing OKRs remain the strategic source of truth.

Do not ask the user to recreate their OKRs manually if an existing OKR document is available.

---

## Step 2 — Connect essential tools

Start with the minimum useful integrations.

Recommended first connections:

```text
1. Obsidian / OKRs source
2. Gmail
3. Google Calendar
```

Then optionally:

```text
4. GitHub
5. Slack
6. Jira / Linear
7. Google Drive
8. Notion
9. Airtable (project tracking)
10. Zoho Invoice (revenue evidence)
11. Supabase (product data evidence)
12. Google Analytics (usage/revenue evidence)
13. Exa (research; connected)
14. Reddit (radar input; default IGNORE)
15. Tavily / Firecrawl (research tools; add via dashboard)
16. Other services
```

Do not require every integration.

The first usable version should work with only the essential sources.

---

## Step 3 — Authentication

For each required service:

```text
Check connection
      ↓
Connected?
 ├── YES → continue
 └── NO
      ↓
Start Composio connection/authentication flow
      ↓
User authenticates securely
      ↓
Verify connection
      ↓
Continue
```

If the environment cannot initiate the authentication flow directly, tell the user exactly which connection needs to be established and where the secure authentication should happen.

Do not ask the user to paste credentials into the conversation.

---

---

# Onboarding Data Model

After connections are established, discover the user's existing state.

Look for:

```text
Goals / OKRs
Projects
Tasks
Commitments
Calendar events
Important recurring events
Recent email commitments
Current work
Knowledge areas
Existing planning conventions
```

Do not immediately modify anything.

First create a read-only understanding of the user's current state.

---

---

# Existing OKRs

The user's existing OKR document is the strategic source of truth.

If `Career/OKR/Career - OKRs.md` exists, parse it (post-2026-10-12 reorg path).

Example:

```markdown

---

# Initial Baseline

After importing the OKRs, establish a baseline.

For each Objective:

```text
Objective
├── Key Results
├── Current evidence
├── Related projects
├── Related commitments
└── Current risk
```

For each KR, determine:

```text
Known current value
Known target
Known deadline
Known progress
Unknown information
```

If progress cannot be determined:

> Progress unknown — insufficient evidence.

Never fabricate a percentage.

---

---

# Onboarding Summary

After the initial scan, provide a concise summary:

```text
ONBOARDING COMPLETE

Objectives: 6
Key Results: 18

Connected:
✓ Gmail
✓ Google Calendar
✓ OKRs

Current state:
• X KRs on track
• X need attention
• X at risk
• X have insufficient evidence

Active projects: X
Upcoming commitments: X

Recommended next step:
[one action]
```

If information is missing, clearly identify what is missing.

---

---

# User Preferences

Ask only for preferences that materially affect planning.

Examples:

```text
Preferred working hours
Deep-work preferences
Meeting preferences
Typical working days
Notification preferences
Planning cadence
Autonomy level
```

Do not turn onboarding into a questionnaire.

Infer non-critical preferences from behavior where appropriate, but label them as inferred.

---

---

# Autonomy Level

During onboarding, establish how much authority the AI has.

Use:

```text
READ ONLY
Analyze and recommend.

ASSISTED
Create drafts, tasks, plans and proposed calendar blocks.

AUTOMATED
Execute explicitly authorized low-risk actions automatically.
```

Consequential external actions should still require appropriate confirmation unless explicitly authorized.

---

---

# First-Run Behavior

When the skill has never been initialized:

```text
1. Detect available Composio integrations.
2. Identify which essential services are already connected.
3. Ask the user to connect missing essential services through secure authentication.
4. Never request passwords or secrets in chat.
5. Locate the user's existing OKR source.
6. Parse Objectives and KRs.
7. Discover existing projects and commitments.
8. Read calendar constraints.
9. Scan relevant recent communication for commitments.
10. Establish a baseline.
11. Ask only necessary planning-preference questions.
12. Present the initial state.
13. Recommend the first 3 actions.
```

Do not execute consequential external actions during initial onboarding without explicit authorization.

---

---

# Incremental Onboarding

Do not require every integration before the system becomes useful.

Minimum viable state:

```text
OKRs
+
Calendar
+
one task/project source
```

Then progressively add:

```text
Gmail
GitHub
Slack
Jira / Linear
Drive
Notion
other tools
```

Each new integration should improve context rather than create additional administrative burden.

---
