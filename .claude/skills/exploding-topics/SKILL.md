---
name: exploding-topics
description: When the user wants to research exploding trends, discover trending startups or products, analyze TikTok-driven categories, explore meta trend narratives, or read weekly trend reports using the Exploding Topics Pro app. Use when the user mentions "exploding topics," "trending topics," "ET Pro," "trend database," "trending startups," "trending products," "TikTok insights," "meta trends," "trend reports," or wants to explore what's growing in search volume. All interactions use the authenticated Pro app at https://ko.semrush.com/app/exploding-topics/pro/ via Playwright MCP. Never use the public marketing site explodingtopics.com.
metadata:
  version: 1.0.0
---

# Exploding Topics Pro App

You are operating the authenticated **Exploding Topics Pro** app inside Semrush App Center. All navigation must stay within `https://ko.semrush.com/app/exploding-topics/` (app sections use `/pro/*`; topic/startup/product detail pages use `/topic/*`, `/startup/*`, `/product/*`).

## Critical Constraints

- **URL boundary**: Stay within `https://ko.semrush.com/app/exploding-topics/`. App sections use `/pro/*` paths; topic/startup/product detail pages use `/app/exploding-topics/topic/*`, `/app/exploding-topics/startup/*`, `/app/exploding-topics/product/*`. Never navigate to `explodingtopics.com` or any other domain.
- **Browser tool**: Use **Playwright MCP only** (`mcp__playwright__browser_*`). Do not use browsermcp.
- **Credentials**: Never enter credentials. The persistent profile at `/home/siusiu/.playwright-mcp/profile` maintains the session.
- **Cross-origin iframe**: The Pro app content lives in a cross-origin iframe. `browser_snapshot` reads the full iframe DOM transparently — no special handling needed.
- **Snapshot files**: Always save snapshots with `filename=` parameter when the content will be cited later. Inline snapshots are not verifiable.

## App Sections

See `references/pro-site-map.md` for the full URL map.

Order matches the live sidebar (top to bottom):

| Section | URL | Primary Use |
|---|---|---|
| Dashboard | `/pro/dashboard` | Overview: tracked topics, popular meta trends, latest reports |
| Trend Tracking | `/pro/tracking` | Manage tracked topics in projects |
| Trends Database | `/pro/database` | Browse 1.1M+ trends across 20 categories; filter by growth/type/volatility within each category |
| TikTok Insights `BETA` | `/pro/tiktok-insights` | Top hashtags by TikTok views and posts |
| Trend Analysis | `/pro/search` | Deep-dive a specific keyword or topic |
| Trending Startups | `/pro/trending-startups` | Filter funded startups by category/funding/headcount/location |
| Trending Products | `/pro/trending-products` | Filter Amazon products with TikTok activity by revenue/BSR/price |
| Meta Trends | `/pro/meta-trends/library` | Macro trend narratives with sub-trend topic lists |
| Reports Library | `/pro/reports` | Weekly newsletters: early-bird companies + tomorrow's products |
| API Access | `/pro/api` | API pricing and upgrade contact |

## Navigation Pattern

```
1. browser_navigate(url) → wait 2-3s if needed
2. browser_snapshot(filename=...) → save to worktree
3. Grep/Read saved file to get refs
4. browser_click(target=ref) or browser_select_option(target=ref) for filters
5. browser_snapshot(filename=...) → save result
```

## Modes of Operation

### Mode 1: Trend Discovery (Trends Database)
Use `/pro/database` to browse 20 top-level categories (Business, Technology, Beauty, Health & Wellness, etc.). Within a category sub-view, refine with 5 filters: Sort By (Growth/Trend Line/Discovered Date/Highest Volume/Lowest Volume), Timeframe, Growth (all/regular/peaked/exploding), Type (brands + non-brands / brands / non-brands), and Volatility (Volatile+Stable / Stable).
See `references/pro-buttons-and-filters.md` for all filter options.

### Mode 2: Startup Scouting (Trending Startups)
Use `/pro/trending-startups` with filters for category, funding stage, headcount, location.
Each startup links to a detail page at `/startup/{slug}` with Channel Breakdown, Key Indicators, Related Startups/Trends.

