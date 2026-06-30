# Exploding Topics Pro — Playwright MCP Recipes

All recipes use `mcp__playwright__browser_*` tools with persistent profile at `/home/siusiu/.playwright-mcp/profile`.
Base URL: `https://ko.semrush.com/app/exploding-topics/pro/`

---

## Prerequisites

- Always use `browser_snapshot(filename=...)` when content will be cited later
- The Pro app runs in a cross-origin iframe — Playwright reads it transparently
- Viewport: 1920×1080 (set on first navigate if needed)
- Session is pre-authenticated via persistent profile — never enter credentials

---

## Recipe 1: Browse Trends Database by Category

```
1. browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/database")
2. browser_snapshot(filename="snap-db-landing.md")
   → Lists all categories with topic counts
3. Click a category card:
   browser_click(target=<ref of category link>)
4. browser_snapshot(filename="snap-db-category.md")
   → Shows topic cards for that category
5. To filter by Growth type:
   browser_click(target=<Growth filter ref>)
   browser_snapshot(filename="snap-db-growth-open.md")
   browser_click(target=<option ref, e.g. "exploding">)
   browser_snapshot(filename="snap-db-filtered.md")
```

**Key filter refs (Business category, verified):**
- Sort By: Growth · Trend Line · Discovered Date · Highest Volume · Lowest Volume
- Timeframe: snap-db-filters.md
- Growth (type): snap-db-filters2.md
- Volatility: snap-db-volatility-open.md

---

## Recipe 2: Search a Specific Topic (Trend Analysis)

```
1. browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/search")
2. browser_snapshot(filename="snap-search-landing.md")
   → Read usage counter ref (e.g. "499/500 Analyses remaining")
3. browser_click(target=<textbox ref>)
4. browser_type(text="<keyword>")
5. keyboard Enter (browser_press_key(key="Enter"))
   OR click the search button ref
6. Wait 3-5s for analysis to complete (3-step loading animation)
7. browser_snapshot(filename="snap-search-result.md")
   → Main topic card + Related Trends table
8. To change geo:
   browser_click(target=<Geo button ref>)
   browser_snapshot(filename="snap-search-geo-open.md")
   browser_click(target=<country ref>)
```

**Usage note:** Each search costs 1 of 500 Analyses. Counter reads "N/500 Analyses remaining | Refreshes in 1 day" (reset period as displayed on the page).

---

## Recipe 3: Open Topic Detail Page

```
1. From Trends Database or Search results, click a topic card:
   browser_click(target=<topic link ref>)
   OR
   browser_navigate(url="https://ko.semrush.com/app/exploding-topics/topic/<slug>")
2. browser_snapshot(filename="snap-topic-<slug>.md")
   → H1 title, Volume, Growth, Key Indicators, Channel Breakdown, Related Trends
3. To change timeframe:
   browser_click(target=<Timeframe button ref>)
   browser_click(target=<option ref, e.g. "1 year">)
4. To toggle Forecast:
   browser_click(target=<Forecast checkbox ref>)
5. To export:
   browser_click(target=<Export To CSV ref>)
6. To track:
   browser_click(target=<Track Topic ref>)
```

**Note:** Key Indicator selected values are not readable in the DOM accessibility tree — take screenshot for visual confirmation:
```
browser_take_screenshot(filename="screenshot-topic-<slug>.png")
```

---

## Recipe 4: Filter Trending Startups

```
1. browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/trending-startups")
2. browser_snapshot(filename="snap-startups-landing.md")
3. Apply category filter:
   browser_click(target=<category combobox ref>)
   browser_snapshot(filename="snap-startups-category-open.md")
   browser_click(target=<category option ref>)
4. Apply funding filter:
   browser_click(target=<TOTAL FUNDING combobox ref>)
   browser_click(target=<tier option ref>)
5. browser_snapshot(filename="snap-startups-filtered.md")
   → Table rows: Company Name · Growth · Volume · Total Funding · Latest Round · No. Employees · Categories
6. To load next page:
   browser_click(target=<Next button ref>)
   browser_snapshot(filename="snap-startups-page2.md")
```

**Available filters:** TIMEFRAME · category (24) · Growth · Volume · TOTAL FUNDING · LATEST ROUND · NO. EMPLOYEES · LOCATION

---

## Recipe 5: Open Startup Detail Page

```
1. From Trending Startups table, click a company row:
   browser_click(target=<startup row ref>)
   OR
   browser_navigate(url="https://ko.semrush.com/app/exploding-topics/startup/<slug>")
2. browser_snapshot(filename="snap-startup-<slug>.md")
   → Name (generic, not H1) · Founded Date · No. Employees · Total Funding · Latest Round · Location · Website · Social links
   → Volume · Growth · Channel Breakdown (⚠️) · Key Indicators · Categories · Related Startups · Related Trends
3. For Channel Breakdown visual:
   browser_take_screenshot(filename="screenshot-startup-<slug>.png")
```

---

## Recipe 6: Filter Trending Products

```
1. browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/trending-products")
2. browser_snapshot(filename="snap-products-landing.md")
3. Apply filters (9 available):
   Timeframe / Category / Growth / Volume / Revenue / BSR / Price / Sales / Reviews
   Each: browser_click(combobox ref) → browser_snapshot(open state) → browser_click(option ref)
4. browser_snapshot(filename="snap-products-filtered.md")
   → Table: Product Information · Growth · Volume · TikTok Activity · Avg. Revenue · Avg. BSR · Avg. Price · Avg. Sales · Avg. Reviews
```

