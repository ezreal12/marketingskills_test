# SparkToro — MCP Tools

The SparkToro MCP server handles report creation and most section reads. It returns
structured JSON directly — no browser, no DOM scraping, no snapshots, no CSV export. It does not
replace Playwright; each interface owns a distinct, non-overlapping set of features (see SKILL.md).

**Live-verified 2026-07-01** against the authenticated server (`initialize` + `tools/list` +
sample `tools/call` over the OAuth-authenticated JSON-RPC endpoint). Raw evidence:
`sparktoro/2026-07-01-mcp-api-investigation/raw/oauth/` (tools-list, get_quota, list_reports,
server-instructions — all captured verbatim).

## ⛔ Excluded tools — never call these

`get_prompts` and `get_brands` return AI-inferred content, not observed data (see SKILL.md
"Excluded Data"). `get_bio_keywords`, `get_search_keywords`, and `get_podcasts` call OpenAI
internally on first fetch with undocumented downstream processing — use the equivalent
Playwright page instead (`/bio-keywords`, `/keywords`, `/podcasts`), which surfaces real,
licensed third-party data (MarketMuse volume/CPC, real episode counts/hosts) that these MCP
tools don't even return. All 5 are marked ⛔ in the tables below and kept only as a factual
record of what the server exposes — none should be called by this skill.

---

## Connection (setup — done once)

- **Endpoint**: `https://mcp.sparktoro.com/mcp` (Streamable HTTP transport, protocol `2025-06-18`).
- **Auth**: OAuth 2.1 + PKCE — **no API key**. The client opens a browser once for SparkToro
  login/consent (scope `mcp`: *create reports* + *read reports and audience data*), then stores
  access + refresh tokens locally in `~/.claude/.credentials.json` under `mcpOAuth`.
- **Plan gating**: included with any paid plan (**Personal and up**). Not on Free (Free gets a
  limited tool subset — see below).
- **Config**: already in project `.mcp.json` as server `sparktoro` (`type: http`). Also enable it
  for the project if it shows `⏸ Pending approval` (accept the prompt in an interactive `claude`
  session, or add `"sparktoro"` to `enabledMcpjsonServers` in the project entry of `~/.claude.json`).
- **Authenticate** (the real command — *not* `connect`):
  ```
  claude mcp login sparktoro     # one-time browser OAuth (use --no-browser on a TTY to paste the redirect URL)
  claude mcp list                # verify: sparktoro ✔ Connected
  ```
  Tokens persist across sessions; re-`login` only if `claude mcp get sparktoro` shows
  `! Needs authentication`. Tool names then appear as `mcp__sparktoro__<tool>` (a session restart
  may be needed for a running session to pick up newly-authenticated tools).

---

## The 18 tools (live `tools/list`, 2026-07-01)

### Report management
| Tool | Signature | Does | Replaces (browser) |
|---|---|---|---|
| `create_report` | `(prompt, location?)` | Builds a report from a natural-language description; returns `report_id` + status `processing`. **Spends 1 report from the plan quota.** `location` = country code only (`us`/`ca`/`uk`); finer geo goes in `prompt`. | Mode 1 — `/product/audience/new` + "Create Report" |
| `get_report_status` | `(report_id)` | Polls whether an in-progress report is ready. Poll every 5–10s until `ready` before calling section tools. | Waiting on the "Loading…" state |
| `list_reports` | `(limit?)` | Lists the account's recent reports (`{report_id, prompt, created…}`). | `/product/projects/all` |
| `get_quota` | `()` | Plan, reports used/remaining, billing-period dates, available vs locked sections. | The "Reports remaining until {date}" badge / billing page |

### People & profile
| Tool | Signature | Returns | Replaces |
|---|---|---|---|
| `get_demographics` | `(report_id, location?)` | Gender split, age distribution, salary bands, job titles by role & seniority, company size (`location` = input country filter, not a returned field) | Demographics → Gender & Age, Job & Salary |
| `get_tam` | `(report_id, location?)` | Estimated population, YoY growth, estimated annual market value (USD), + rationale | Overview (TAM) |
| `get_bio_keywords` ⛔ | `(report_id, location?)` | Words/phrases the audience uses in social bios | Demographics → Bio/Profile Terms (use Playwright instead) |