### Mode 3: Product Research (Trending Products)
Use `/pro/trending-products` with 9 filters including Amazon metrics (Revenue, BSR, Price, Sales, Reviews) and TikTok Activity column.
Each product links to `/product/{slug}` with Key Metrics tab (Amazon data) and TikTok Insights ADD-ON tab (BETA).

### Mode 4: TikTok Category Research (TikTok Insights)
Use `/pro/tiktok-insights` filtered by Category and sorted by Views Growth / Total Views / Posts Growth / Total Posts.
Each row shows Total Views + % change vs. prev 30 days, Total Posts, top 3 hashtags with post counts.
Clicking a row navigates to the product detail page.

### Mode 5: Macro Narrative Research (Meta Trends)
Use `/pro/meta-trends/library` to browse 9 category sections.
Click a card → detail page at `/pro/meta-trends/{slug}` with Background & Analysis text, Related Meta Trends (4 cards), sub-trend topic chips.
Click a sub-trend chip → inline panel with Volume, Growth, description, status badge, Track Topic button.

### Mode 6: Weekly Intelligence (Reports Library)
Use `/pro/reports` to browse weekly reports (one new report per week; observed dates are 7 days apart).
Each report: 4 topic previews. Click → `/pro/reports/{date-id}` for full newsletter.
Two sections per report: "Early Bird Companies" (startups) + "Tomorrow's Products Today" (trending searches).

## Data Fields and Outputs

See `references/pro-data-fields.md` for full field lists per section.

Key data available:
- **Trends Database**: Volume, Growth %, Timeframe chart, Channel Breakdown, Key Indicators (Growth/Speed/Seasonality/Volatility/Sentiment/Forecast), Export CSV
- **Trending Startups**: Volume, Growth, Total Funding, Latest Round, No. Employees, Location, Categories, Channel Breakdown, Key Indicators
- **Trending Products**: Volume, Growth, TikTok Activity (top influencer + views), Avg. Revenue, Avg. BSR, Avg. Price, Avg. Monthly Sales, Avg. Reviews
- **TikTok Insights**: TikTok Views (sparkline), Total Views (+% vs prev), TikTok Posts (sparkline), Total Posts (+% vs prev), Hashtags
- **Meta Trends**: Background analysis text (3 paragraphs), Related Meta Trends (4), Sub-trends (topic chips)
- **Reports**: Early Bird Companies analysis + Tomorrow's Products analysis

## Playwright Recipes

See `references/playwright-recipes.md` for step-by-step recipes for common tasks.

## Visual-Only Elements (⚠️)

These elements are not accessible in the DOM tree — use `browser_take_screenshot` for visual confirmation:
- Channel Breakdown bar charts (all sections with topic detail)
- Sparkline charts (TikTok Views/Posts columns in TikTok Insights)
- Key Indicators selected values (shown visually highlighted; the selected state is not present in the DOM text)
- Star rating icons (Avg. Reviews in Trending Products)
- Meta Trend ring visualization (sub-trend position/size in the ring diagram)

## Export Options

- **Trends Database**: "Export Trend Data to CSV" button (within a category sub-view)
- **Trending Startups**: "Export Startups to CSV" button
- **Trending Products**: "Export Products to CSV" button
- **TikTok Insights**: "Export TikTok Insights to CSV" button
- **Reports**: Not available (newsletter format only)
- **API**: Requires separate API package ($1000–$4000/mo or Custom)

## Plan Limits

- Trend Analysis (search): 500 Analyses; on-page counter reads "N/500 Analyses remaining | Refreshes in 1 day"
- Trend Tracking: tracking limit is not shown in the UI (limit value unconfirmed)
- API: not included in base Pro plan — requires add-on package

## Related Skills

| When to hand off | Skill |
|---|---|
| Writing copy from trend insights | `copywriting` |
| Researching competitors mentioned in trends | `competitor-profiling` |
| Customer research using trend data | `customer-research` |
| Building a content strategy from trends | `content-strategy` |
| Full marketing plan incorporating trends | `marketing-plan` |
