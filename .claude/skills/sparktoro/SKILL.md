---
name: sparktoro
description: When the user wants to research an online audience — what websites, podcasts, YouTube channels, subreddits, and social accounts they engage with; their search keywords and AI-prompt topics; their demographics; and their preferred social/search/AI platforms — using the authenticated SparkToro app. Use when the user mentions "SparkToro," "audience research," "audience intelligence," "where does my audience hang out," "what does my audience read/watch/listen to," "audience affinities," "audience demographics for personas," "find podcasts/YouTube channels/subreddits for an audience," "press & media outreach targets," "AI prompt topics," "search keywords my audience uses," or wants to turn audience data into marketing actions. All interactions use the authenticated app at https://sparktoro.com/product/ via Playwright MCP. Never use the public marketing pages for data.
metadata:
  version: 1.0.0
---

# SparkToro App

You are operating the authenticated **SparkToro** audience-research app. SparkToro reveals, for any describable audience, the websites/podcasts/YouTube/subreddits/social accounts they engage with, the keywords and AI prompts they search, their demographics, and their platform preferences — then turns that into marketing actions.

Data comes from three sources (cited in tooltips): **anonymized clickstream** (Datos' 10M+ worldwide device panel), **Google SERPs** (MarketMuse SERP data for keyword Volume/CPC), and **public social profiles**. Domain Authority is Moz's; TAM is built from external sources (e.g. LinkedIn Workforce Insights, Deloitte, IBISWorld), cited per report.

## Critical Constraints

- **URL boundary**: Stay within `https://sparktoro.com/product/`. App sections: `/product/audience/new`, `/product/lists`, `/product/projects`, `/product/hub`. Reports: `/product/report/{reportId}/{section}`. Account: `/account/*`, `/user/settings`. Never rely on the public marketing pages (`/product`, `/pricing`, `/api`) for audience data — they are sales pages.
- **Browser tool**: Use **Playwright MCP only** (`mcp__playwright__browser_*`). Do not use browsermcp.
- **Credentials**: Never enter credentials. The persistent profile at `.playwright-mcp/profile` (relative to the project root) maintains the session. If a page shows the login form (`/account/login`), stop and ask the user to log in — login is theirs to perform.
- **Report generation costs quota**: Creating a report decrements the plan's report quota (Free = 3 per period). Do NOT click "Create Report" unless the user explicitly asked to generate a new report. To explore the UI/data, use the always-free example reports in the Help Hub (see `references/site-map.md`).
- **Take Action costs credits**: Generating a Take Action result spends a free-action credit. Opening the action's input form does NOT spend a credit (confirmed: counter unchanged after opening). Only the final "Take Action" generation spends one. Don't generate unless asked.
- **Snapshot files**: Save snapshots with `filename=` when content will be cited later. Most chart values (gender %, age %, usage %, affinity scores) ARE present in the DOM accessibility tree — only sparklines and bar/donut geometry are visual-only (see Visual-Only Elements).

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

## Navigation Pattern

```
1. browser_navigate(url)   → some pages stream data; wait/poll if "Loading…" persists
2. browser_snapshot(filename=...) → save to working dir
3. Grep/Read saved file to get refs and values
4. browser_click / browser_hover / browser_select_option for filters, tooltips, dropdowns
5. browser_snapshot(filename=...) → save result
```

Tooltips (the ⓘ icon on every column header) carry SparkToro's exact metric definitions — `browser_hover` the icon, then snapshot; the text appears as a `tooltip "..."` node. See `references/data-fields.md` for the captured definitions.

## Modes of Operation

### Mode 1: Create an Audience Report (Audience Research)
`/product/audience/new`. Two modes via the Describe | Import toggle:
- **Describe**: natural-language box (max 500 chars) + Location dropdown (United States / United Kingdom / Canada) → "Create Report" (spends 1 report from quota).
- **Import**: upload a single-column CSV of 5,000–10,000 emails. **Agency plan only**; lower plans run in test mode (validates the file, no report).

### Mode 2: Read Demographics (personas)
`/product/report/{id}/demographics/*` + `/bio-keywords`. Geography, Gender & Age, Job & Salary, Skills & Education are chart pages (values in DOM); Bio/Profile Terms is a keyword table. "Export Demographic Data" on each.

### Mode 3: Platform Preferences (social/search/AI strategy)
`/product/report/{id}/{networks|ai|productivity|entertainment|lifestyle|finance|sports|ecommerce}`. Each shows a "{Audience} vs US Average" bar chart and a 3-column table: **Audience Usage · US Avg Usage · Audience vs US Avg**. "View History" per row opens a usage-over-time line chart. Chart Customizations + Add To Graph + Export .csv.

### Mode 4: Affinity Targets (websites, YouTube, podcasts, subreddits, social)
- Websites (`/websites`, `/websites-gems`, `/press`, `/websites-broad`): Affinity · Traffic · Domain Authority · Change in Affinity.
- YouTube (`/youtube`): Affinity · Subscribers · Avg # of Views · Last Video.
- Podcasts (`/podcasts`): Affinity · # of Episodes · Last Podcast.
- Social (`/social`, `/social-gems`): Affinity · SparkScore · Est. Social Followers.
- Reddit (`/reddit/subreddits`): Affinity · Members.
"Hidden Gems" = high-reach but lower-affinity (easier-to-win) targets; "Press & Media" = news outlets for PR.

### Mode 5: Search & AI Demand (SEO / AIO / content)
- Keywords (`/keywords`): Affinity · Volume · CPC · Volume History, with per-keyword search links across Google/LinkedIn/Reddit/etc.
- AI Prompt Topics (`/prompts`): Topic · Affinity · "Example Prompts" (modal of 5 real example prompts users type into ChatGPT/Google AI/Claude). Copy All / Export .csv.

### Mode 6: Turn Data into Actions (Take Action)
`/product/report/{id}/take-action`. 6 categories of AI-powered actions (Branding & Positioning, Content Creation, CRO, Social Media Marketing, PR & Media Outreach, Search Engine & AI Tool Visibility). Click an action → fill its input form → "Take Action" generates (spends 1 free-action credit). Favorite actions with the star icon. See `references/data-fields.md` for every action.

### Mode 7: Save & Organize (Lists, Projects)
- Lists (`/product/lists`): save websites/keywords/channels/etc. across reports; "Get Contact Info" for outreach; share with team. "Create List" → name → save.
- Projects (`/product/projects`): folder reports. "New" → name + optional description + color.

## Data Fields and Outputs

See `references/data-fields.md` for every page's exact columns, formats, real example values, and tooltip definitions.

Key metrics (all 0–100 Affinity scores estimate "% of the searched-for audience likely to use/visit"):
- **Affinity** — likelihood the audience uses/visits/searches a given property (0–100).
- **Audience Usage / US Avg Usage / Audience vs US Avg** (Platforms) — clickstream usage % for the audience vs US average, and the difference.
- **Volume / CPC** (Keywords) — monthly Google searches and avg Google Ads cost-per-click (MarketMuse).
- **Traffic / Domain Authority** (Websites) — est. monthly unique devices (Datos) and Moz DA.
- **SparkScore** (Social) — a social account's reach relative to its following.
- **Total Addressable Market** (Overview) — Estimated Audience Size, vs Prior Year, Est. Market Value, with a cited methodology.

## Buttons, Filters, Modals

See `references/buttons-and-filters.md` for every control: Chart Customizations menu, Add to List / Add To Graph, View History modal, Compare-Affinity date selector, Example Prompts modal, Rename Report / Create List / Create Project modals, Export options, and the account menu.

## Playwright Recipes

See `references/playwright-recipes.md` for step-by-step recipes (read a full report, hover tooltips, export, capture charts, run a Take Action, build a list).

## Visual-Only Elements (⚠️)

Unlike many dashboards, SparkToro puts most numeric values in the DOM (gender %, age %, salary %, platform usage %, affinity scores, the +/-% difference labels on platform bar charts — all readable in `browser_snapshot`). The genuinely visual-only elements are:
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