### Channels (affinity targets)
| Tool | Signature | Returns | Replaces |
|---|---|---|---|
| `get_social` | `(report_id, location?)` | Social accounts followed — usernames, platforms, follower counts, affinity | Social Accounts → All Accounts |
| `get_networks` | `(report_id, location?)` | Social networks that over-index for the audience | Platforms → Social Networks |
| `get_websites` | `(report_id, location?)` | Websites visited — domains, affinity, monthly-visit est., domain authority | Websites → High Affinity / All Websites |
| `get_press` | `(report_id, location?)` | News/press outlets, journalists, beats | Websites → Press & Media |
| `get_podcasts` ⛔ | `(report_id, location?)` | Podcasts — titles, hosts, networks, descriptions, affinity | YouTube & Podcasts → Podcasts (use Playwright instead) |
| `get_youtube` | `(report_id, location?)` | YouTube channels — names, subscriber counts, affinity | YouTube & Podcasts → YouTube |
| `get_reddit` | `(report_id, location?)` | Subreddits — community names, member counts, affinity | Social Accounts → Reddit |
| `get_brands` ⛔ | `(report_id, location?)` | Brands/products the audience resonates with, scored 25–100 + category tag | No dedicated report page anywhere in the app — pure AI inference, excluded |

### Behavior & intent
| Tool | Signature | Returns | Replaces |
|---|---|---|---|
| `get_search_keywords` ⛔ | `(report_id, location?)` | Search keywords ranked by audience affinity | Keywords & Prompts → Keywords (use Playwright instead, has real Volume/CPC) |
| `get_apps` | `(report_id, app_type, location?)` | Apps/websites used, **one category per call**. `app_type` **required**, enum: `ai`, `productivity`, `entertainment`, `lifestyle`, `finance`, `sports`, `ecommerce` | Platforms → Search & AI / Productivity / Entertainment / Lifestyle / Finance / Sports / E-commerce |
| `get_prompts` ⛔ | `(report_id, location?)` | Likely AI-assistant prompts the audience uses | Keywords & Prompts → AI Prompt Topics — excluded entirely, see SKILL.md |

Scope granted: **read** all audience research **and create** new reports.

> ⚠️ Doc-vs-live correction: the earlier doc-based investigation listed 16 tools and used the names
> `get_keywords` and `get_new_podcasts` — those are wrong. Live truth: **18 tools**, and the correct
> names are **`get_search_keywords`** and **`get_podcasts`**; `get_quota` and `get_brands` are additional.

---

## Operating conventions (from the server's own instructions, verbatim in raw/oauth/)

- **Two-step lifecycle**: `create_report` → poll `get_report_status` until `ready` → only then call section tools.
- **Don't auto-pull every section**: when a report is ready, ask the user which sections they want; call only those.
- **Reuse reports**: each `create_report` spends quota; section tools are free once a report exists.
- **Free plan** can only use: `create_report`, `get_report_status`, `list_reports`, `get_quota`,
  `get_demographics`, `get_networks`, `get_websites`, and `get_apps` with `app_type="ai"` only.
  Paid plans unlock every section + every app category. (Check live with `get_quota`.) This skill
  additionally excludes 5 tools regardless of plan — see "Excluded tools" above.
- **Cold-path latency**: the 5 excluded tools (`get_bio_keywords`, `get_search_keywords`,
  `get_podcasts`, `get_brands`, `get_prompts`) call OpenAI on first fetch (up to ~2 min) — one
  more reason this skill avoids them, on top of the data-integrity concern above.
- **`score` (0–100)** is a *relative ranking* within a result set, not a quality/confidence grade.
- **Audience size is NOT in section responses** — use `get_tam` for population/market; never quote
  internal `source_count`/`match_count` as audience size.
- **Never surface `report_id`** to the user (internal hash).

### This account (live `get_quota`, 2026-07-01)
- Plan `personal-d4s4da`, **paid = true**, **4 reports/mo** (0 used, 4 remaining), billing period
  **2026-07-01 → 2026-08-01**, **all 18 sections unlocked** (`locked_sections: []`).
- (The server's generic instructions mention "Personal: 50/mo"; this account's actual quota is **4/mo** —
  trust `get_quota` over the generic text.)
- ⚠️ Renewal: a prior billing snapshot showed the subscription **canceled** ("Uncancel Subscription").
  `get_quota` confirms access through **2026-08-01**; to keep MCP access after that, uncancel.

---

## Page → tool map (what MCP replaces vs. what still needs Playwright)

