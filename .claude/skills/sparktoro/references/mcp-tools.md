# SparkToro — MCP Tools (Primary Interface)

The SparkToro MCP server is the **primary** way this skill reads audience data. It returns
structured JSON directly — no browser, no DOM scraping, no snapshots, no CSV export.

Verified 2026-07-01 against the official docs (`https://sparktoro.com/mcp/docs`) and the
2026-06-24 launch announcement. See the investigation session at
`sparktoro/2026-07-01-mcp-api-investigation/` for the full evidence + adversarial-verification trail.

---

## Connection

- **Endpoint**: `https://mcp.sparktoro.com/mcp` (Streamable HTTP transport)
- **Auth**: OAuth 2.1 + PKCE — **no API key**. The client opens a browser once for SparkToro
  login/consent, then stores access (24h) / refresh (30d) tokens locally.
- **Plan gating**: included free with any paid plan (**Personal $50/mo and up**). Not on Free.
- **Config**: already added to project `.mcp.json` as server `sparktoro` (`type: http`).
  If the tools are not yet available in the session, connect once:
  ```
  claude mcp add sparktoro https://mcp.sparktoro.com/mcp --transport http
  claude mcp connect sparktoro     # one-time browser OAuth
  claude mcp list                  # verify "sparktoro" is connected
  ```
- Tool names appear as `mcp__sparktoro__<tool>` once connected.

---

## The 16 tools

### Report management
| Tool | Does | Replaces (browser) |
|---|---|---|
| `create_report` | Builds a new report from a natural-language description; returns `report_id` + status. **Spends 1 report from the plan quota** (Personal = 4/mo). | Mode 1 — typing into `/product/audience/new` + clicking "Create Report" |
| `get_report_status` | Polls whether an in-progress report is ready. | Waiting on the "Loading…" state after creation |
| `list_reports` | Lists reports tied to the account (returns their `report_id`s). | Browsing `/product/projects/all` to find a report |

### People & profile
| Tool | Returns | Replaces |
|---|---|---|
| `get_demographics` | Age, gender, seniority, company size, salary, location | Demographics → Geography, Gender & Age, Job & Salary |
| `get_tam` | Total addressable market / audience size | Overview tab |
| `get_bio_keywords` | Words the audience uses to describe themselves | Demographics → Bio/Profile Terms |

### Channels (affinity targets)
| Tool | Returns | Replaces |
|---|---|---|
| `get_social` | Social accounts the audience follows | Social Accounts → All Accounts |
| `get_networks` | Most active social networks | Platforms → Social Networks |
| `get_websites` | Websites the audience reads | Websites → High Affinity / All Websites |
| `get_press` | Trusted publications / press outlets | Websites → Press & Media |
| `get_new_podcasts` | Podcasts the audience subscribes to | YouTube & Podcasts → Podcasts |
| `get_youtube` | YouTube channels watched | YouTube & Podcasts → YouTube |
| `get_reddit` | Subreddits where the audience participates | Social Accounts → Reddit |

### Behavior & intent
| Tool | Returns | Replaces |
|---|---|---|
| `get_keywords` | Keywords the audience searches for | Keywords & Prompts → Keywords |
| `get_apps` | Mobile/desktop apps used | Platforms → Productivity Apps (and other app categories) |
| `get_prompts` | Prompts the audience uses with AI tools | Keywords & Prompts → AI Prompt Topics |

Scope granted: **read** all audience research **and create** new reports.

---

## Page → tool map (what MCP replaces vs. what still needs Playwright)

| Report page (browser) | MCP tool | Status |
|---|---|---|
| Audience Research → Create (Describe) | `create_report` + `get_report_status` | ✅ full (⚠️ Location param not confirmed) |
| Audience Research → Import (email CSV) | — | ❌ Playwright, Agency-only |
| Overview (TAM) | `get_tam` | ✅ |
| Demographics → Geography | `get_demographics` (location) | ✅ (🟡 granularity) |
| Demographics → Gender & Age | `get_demographics` (age, gender) | ✅ |
| Demographics → Bio/Profile Terms | `get_bio_keywords` | ✅ |
| Demographics → Job & Salary | `get_demographics` (seniority, company size, salary) | ✅ |
| Demographics → Skills & Education | — | ❌ **not in get_demographics fields** → Playwright |
| Platforms → Social Networks | `get_networks` | ✅ |
| Platforms → Productivity Apps | `get_apps` | 🟡 |
| Platforms → Search & AI / Entertainment / Lifestyle / Finance / Sports / E-commerce | `get_apps` / `get_networks` | 🟡 8-category split + "vs US Average" column + View-History timeseries not confirmed → Playwright if you need the full comparison table |
| Websites → High Affinity | `get_websites` | 🟡 (Affinity/Traffic/DA/Change columns not field-verified) |
| Websites → All Websites | `get_websites` (broad param?) | 🟡 |
| Websites → Press & Media | `get_press` | ✅ |
| Websites → Hidden Gems | — | ❌ no dedicated gems tool → Playwright |
| YouTube | `get_youtube` | 🟡 (Subscribers/Avg Views/Last Video not field-verified) |
| Podcasts | `get_new_podcasts` | ✅ |
| Keywords | `get_keywords` | 🟡 (Volume/CPC/Volume-History fields not confirmed) |
| AI Prompt Topics | `get_prompts` | 🟡 (Example-Prompts modal content not confirmed) |
| Social Accounts → All Accounts | `get_social` | 🟡 (SparkScore/Est. Followers not field-verified) |
| Social Accounts → Reddit | `get_reddit` | ✅ |
| Social Accounts → Hidden Gems | — | ❌ no dedicated gems tool → Playwright |
| Take Action | — | 🔵 no MCP tool; pull data via MCP and generate the action yourself (see SKILL Mode 6) |
| Lists (save / Get Contact Info / share) | — | ❌ Playwright only |
| Projects (create / organize) | — | ❌ Playwright only |

Legend: ✅ MCP does it in full · 🟡 MCP returns the data but some columns/splits are not yet
field-verified · ❌ MCP has no tool → use the Playwright fallback · 🔵 done by the AI, not a tool.

**Resolving the 🟡 items**: they can only be confirmed with live `tools/list` + a sample call —
after connecting, run one real call per tool and record the JSON field names here, upgrading
🟡 → ✅ (or noting the residual gap).

---

## REST API (not used by this skill)

`https://api.sparktoro.com/v3/` mirrors the same data over REST (`POST /v3/describe/process`,
`GET /v3/search/{demographics-new|podcasts|websites|social-new|bio-keywords}?report_id=…`),
authenticated with a **Bearer API key** and billed on **separate credits**. As of 2026-07-01 it is
**waitlist / gradual per-account rollout** — documented endpoints are not necessarily callable yet.

Use the REST API only for external apps/dashboards/pipelines outside an AI assistant. **Inside this
skill, always prefer the MCP** (same data, included in the subscription, no separate credits).