**Reviews filter note:** Star icons are visual only. Options identifiable via URL slug: 4★(-4-stars-up), 3★(-3-stars-up), 2★(-2-stars-up), 1★(-1-star-up).

---

## Recipe 7: Open Product Detail + TikTok Tab

```
1. From Trending Products, click a row:
   browser_click(target=<product row ref>)
   OR
   browser_navigate(url="https://ko.semrush.com/app/exploding-topics/product/<slug>")
2. browser_snapshot(filename="snap-product-<slug>.md")
   → Key Metrics tab (default): Amazon metrics + Channel Breakdown (⚠️) + Key Indicators + Categories
3. Click TikTok Insights ADD-ON tab:
   browser_click(target=<TikTok Insights ADD-ON tab ref>)
4. browser_snapshot(filename="snap-product-<slug>-tiktok.md")
   → TikTok Overview: Total Posts · Total Views · Total Likes · Top Views · Top Likes (vs. Database Avg / Category Avg)
   → Top Recent Posts · Activity Over Time · Top Related Hashtags
5. To change TikTok Overview timeframe:
   browser_select_option(target=<combobox ref>, values=["Past Week"])
   OR leave as "Past Month" default
```

---

## Recipe 8: Research TikTok Hashtags

```
1. browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/tiktok-insights")
2. browser_snapshot(filename="snap-tiktok-landing.md")
3. Optional: search by hashtag:
   browser_click(target=<textbox ref>)
   browser_type(text="<hashtag without #>")
4. Apply Sort By filter:
   browser_click(target=<Sort By combobox>)
   browser_click(target=<Views Growth | Total Views | Posts Growth | Total Posts>)
5. Apply Category filter (18 options, same as Trending Products):
   browser_click(target=<Category combobox>)
   browser_click(target=<category option>)
6. browser_snapshot(filename="snap-tiktok-filtered.md")
   → Table: Topic · TikTok Views (sparkline ⚠️) · Total Views (+% vs prev) · TikTok Posts (sparkline ⚠️) · Total Posts (+% vs prev) · Hashtags
7. Click a row → navigates to /product/{slug} detail page (not a separate TikTok page)
```

---

## Recipe 9: Explore Meta Trends

```
1. browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/meta-trends/library")
2. browser_snapshot(filename="snap-meta-trends-library.md")
   → 9 category sections: Trending · Technology · Wellness · AI · Beauty · B2B · Food and Beverage · DTC · All Meta Trends
3. Click a meta trend card ("View Analysis"):
   browser_click(target=<card link ref>)
4. browser_snapshot(filename="snap-meta-trend-<slug>.md")
   → Ring visualization (Inner Ring / Outer Ring labels + visual layout ⚠️)
   → Background & Analysis text (3 paragraphs, "Read More" to expand)
   → Related Meta Trends (4 cards)
   → Sub-trend topic chips (2 columns)
5. Click a sub-trend chip to open inline panel:
   browser_click(target=<chip ref>)
   browser_snapshot(filename="snap-meta-trend-<slug>-subtopic.md")
   → Inline panel: topic name · Volume · Growth · description · status badge · Track Topic button
6. To expand full analysis text:
   browser_click(target=<Read More ref>)
   browser_snapshot(filename="snap-meta-trend-<slug>-expanded.md")
```

---

## Recipe 10: Read a Report

```
1. browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/reports")
2. browser_snapshot(filename="snap-reports.md")
   → List of weekly reports with dates and 4 topic previews each
3. Click a "Read Report" link:
   browser_click(target=<Read Report link ref>)
   OR
   browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/reports/<date-id>")
4. browser_snapshot(filename="snap-report-<date>.md")
   → Sections: Early Bird Companies (startups) · Tomorrow's Products Today (search trends)
   → Each entry: H2 name + analysis text + external source links
```

---

## Recipe 11: Check API Pricing

```
1. browser_navigate(url="https://ko.semrush.com/app/exploding-topics/pro/api")
2. browser_snapshot(filename="snap-api.md")
   → 4 pricing tiers: 1K ($1000/mo) · 5K ($2000/mo) · 25K ($4000/mo) · CUSTOM
   → "Add Package" buttons and "Request Pricing" for CUSTOM
```

---

## Common Pitfalls

| Pitfall | Correct Approach |
|---|---|
| Inline snapshot for cited content | Always use `browser_snapshot(filename=...)` |
| Assuming channel names from DOM | Channel breakdown bars are img elements — take screenshot for visual confirmation |
| Assuming Key Indicator selected values | Selected state is visual only — take screenshot |
| Navigating away from `exploding-topics/` | Stay within `https://ko.semrush.com/app/exploding-topics/`; topic/startup/product detail pages use `/topic/*`, `/startup/*`, `/product/*` outside `/pro/` |
| Expecting star count in DOM | Reviews star icons are img elements — read count from text node (e.g., "4.5/5") |
| Entering credentials | Never needed — persistent profile handles auth |
| Using browsermcp | Playwright MCP only (`mcp__playwright__browser_*`) |
| Off-by-one in filter snapshots | Click filter → snapshot captures NEXT open state; take snapshot AFTER clicking |