| Report page (browser) | MCP tool | Status |
|---|---|---|
| Audience Research → Create (Describe) | `create_report` + `get_report_status` | ✅ full (`location`=country code; finer geo in prompt) |
| Audience Research → Import (email CSV) | — | 🔶 Playwright only, Agency-only |
| Overview (TAM) | `get_tam` | ✅ (population, YoY growth, market value USD, rationale) |
| Demographics → Geography | `get_demographics` (`location` is an input filter) | 🟡 geographic *distribution* not enumerated in the tool's returned fields → confirm via sample call or Playwright |
| Demographics → Gender & Age | `get_demographics` | ✅ |
| Demographics → Bio/Profile Terms | `get_bio_keywords` ⛔ | 🔶 Playwright only (`/bio-keywords`) — MCP tool excluded, see above |
| Demographics → Job & Salary | `get_demographics` | ✅ (salary bands, job titles by role & seniority, company size) |
| Demographics → Skills & Education | — | 🔶 Playwright only — not in `get_demographics` fields |
| Platforms → Social Networks | `get_networks` | ✅ |
| Platforms → Search&AI / Productivity / Entertainment / Lifestyle / Finance / Sports / E-commerce | `get_apps(app_type=…)` | ✅ one category per call (7 categories) |
| Platforms → "vs US Average" column / View-History timeseries | — | 🔶 Playwright only — app presentation, not returned by the tools |
| Websites → High Affinity / All Websites | `get_websites` | ✅ (affinity, monthly-visit est., domain authority) |
| Websites → Press & Media | `get_press` | ✅ |
| Websites → Hidden Gems | — | 🔶 Playwright only — no MCP tool exists |
| YouTube | `get_youtube` | ✅ (subscriber counts + affinity) |
| Podcasts | `get_podcasts` ⛔ | 🔶 Playwright only (`/podcasts`) — MCP tool excluded, see above |
| Keywords | `get_search_keywords` ⛔ | 🔶 Playwright only (`/keywords`) — MCP tool excluded, doesn't return real Volume/CPC anyway |
| AI Prompt Topics | `get_prompts` ⛔ | ⛔ **Excluded entirely** — AI-generated content, not observed prompts |
| Social Accounts → All Accounts | `get_social` | ✅ (follower counts + affinity; 🟡 SparkScore not field-named) |
| Social Accounts → Reddit | `get_reddit` | ✅ |
| Social Accounts → Hidden Gems | — | 🔶 Playwright only — no MCP tool exists |
| (Brands) | `get_brands` ⛔ | ⛔ **Excluded entirely** — pure AI inference, no real-data page exists to cross-check |
| Take Action | — | 🔵 no MCP tool; pull allowed data via MCP and generate the action yourself (SKILL Mode 6) |
| Lists (save / Get Contact Info / share) | — | 🔶 Playwright only |
| Projects (create / organize) | — | 🔶 Playwright only |

Legend: ✅ MCP does it · 🟡 MCP returns the section but a specific app-only column isn't in the JSON ·
🔶 MCP has no tool (or is excluded) → this feature belongs to Playwright, not as a backup but as its
sole owner · ⛔ excluded entirely, don't use via either interface · 🔵 done by the AI, not a tool.

---

## REST API — NOT a path for this skill (unavailable on this account)

The two operative interfaces for this skill are **MCP** and **Playwright**, each owning its own
scope (see SKILL.md) — never the REST API. Do not build any data step on the REST API.

**Why:** `https://api.sparktoro.com/v3/` mirrors the same data over REST (`POST /v3/describe/process`,
`GET /v3/search/{demographics-new|podcasts|websites|social-new|bio-keywords}?report_id=…`), but it needs
a separate **Bearer API key** billed on **separate credits**, and — verified live 2026-07-01 at
`/api/dashboard` — **key generation is NOT open on this account**: the dashboard shows *"API key
generation isn't open on your account yet. Join the waitlist…"* with only a **Request access** button.
The `/api` landing page markets "Get an API key," but the real account dashboard is waitlist-gated, so
the REST API **cannot be called with this login at all**.

**Consequence for the skill:** anything the MCP can't (or shouldn't) return is read via **Playwright**
(the report page in-app), NOT via the API. If SparkToro later grants this account an API key, the
REST API would only be relevant to *external* apps/dashboards/pipelines outside this assistant — the
skill itself would still use MCP + Playwright.

**MCP connection health** is visible at `/api/dashboard` → *MCP connections* (shows "Claude Code
(sparktoro)", connected/last-used/expires, with a Revoke button). The OAuth access token is short-lived
(~24h) and auto-refreshed by the refresh token (~30d); re-run `claude mcp login sparktoro` only if
`claude mcp get sparktoro` reports `! Needs authentication`.
