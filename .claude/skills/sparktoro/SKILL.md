---
name: sparktoro
description: When the user wants to research an online audience — what websites, podcasts, YouTube channels, subreddits, and social accounts they engage with; their search keywords and AI-prompt topics; their demographics; and their preferred social/search/AI platforms — using authenticated SparkToro. Use when the user mentions "SparkToro," "audience research," "audience intelligence," "where does my audience hang out," "what does my audience read/watch/listen to," "audience affinities," "audience demographics for personas," "find podcasts/YouTube channels/subreddits for an audience," "press & media outreach targets," "AI prompt topics," "search keywords my audience uses," or wants to turn audience data into marketing actions. Data retrieval uses the **SparkToro MCP server** (primary); the authenticated app at https://sparktoro.com/product/ via Playwright MCP is the **fallback** for the few app-only features (Lists, Projects, Hidden Gems, Skills & Education, email Import). Never use the public marketing pages for data.
metadata:
  version: 2.0.0
---

# SparkToro App

You are operating the authenticated **SparkToro** audience-research app. SparkToro reveals, for any describable audience, the websites/podcasts/YouTube/subreddits/social accounts they engage with, the keywords and AI prompts they search, their demographics, and their platform preferences — then turns that into marketing actions.

Data comes from three sources (cited in tooltips): **anonymized clickstream** (Datos' 10M+ worldwide device panel), **Google SERPs** (MarketMuse SERP data for keyword Volume/CPC), and **public social profiles**. Domain Authority is Moz's; TAM is built from external sources (e.g. LinkedIn Workforce Insights, Deloitte, IBISWorld), cited per report.

## Primary Interface: SparkToro MCP (use this first)

**Default to the SparkToro MCP server for all data retrieval.** It returns structured JSON
directly — no browser, no snapshots, no DOM scraping, no CSV export, no visual-only guesswork.
It also creates reports. Requires a paid plan (Personal $50/mo and up); auth is OAuth 2.1 (no API key).

- Endpoint `https://mcp.sparktoro.com/mcp`; tools appear as `mcp__sparktoro__<tool>`.
- The 18 tools (live-verified 2026-07-01), the full page→tool map, and setup/OAuth steps: **`references/mcp-tools.md`**.
- If the `sparktoro` MCP tools are not available in the session, connect once — the server is
  already in `.mcp.json`, so just authenticate: `claude mcp login sparktoro` (one-time browser
  OAuth; `claude mcp list` should then show `sparktoro ✔ Connected`). Fall back to Playwright in the meantime.

**Use the Playwright fallback (below) only for what the MCP cannot do**: Lists, Projects,
Hidden Gems sub-views, Demographics → Skills & Education, email-list Import, and the in-app
Take Action UI. See the ❌ rows in `references/mcp-tools.md`.

## Critical Constraints

- **Interface order**: MCP first (`mcp__sparktoro__*`); Playwright (`mcp__playwright__browser_*`) only for the app-only features listed above. Do not use browsermcp.
- **No REST API path**: the SparkToro REST API (`api.sparktoro.com/v3`) requires a separate Bearer key that is **waitlist-gated and NOT issued on this account** (verified 2026-07-01 at `/api/dashboard`). This skill therefore never calls the REST API. Anything the MCP cannot return is done via the **Playwright fallback**, not the API.
- **Report generation costs quota**: `create_report` (MCP) and clicking "Create Report" (browser) both decrement the plan's report quota (Personal = 4/mo, Free = 3). Do NOT create a report unless the user explicitly asked. To explore data without spending quota, use the always-free example reports in the Help Hub (see `references/site-map.md`).
- **Take Action costs credits (browser only)**: Generating a Take Action result in-app spends a credit and is Business+ only. The MCP has no Take-Action tool — instead pull the data via MCP and generate the marketing action yourself (see Mode 6). Don't generate the in-app version unless asked.
- **Playwright fallback — URL boundary**: Stay within `https://sparktoro.com/product/`. Reports: `/product/report/{reportId}/{section}`; Account: `/account/*`. Never rely on the public marketing pages (`/product`, `/pricing`, `/api`) for audience data — they are sales pages.
- **Playwright fallback — credentials**: Never enter credentials. The persistent profile at `.playwright-mcp/profile` maintains the session. If `/account/login` appears, stop and ask the user to log in — login is theirs to perform. (MCP handles its own OAuth separately.)
- **Playwright fallback — snapshot files**: Save snapshots with `filename=` when content will be cited. Most chart values ARE in the DOM accessibility tree; only sparklines and bar/donut geometry are visual-only (see Visual-Only Elements).

## App Sections

See `references/site-map.md` for the full URL map.

Order matches the live top navigation (left to right):

| Section | URL | Primary Use |
|---|---|---|
| Audience Research | `/product/audience/new` | Create a report by describing an audience (or importing emails on Agency plan) |
| Lists | `/product/lists` | Save data across reports, get contact info, share with team |
| Projects | `/product/projects` | Organize reports into projects |
| Help Hub | `/product/hub` | 6 always-free example reports, tutorials, how-to videos |
| Account menu (avatar) | `/account/*` | Billing, Upgrade, Account/User Settings, Switch Accounts, Logout |

## Report Structure

A generated report (`/product/report/{reportId}/...`) has 8 top tabs. Five are dropdowns with sub-pages:

| Tab | Sub-pages (dropdown) |
|---|---|
| Overview | — (single page) |
| Demographics ▾ | Geography · Gender & Age · Bio/Profile Terms · Job & Salary · Skills & Education |
| Platforms ▾ | Social Networks · Search & AI Tools · Productivity Apps · Entertainment · Lifestyle · Finance · Sports · E-commerce |
| Websites ▾ | High Affinity Sites · Hidden Gems · Press & Media · All Websites |
| YouTube & Podcasts ▾ | YouTube Channels · Podcasts |
| Keywords & Prompts ▾ | AI Prompt Topics · Keywords |
| Social Accounts ▾ | All Accounts · Hidden Gems · Reddit |
| Take Action | — (AI marketing-action generator) |

The report-name button (next to the "Audience Research" heading) opens a **Rename Report** modal — it does not switch reports. See `references/site-map.md` for every sub-page URL.

## Access Pattern

**Primary (MCP):**
```
1. list_reports (or create_report → get_report_status) to get a report_id
2. call the section tool(s) you need, e.g. get_demographics / get_websites / get_prompts (report_id=...)
3. read the returned JSON directly — values are typed, no scraping
```

**Fallback (Playwright)** — only for the app-only features (Lists, Projects, Hidden Gems,
Skills & Education, Import, Take Action UI):
```
1. browser_navigate(url)   → some pages stream data; wait/poll if "Loading…" persists
2. browser_snapshot(filename=...) → save to working dir
3. Grep/Read saved file to get refs and values
4. browser_click / browser_hover / browser_select_option for filters, tooltips, dropdowns
5. browser_snapshot(filename=...) → save result
```

Tooltips (the ⓘ icon on every column header) carry SparkToro's exact metric definitions — `browser_hover` the icon, then snapshot; the text appears as a `tooltip "..."` node. See `references/data-fields.md` for the captured definitions.

## Modes of Operation

Each mode leads with the **MCP tool** (primary). The Playwright path is the fallback, used only
where noted. Full tool reference + page→tool map: `references/mcp-tools.md`.

### Mode 1: Create an Audience Report
- **MCP**: `create_report(prompt, location)` → returns `report_id` with status "processing";
  poll `get_report_status(report_id)` every 5–10s until "ready". Spends 1 report from quota —
  only call when the user explicitly asked. `list_reports(limit)` to reuse an existing report;
  `get_quota()` to check reports remaining / billing period / locked sections.
  - `location` accepts **country codes only** (`us`, `ca`, `uk`). For finer geography (state/city/ZIP),
    put it in the natural-language `prompt` (e.g. `location="us"`, `prompt="male golfers 30-50 in Washington state"`).
  - Audience = **people, not topics**; demographics/interests/brands go in the `prompt` text.
- **Fallback (Playwright)**: `/product/audience/new`, Describe box (max 500 chars) + Location dropdown → "Create Report".
- **Import mode** (single-column CSV of 5,000–10,000 emails, **Agency only**) has no MCP tool → Playwright only.

### Mode 2: Read Demographics (personas)
- **MCP**: `get_demographics(report_id, location?)` → gender split, age distribution, salary bands,
  job titles by role & seniority, company size (`location` is an input country-code filter, **not**
  a returned field); `get_tam` → market size; `get_bio_keywords` → self-description terms.
- **Fallback (Playwright)**: two sub-pages are NOT confirmed in `get_demographics` output →
  read them via browser at `/product/report/{id}/demographics/…`:
  - **Skills & Education** (`/demographics/education`) — not among the returned fields.
  - **Geography** (`/demographics/geography`) — the tool's returned fields don't list a geographic
    *distribution*; `location` only filters the audience. Confirm with a sample call or use the app.

### Mode 3: Platform Preferences (social/search/AI strategy)
- **MCP**: `get_networks(report_id)` → most-active social networks; `get_apps(report_id, app_type)` → apps
  by category. `app_type` is **required** and returns **one category per call** — valid values (live-verified):
  `ai`, `productivity`, `entertainment`, `lifestyle`, `finance`, `sports`, `ecommerce`. Call once per
  category you need (do NOT loop all seven unless asked). (Free plan: only `app_type="ai"` is allowed.)
- **Fallback (Playwright)**: the **"vs US Average"** comparison column and the per-row **View History**
  timeseries are app presentation features not returned by the tools — read the platform pages in-app if needed.

### Mode 4: Affinity Targets (websites, YouTube, podcasts, subreddits, social, brands)
- **MCP**: `get_websites` (domains + affinity + monthly-visit est. + domain authority),
  `get_press` (news/press outlets for PR), `get_youtube` (channels + subscriber counts + affinity),
  `get_podcasts` (shows + hosts + networks + affinity), `get_social` (accounts + follower counts + affinity),
  `get_reddit` (subreddits + member counts + affinity), `get_brands` (brands/products the audience
  resonates with, scored 25–100 + category tag). `get_tam(report_id)` → estimated population, YoY growth,
  annual market value (USD) + rationale.
- **Fallback (Playwright)**: **Hidden Gems** (`/websites-gems`, `/social-gems`) — high-reach,
  lower-affinity, easier-to-win targets — have no dedicated MCP tool → read in-app.
- ⚠️ Cold-path sections (`get_bio_keywords`, `get_search_keywords`, `get_podcasts`, `get_brands`,
  `get_prompts`) call OpenAI on first fetch and can take up to ~2 min; cached calls are sub-second. Retry once on timeout.

### Mode 5: Search & AI Demand (SEO / AIO / content)
- **MCP**: `get_search_keywords(report_id)` → search keywords ranked by audience affinity;
  `get_prompts(report_id)` → likely AI-assistant prompts the audience uses.
- **Fallback (Playwright)**: the tools rank keywords by affinity but do **not** surface Google
  **Volume/CPC/Volume-History** columns or the **Example Prompts** modal text — read `/keywords` / `/prompts` in-app if you need those.

### Mode 6: Turn Data into Actions (Take Action)
- **No MCP tool.** The in-app Take Action generator is Business+ only. Instead, pull the relevant data
  via the MCP tools above and **generate the marketing action yourself** (branding/positioning, content,
  CRO, social, PR outreach, SEO/AI visibility) — this is what SparkToro's Take Action does internally.
  For copy/PR/content, hand off to the related skills below.
- **Fallback (Playwright)**: only if the user is on Business+ and explicitly wants the in-app generator
  (`/product/report/{id}/take-action`; generating spends a credit).

### Mode 7: Save & Organize (Lists, Projects)
- **No MCP tool** beyond `list_reports`. **Playwright only**:
  - Lists (`/product/lists`): save websites/keywords/channels across reports; "Get Contact Info" for outreach; share with team.
  - Projects (`/product/projects`): folder reports ("New" → name + optional description + color).

## Data Fields and Outputs

See `references/mcp-tools.md` for the MCP tool list and the page→tool map. See `references/data-fields.md`
for every page's exact columns, formats, real example values, and tooltip definitions — these describe
the data whether it arrives as MCP JSON or is read from the app.

Key metrics (all 0–100 Affinity scores estimate "% of the searched-for audience likely to use/visit"):
- **Affinity** — likelihood the audience uses/visits/searches a given property (0–100).
- **Audience Usage / US Avg Usage / Audience vs US Avg** (Platforms) — clickstream usage % for the audience vs US average, and the difference.
- **Volume / CPC** (Keywords) — monthly Google searches and avg Google Ads cost-per-click (MarketMuse).
- **Traffic / Domain Authority** (Websites) — est. monthly unique devices (Datos) and Moz DA.
- **SparkScore** (Social) — a social account's reach relative to its following.
- **Total Addressable Market** (Overview) — Estimated Audience Size, vs Prior Year, Est. Market Value, with a cited methodology.

## Buttons, Filters, Modals

See `references/buttons-and-filters.md` for every control: Chart Customizations menu, Add to List / Add To Graph, View History modal, Compare-Affinity date selector, Example Prompts modal, Rename Report / Create List / Create Project modals, Export options, and the account menu.

## Playwright Recipes (Fallback)

Use these only for the app-only features (Lists, Projects, Hidden Gems, Skills & Education, Import,
Take Action UI) or when the MCP is not yet connected. See `references/playwright-recipes.md` for
step-by-step recipes (read a full report, hover tooltips, export, capture charts, run a Take Action, build a list).

## Visual-Only Elements (⚠️ Playwright path only)

Irrelevant on the MCP path (values arrive typed in JSON). When using the Playwright fallback:
SparkToro puts most numeric values in the DOM (gender %, age %, salary %, platform usage %, affinity scores, the +/-% difference labels on platform bar charts — all readable in `browser_snapshot`). The genuinely visual-only elements are:
- **Sparkline charts** — "Volume History" column (Keywords/Bio Keywords) and similar mini-trend cells.
- **Bar/donut/line chart geometry** — the bars/arcs/lines themselves are `img`; rely on the DOM text labels beside them. For a clean visual, use `browser_take_screenshot`.
- **Platform/social/site favicon images** — `img` without useful alt; the linked name/URL is in the DOM.

## Plan Limits

Four plans (annual-billing monthly rate). Full table + inclusions in `references/data-fields.md`:

| Plan | Price | Reports/mo | Users | Notable gating |
|---|---|---|---|---|
| Free | $0 | 3 | 1 | self-created reports are **preview only** |
| Personal | $38/mo | 4 | 1 | All data types · MCP Access |
| Business | $112/mo | 25 | 10 | adds **Take Action** |
| Agency | $225/mo | 250 | 100 | adds **email-list Import** |

- **Reports**: on-page badge reads "SparkToro Free | Reports remaining until {date}: 3 of 3".
- **Free-plan data**: your own reports show preview data only; the 6 Help Hub example reports unlock as full reports ("Score! You unlocked a free, full report.") — use them to demo the complete dataset.
- **Take Action**: a Business+ feature, but Free accounts get a few trial credits shown as "You have N free Actions remaining"; generating spends one (opening the form does not).
- **Email Import**: Agency plan only (lower plans get test-mode validation).
- **MCP Access**: Personal plan and up.
- **Locations**: United States, United Kingdom, Canada (more "coming in 2027+", disabled).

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
