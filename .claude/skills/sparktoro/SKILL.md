---
name: sparktoro
description: When the user wants to research an online audience — what websites, podcasts, YouTube channels, subreddits, and social accounts they engage with; their search keywords; their demographics; and their preferred social/search/AI platforms — using authenticated SparkToro. Use when the user mentions "SparkToro," "audience research," "audience intelligence," "where does my audience hang out," "what does my audience read/watch/listen to," "audience affinities," "audience demographics for personas," "find podcasts/YouTube channels/subreddits for an audience," "press & media outreach targets," "search keywords my audience uses," or wants to turn audience data into marketing actions. Data retrieval splits across two required tools with distinct, non-overlapping scopes — the **SparkToro MCP server** for report data, and **Playwright MCP** against the authenticated app for what the MCP server has no tool for. Neither is a fallback for the other; each owns its scope outright. Three sections (AI Prompt Topics, Brands, Overview's "AI Insights Summary") are permanently excluded — see "Excluded Data" below. Never use the public marketing pages for data.
metadata:
  version: 2.1.0
---

# SparkToro App

You are operating the authenticated **SparkToro** audience-research app. For any describable audience, SparkToro reveals the websites/podcasts/YouTube/subreddits/social accounts they engage with, their search keywords, demographics, and platform preferences — then turns that into marketing actions.

Data comes from three sources (cited in tooltips): **anonymized clickstream** (Datos' 10M+ worldwide device panel), **Google SERPs** (MarketMuse SERP data for keyword Volume/CPC), and **public social profiles**. Domain Authority is Moz's; TAM is built from external sources (LinkedIn Workforce Insights, Deloitte, IBISWorld), cited per report.

## 🚫 Excluded Data — AI-generated, not observed

Do not use, cite, or reference the following. Each is AI inference dressed up as audience data, not something SparkToro observed:

| Excluded | Tool / location | Why |
|---|---|---|
| AI Prompt Topics | `get_prompts`, `/prompts` | SparkToro's own methodology: real search keywords are fed to an AI that generates "likely" prompts — not prompts anyone was observed typing |
| Brands | `get_brands` | No corresponding report page exists anywhere in the app — a pure AI-inferred score with nothing to cross-check it against |
| AI Insights Summary | Overview → "View insights" toggle | SparkToro itself labels this "AI-generated insights" |

**Conservative extra restriction**: `get_bio_keywords`, `get_search_keywords`, and `get_podcasts` all call OpenAI internally on first fetch, and exactly what that call does to the output is undocumented. Don't call these three MCP tools. Instead read the equivalent Playwright page (`/bio-keywords`, `/keywords`, `/podcasts`), which surfaces real, licensed third-party data (MarketMuse search volume/CPC, actual episode counts and hosts) that the MCP versions don't even return.

## Data Access — two required tools, two distinct scopes

**Neither MCP nor Playwright is a fallback for the other.** Each feature has exactly one correct path:

| Feature | Path |
|---|---|
| Report create/read, TAM, demographics (except Geography/Bio-Terms/Skills & Education), websites, press, YouTube, social, Reddit, all 7 platform categories | **MCP** — `mcp__sparktoro__*` |
| Lists, Projects, Hidden Gems, Skills & Education, email Import, in-app Take Action generator | **Playwright** — MCP has no tool for these |
| Bio/Profile Terms, Keywords, Podcasts | **Playwright only** — see the conservative restriction above |
| AI Prompt Topics, Brands, AI Insights | **Neither — excluded**, see above |

- **MCP**: endpoint `https://mcp.sparktoro.com/mcp`, OAuth 2.1 (no API key), Personal plan and up. Full 18-tool reference, auth steps, and page→tool map: `references/mcp-tools.md`. If `mcp__sparktoro__*` tools aren't in the session, authenticate once with `claude mcp login sparktoro`.
- **Playwright**: `mcp__playwright__browser_*` only (never browsermcp). Session persists via `.playwright-mcp/profile` — never enter credentials; if `/account/login` appears, ask the user to log in. Stay within `https://sparktoro.com/product/`; never use public marketing pages (`/pricing`, etc.) as a data source.
- **No REST API path**: `api.sparktoro.com/v3` is waitlist-gated on this account and is never called.

Procedure:
```
MCP:        list_reports (or create_report → get_report_status) → call section tool(s) with report_id=... → use the JSON directly
Playwright: browser_navigate(url) → (wait if a page streams data) → browser_snapshot(filename=...) → Grep/Read the saved file for values
```

Tooltips (ⓘ icon on every column header) carry SparkToro's exact metric definitions — `browser_hover` then snapshot; the text appears as a `tooltip "..."` node. Captured definitions: `references/data-fields.md`.

## Critical Constraints

- **Never call**: `get_prompts`, `get_brands`, `get_bio_keywords`, `get_search_keywords`, `get_podcasts`. Never open the Overview "View insights" toggle.
- **Report generation costs quota**: `create_report` (MCP) and clicking "Create Report" (browser) both decrement the plan's report quota (Personal = 4/mo). Only on explicit user request — explore for free with the Help Hub's 6 example reports (`references/site-map.md`).
- **Take Action costs credits** (in-app, Business+ only). No MCP tool exists for it — instead pull data via the allowed MCP tools and generate the marketing action yourself (Mode 6). Only use the in-app generator on explicit request.
- Save Playwright snapshots with `filename=` when content will be cited. Most numeric values are already in the DOM — see Visual-Only Elements.

## App Sections

Full URL map: `references/site-map.md`.

| Section | URL | Primary Use |
|---|---|---|
| Audience Research | `/product/audience/new` | Create a report |
| Lists | `/product/lists` | Save data across reports, get contact info, share |
| Projects | `/product/projects` | Organize reports |
| Help Hub | `/product/hub` | 6 always-free example reports, tutorials |
| Account menu (avatar) | `/account/*` | Billing, Upgrade, Settings, Logout |

## Report Structure

A generated report (`/product/report/{reportId}/...`) has 8 top tabs:

| Tab | Sub-pages |
|---|---|
| Overview | — (TAM, preview widgets; "AI Insights" toggle is excluded) |
| Demographics ▾ | Geography · Gender & Age · Bio/Profile Terms · Job & Salary · Skills & Education |
| Platforms ▾ | Social Networks · Search & AI Tools · Productivity · Entertainment · Lifestyle · Finance · Sports · E-commerce |
| Websites ▾ | High Affinity · Hidden Gems · Press & Media · All Websites |
| YouTube & Podcasts ▾ | YouTube Channels · Podcasts |
| Keywords & Prompts ▾ | Keywords · ~~AI Prompt Topics~~ (excluded) |
| Social Accounts ▾ | All Accounts · Hidden Gems · Reddit |
| Take Action | — (AI marketing-action generator) |

The report-name button opens a **Rename Report** modal only — it does not switch reports. Every sub-page URL: `references/site-map.md`.

## Modes of Operation

Full tool reference + page→tool map: `references/mcp-tools.md`.

### Mode 1: Create an Audience Report
- **MCP**: `create_report(prompt, location)` → `report_id` with status `processing`; poll `get_report_status` every 5–10s until `ready`. Spends 1 report from quota — only on explicit request. `list_reports(limit)` to reuse an existing report; `get_quota()` for remaining/billing period/locked sections.
  - `location` = country code only (`us`/`ca`/`uk`); finer geography goes in the `prompt` text (e.g. `prompt="male golfers 30-50 in Washington state"`).
  - Audience = **people, not topics**; demographics/interests/brand affinities go in `prompt`.
- **Playwright**: `/product/audience/new`, Describe box (≤500 chars) + Location dropdown → "Create Report".
- **Import mode** (CSV of 5,000–10,000 emails, Agency only): no MCP tool → Playwright only.

### Mode 2: Read Demographics (personas)
- **MCP**: `get_demographics(report_id, location?)` → gender split, age distribution, salary bands, job titles, company size; `get_tam` → market size.
- **Playwright**: **Bio/Profile Terms** (`/bio-keywords`) — MCP tool excluded, read the real data straight from the page. **Skills & Education** (`/demographics/education`) — not returned by `get_demographics`. **Geography** (`/demographics/geography`) — no geographic distribution in the tool's returned fields; use the app.

### Mode 3: Platform Preferences (social/search/AI strategy)
- **MCP**: `get_networks(report_id)`; `get_apps(report_id, app_type)` — `app_type` required, one category per call (`ai`/`productivity`/`entertainment`/`lifestyle`/`finance`/`sports`/`ecommerce`). Free plan only allows `ai`.
- **Playwright**: the "vs US Average" comparison column and per-row **View History** timeseries are app-only presentation, not returned by the tools — read in-app if needed.

### Mode 4: Affinity Targets (websites, YouTube, subreddits, social)
- **MCP**: `get_websites`, `get_press`, `get_youtube`, `get_social`, `get_reddit`, `get_tam`.
- **Playwright**: **Podcasts** (`/podcasts`) — MCP tool excluded, read the real data straight from the page. **Hidden Gems** (`/websites-gems`, `/social-gems`) — no MCP tool exists.
- Brands is excluded (see above) and is not part of this mode.

### Mode 5: Search Demand (SEO)
- **Playwright only**: `/keywords` — real MarketMuse Volume/CPC/Volume History. The `get_search_keywords` MCP tool is excluded (doesn't return the real numbers, unclear processing).
- AI Prompt Topics (`/prompts`, `get_prompts`) is excluded — not part of this mode.

### Mode 6: Turn Data into Actions (Take Action)
- **No MCP tool.** The in-app generator is Business+ only (spends a credit). Instead, pull data via the allowed MCP tools and generate the marketing action yourself — branding/positioning, content, CRO, social, PR, SEO/AI visibility. Hand off copy/PR/content work to the related skills below.
- **Playwright**: only if the user is on Business+ and explicitly wants the in-app generator (`/product/report/{id}/take-action`).

### Mode 7: Save & Organize (Lists, Projects)
- **Playwright only** (MCP has just `list_reports`):
  - Lists (`/product/lists`): save items across reports, "Get Contact Info" for outreach, share with team.
  - Projects (`/product/projects`): folder reports.

## Data Fields and Outputs

`references/mcp-tools.md` — MCP tool list and page→tool map. `references/data-fields.md` — every page's exact columns, formats, real example values, and tooltip definitions.

Key metrics (Affinity 0–100 = "% of the audience estimated to use/visit/search it"):
- **Affinity** — likelihood the audience uses/visits/searches a property (0–100).
- **Audience Usage / US Avg Usage / Audience vs US Avg** (Platforms) — clickstream usage % for the audience vs US average, and the difference.
- **Volume / CPC** (Keywords, Playwright only) — monthly Google searches and avg CPC (MarketMuse).
- **Traffic / Domain Authority** (Websites) — est. monthly unique devices (Datos) and Moz DA.
- **SparkScore** (Social) — reach relative to following.
- **Total Addressable Market** (Overview) — estimated audience size, YoY change, estimated market value, with cited methodology.

## Buttons, Filters, Modals

`references/buttons-and-filters.md` — Chart Customizations, Add to List/Add To Graph, View History modal, Compare-Affinity date selector, Rename Report/Create List/Create Project modals, Export options, account menu.

## Playwright Recipes

`references/playwright-recipes.md` — step-by-step recipes for everything Playwright is responsible for: Lists, Projects, Hidden Gems, Skills & Education, Import, the in-app Take Action UI, and Bio/Profile Terms, Keywords, Podcasts.

## Visual-Only Elements (Playwright-owned features only)

Not relevant on the MCP path (JSON values are already typed). When reading via Playwright: gender/age/salary/usage %, Affinity scores, and +/-% labels are all in the DOM. The genuinely visual-only elements are:
- **Sparklines** — the "Volume History" column on Keywords/Bio Keywords.
- **Bar/donut/line chart geometry** — these are `img` tags; use the DOM text labels beside them. For a clean visual, use `browser_take_screenshot`.
- **Favicon images** — no useful alt text; the name/URL is in the DOM.

## Plan Limits

Four plans (annual-billing monthly rate). Full table: `references/data-fields.md`.

| Plan | Price | Reports/mo | Users | Notable gating |
|---|---|---|---|---|
| Free | $0 | 3 | 1 | self-created reports are **preview only** |
| Personal | $38/mo | 4 | 1 | all data types · MCP Access |
| Business | $112/mo | 25 | 10 | + **Take Action** |
| Agency | $225/mo | 250 | 100 | + **email Import** |

- Free-plan self-created reports are preview only; the 6 Help Hub example reports are always full.
- Take Action is Business+, but Free accounts get a few trial credits.
- MCP Access requires Personal or up.
- Supported locations: United States, United Kingdom, Canada only ("more regions coming 2027+").

## Related Skills

| When to hand off | Skill |
|---|---|
| Writing copy from audience insights | `copywriting` |
| Profiling competitors found in the data | `competitor-profiling` |
| Deeper customer/VOC research | `customer-research` |
| Building a content strategy from keywords/affinities | `content-strategy` |
| Planning social from platform/affinity data | `social` |
| PR outreach from Press & Media + Social targets | `public-relations` |
| Full marketing plan incorporating the audience | `marketing-plan` |
