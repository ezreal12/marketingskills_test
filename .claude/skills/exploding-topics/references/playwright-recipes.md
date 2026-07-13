# Exploding Topics Pro — Playwright MCP Recipes

All recipes use `mcp__playwright__browser_*` tools with persistent profile at `.playwright-mcp/profile` (relative to the project root).
Base URL: `https://ko.semrush.com/app/exploding-topics/pro/`

---

## Prerequisites

- Always use `browser_snapshot(filename=...)` when content will be cited later
- The Pro app runs in a cross-origin iframe — Playwright reads it transparently
- Viewport: 1920×1080 (set on first navigate if needed)
- Session is pre-authenticated via persistent profile — never enter credentials
- **Read via snapshot, not CSV.** File downloads are unreliable to re-read; narrow rows with UI filters first, then snapshot the visible table. CSV export is a fallback only.
- **Rule 5 hooks (mandatory).** As you go: append each snapshot's key rows to a session `raw/<source>/<date>/<page>.md`, and update a session `progress.md` at each step (`- [x] <target> — <status> — backup: <path> — YYYY-MM-DD HH:MM`). Failed/blocked pages go into the Rule 1 checklist.
- **🚨 Never fabricate or truncate a slug.** `/topic/`, `/startup/`, `/product/` URLs end in a random case-mixed suffix ET assigns on name collision (`reworkd-6Mc75dxn`, not `reworkd`). Two ways this breaks: (1) guessing the slug from the topic's display name, (2) extracting it from a saved snapshot with a lowercase-only regex (`[a-z0-9-]+`), which silently cuts the string at the first uppercase char. Both produce a URL that 404s identically to a genuinely wrong one. Fix: get the slug **only** from a real `href` — click the card, or grep raw files with `[A-Za-z0-9_-]+` (case-inclusive) and sanity-check the match isn't shorter than the visible link text. **A 404 is never proof the topic left ET's database** — re-open the live category/listing page and find the current link before recording anything as "removed" or "does not exist." Retrying the exact same fabricated URL is not a valid retry.

---

## Recipe 0: Full-Scan Protocol (breadth — snapshot-based, no CSV)

Drives SKILL.md Sections 1–4. Prevents "camping one zone."

```
1. Create a coverage matrix (one row per Trends Database category, 20 rows;
   columns: Pass A done? / Pass B done? / status). Save to session progress.md.
2. browser_navigate(.../pro/database) → browser_snapshot(filename="raw/db-landing.md")
   → confirm the category list (20 categories).
3. For EACH category, run BOTH passes:
   PASS A (avoidance recon):  Sort By = Growth · Growth = exploding · Volume = High+ · Type = brands
     a. click category card → apply the 4 filters (click combobox → snapshot open state → click option)
     b. browser_snapshot(filename="raw/<category>-passA.md")  ← reads the visible table (Volume/Growth/Type)
     c. paginate/scroll (click Next / scroll) → snapshot each page until the list ends
     d. append candidate rows to raw backup → mark Pass A ✅ in the matrix
   PASS B (opportunity hunt): Sort By = Discovered Date OR Lowest Volume · Growth = regular · Volume = Low · Type = non-brands
     e. re-apply filters → browser_snapshot(filename="raw/<category>-passB.md") → paginate → append → mark Pass B ✅
   f. On any failure (0 results / blocked / render fail) → log to Rule 1 checklist, keep status not-done.
4. Sweep Meta Trends across ALL sections (Recipe 9), feeding sub-trend chips into the candidate list.
5. DO NOT conclude until all 20 categories are ✅/skip-logged for BOTH passes.
6. Candidates → Depth Ladder (Recipe 0b) → scoring (opportunity-evaluation.md).
```

**Token control:** Pass A/B filters intentionally shrink the row count before you snapshot, so each snapshot is small. Read only Volume · Growth · Type at Sweep stage; defer other columns to Triage.

---

## Recipe 0b: Depth-Ladder Click Paths (depth — ration by stage)

```
Stage 0 Sweep     → Recipe 0 snapshots (rows only). Output: candidate list.
Stage 1 Triage    → open topic detail (Recipe 3). Read the 5 Key Indicators
                    (Growth/Speed/Seasonality/Volatility/Sentiment) + the 6th, Forecast
                    (kill any Declining) — see Recipe 3 note; screenshot for the
                    selected/highlighted values. Classify search intent from the keyword's
                    modifiers. Mechanical cut. Output: dozens.
Stage 2 Mid-dive  → on the survivors: (a) screenshot Channel Breakdown (§7 distribution),
                    (b) snapshot Related Trends panel (substitutes / adjacent niches),
                    (c) set Timeframe = 15 years (Recipe 3 step 3) to tell structural vs fad,
                    (d) quick price/competitor check. Output: ~10.
Stage 3 Deep-dive → full scoring + risk gates + demand cross-check (hand off to
                    customer-research / competitor-profiling; free WebSearch for G2 /
                    job postings / dark-funnel communities). Output: 3–5 ranked.
Log the in→out count of each stage to progress.md.
```

**5-indicator read (Stage 1):** the Key Indicators block shows Growth · Speed · Seasonality · Volatility · Sentiment. Text labels appear in the snapshot, but the SELECTED/emphasized value is visual-only → `browser_take_screenshot(filename="raw/screenshot-<slug>-indicators.png")` and read it from the image. Strongest entry = Exploding + Exponential + Positive + Low Volatility + Low Seasonality.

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
1. Click the topic card (preferred): browser_click(target=<topic link ref>)
   OR navigate directly — ONLY with a `<slug>` copied verbatim from a real href
   already in a snapshot/raw file (see Prerequisites — never guess or truncate it):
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
1. Click the company row (preferred): browser_click(target=<startup row ref>)
   OR navigate directly with a verbatim-copied `<slug>` only (slug rule: see Recipe 3 step 1 / Prerequisites):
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

## Recipe 7: Open Product Detail

```
1. Click the row (preferred): browser_click(target=<product row ref>)
   OR navigate directly with a verbatim-copied `<slug>` only (slug rule: see Recipe 3 step 1 / Prerequisites):
   browser_navigate(url="https://ko.semrush.com/app/exploding-topics/product/<slug>")
2. browser_snapshot(filename="snap-product-<slug>.md")
   → Key Metrics tab (default): Amazon metrics + Channel Breakdown (⚠️) + Key Indicators + Categories
```

**Out of scope — TikTok Insights ADD-ON tab:** the product-level "TikTok Insights ADD-ON" tab is a paid add-on ($59/mo) and is NOT used (see SKILL.md constraints). Do not click it — if unsubscribed it is paywalled and not executable. Physical Amazon products are also low-fit for a solo software builder; use this recipe only for the free Key Metrics tab when a product genuinely matters.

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
| **Guessing a `/topic\|startup\|product/<slug>` from its display name** | Slugs carry a random suffix — click the card, or copy the `href` verbatim from a saved snapshot |
| **Extracting slugs with a lowercase-only regex** (`[a-z0-9-]+`) | The random suffix is case-mixed — use `[A-Za-z0-9_-]+` or the match silently truncates |
| **Treating a repeated 404 as "topic removed from ET"** | Re-verify via the live category/listing page first — a 404 usually means the slug you built is wrong, not that the topic disappeared |
