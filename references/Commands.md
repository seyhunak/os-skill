# OS Commands — toolkit pull reference

> Source of truth for the exact Composio / SDK tool calls used by OS daily and checkpoint pulls. Updated per-session. Last refreshed: 2026-09-15.

## SDK baseline

```python
from composio import Composio
c = Composio()  # reads COMPOSIO_API_KEY from env (~/.zshrc line 15)

# Execute (pinned account_id):
c.tools.execute(slug, arguments, connected_account_id=ca_xxx, dangerously_skip_version_check=True)

# Proxy for REST APIs (GitHub/Supabase/notion/airtable-style):
c.tools.proxy(endpoint="/v1/...", method="GET", connected_account_id=ca_xxx)

# List / paginate:
c.connected_accounts.list(limit=100)   # default page is 50 — always pass limit
```

## Active pulls (2026-09-15)

| Source | Account ID | Tools used | Notes |
|---|---|---|---|
| Gmail | `ca_EGHRzJzxV17g` | `GMAIL_FETCH_EMAILS` | max_results=10, query `newer_than:3d`; separate `is:unread` check |
| Google Calendar | `ca_rOJGRnrxZnS8` / `ca_WvqXLtIdBc5P` | `GOOGLECALENDAR_EVENTS_LIST` | time_min=09:00, time_max=daily+7d, single_events=True, order=startTime |
| Zoho Invoice | `ca_ecc17IvSXUH7` | `ZOHO_INVOICE_LIST_ORGANIZATIONS` → `ZOHO_INVOICE_LIST_INVOICES` / `LIST_ESTIMATES` / `LIST_CONTACTS` | org 938519233, currency USD, country Azerbaijan |
| GitHub | `ca_gzacHLCN1rBj` | `c.tools.proxy` (REST API) | GET /user, /repos, /repos/{owner}/{repo}/commits |
| Supabase | `ca_xqr0Vd_sEMB6` | `SUPABASE_LIST_PROJECTS` → `SUPABASE_LIST_TABLES` | project_ref `blqifofnjcskmyiuurml` ("Crafted") |
| Slack | `ca_c1k4QXTq5ujF` | `SLACK_LIST_CONVERSATIONS` → `SLACK_FETCH_CONVERSATION_HISTORY` | channels: #general only |
| Asana | `ca__PWiBNe_MIVj` | `c.tools.proxy` (REST API) | paths WITHOUT `/api/1.0` prefix: `/users/me`, `/workspaces`; 2 workspaces (seyhunak, hnasoft.com) |
| HubSpot | `ca_TlsaI_arWyHX` | `c.tools.proxy` (REST API) | POST `/crm/v3/objects/contacts/search` + `/companies/search` `{'limit':1}` → `total`; 1 contact, 2 companies; leads n/a |
| Todoist | `ca_TWJ_picDD5s7` | `c.tools.proxy` (REST API) | GET `/api/v1/tasks?limit=200` → `results`; 0 tasks |
| Linear | `ca_9dZxfFDMnJZt` | `c.tools.proxy` (GraphQL) | POST `/graphql` `query { issues(first:50){nodes{id identifier title state{name type} priority team{name} updatedAt}} viewer{name email} }`; team Seyhunak |
| Search Console | `ca_WMWxCOdmDzQv` | `c.tools.proxy` (REST API) | GET `/webmasters/v3/sites`; POST `/webmasters/v3/sites/<site>/searchAnalytics/query` 28d dimensions `['query']`; managed `ac_9HzhHmRAGx7R` |
| Hacker News | no account (NO_AUTH) | `HACKERNEWS_GET_TOP_STORIES` → `HACKERNEWS_GET_ITEM` (`{'id':sid}`) | top 60 + AI keyword filter for radar; no budget applies |
| Notion | `ca_8TeUqEUDh26Y` | `c.tools.proxy` (REST API) | GET /v1/search, /v1/blocks/{id}/children |
| Airtable | `ca_vG3gbnAgKK_n` | `c.tools.proxy` (REST API) | GET /v0/meta/bases, /v0/{baseId}/{tableName} |
| Google Analytics | (3 accounts) | — | connected 9/15; first data pull pending |

## Pending

| Source | Add via | Notes |
|---|---|---|
| Tavily | dashboard (API key) | no managed auth |
| Firecrawl | dashboard (API key) | no managed auth |
| Firebase | dashboard (Web API Key) | no managed auth; user skipped 9/15 |
| Stripe | dashboard | user skipped 9/15 |
| X / Twitter | dashboard | no auth config |

## Cache pattern

Each pull writes to `OS/Cache/YYYY-MM-DD-<source>.md`. Header format:
```
# Cache — <source> — YYYY-MM-DD (fetched ~HH:MM +03, status)
```
Statuses: `daily budget spent` | `budget not re-spent` (carryover) | `after user OAuth completion`.
