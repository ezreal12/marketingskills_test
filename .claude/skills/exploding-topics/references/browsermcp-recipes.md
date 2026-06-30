# Exploding Topics — browsermcp Step-by-Step Recipes
# Captured: 2026-06-30

All recipes use browsermcp MCP tools:
- `browser_navigate(url)` — navigate to a URL
- `browser_snapshot()` — capture the full page accessibility tree
- `browser_click(element, ref)` — click a UI element
- `browser_type(ref, text)` — type into an input field
- `browser_wait(ms)` — wait for page load
- `browser_scroll(direction, amount)` — scroll the page

---

## Recipe 1: Browse Trending Topics by Category

**Goal:** Find trending topics in a specific category with filters applied.

**Strategy:** Use URL parameters instead of clicking dropdowns (dropdown clicks can time out).

```
Step 1: Navigate directly to category URL
  browser_navigate("https://explodingtopics.com/{category}-topics")
  e.g., https://explodingtopics.com/ai-topics
       https://explodingtopics.com/technology-topics
       https://explodingtopics.com/health-topics

Step 2: Capture initial snapshot
  browser_snapshot()
  → Captures first 25 topic cards with: Name, Volume, Growth %, Description

Step 3: Note which results are "Members Only"
  → Free users see ~5 topics per page before paywall overlays appear
  → "Members Only" cards link to /pricing — skip these entries

Step 4: Scroll and capture more results
  → Look for pagination at bottom: links to /topics?page=2, /topics?page=3
  browser_navigate("https://explodingtopics.com/topics?page=2")
  browser_snapshot()

Step 5: For each visible topic card, extract:
  - Topic name
  - Volume (e.g., "12.1K")
  - Growth % (e.g., "+230%")
  - Description (1-2 sentences)
  - URL slug (from link href)
```

**Output:** Table of trending topics with Volume, Growth %, Description.

---

## Recipe 2: Look Up a Specific Topic

**Goal:** Get detailed trend data for a specific keyword/topic.

```
Step 1: Construct the URL
  Slug rules:
  - Lowercase, spaces → hyphens
  - Apostrophes dropped: "lion's mane" → "lions-mane"
  - Some topics have unique ID suffix: "/topic/retatrutide-8cpJpWHN"
  - If unsure, search first (Recipe 1, step search variant)

Step 2: Navigate to topic page
  browser_navigate("https://explodingtopics.com/topic/{slug}")
  e.g., https://explodingtopics.com/topic/claude-ai
        https://explodingtopics.com/topic/lions-mane-supplement

Step 3: Capture full snapshot
  browser_snapshot()
  → Captures: Volume, Growth %, Discovery date, Description, Categories, Related Topics

Step 4: Extract free-tier data from snapshot:
  - Volume: look for "X Volume" text
  - Growth: look for "+X% Growth" text
  - Discovery: look for "was discovered on [date]" paragraph
  - Categories: tag links in Categories section
  - Related Topics: list with growth %

Step 5: Check Key Indicators section
  → Free: all option labels visible (Exploding/Regular/Peaked, etc.)
  → Pro: actual selected value revealed
  → Document: "Key Indicators visible but values locked (Pro required)"

Step 6: Check Channel Breakdown section
  → Free: section header visible, content locked
  → Document: "Channel Breakdown locked (Pro required)"

Step 7: Note time period
  → Default is "2 years" — annotate all growth figures with "(2yr)"
  → Can change to 1yr or 5yr to see different growth windows

Step 8: Click "View more related topics" if visible
  browser_click("View more related topics link", ref)
  → Expands related topics list
```

**Output:** Topic detail report with all accessible data, noting Pro-locked items.

---

## Recipe 3: Find Trending Startups

**Goal:** Discover trending startups in a category or location.

```
Step 1: Navigate to startups page
  browser_navigate("https://explodingtopics.com/startups")
  OR for category: https://explodingtopics.com/startups/{category}
  e.g., /startups/finance
        /startups/health
        /startups/gaming

Step 2: Capture snapshot
  browser_snapshot()
  → Gets first 25 startups ranked by growth

Step 3: For each startup card, extract (free data):
  - Rank (#1, #2, etc.)
  - Name
  - Growth badge (Exploding / Regular / Peaked)
  - Description (may be truncated — note "Read More" button available)
  - Location
  - Founded Date
  - Growth % over 2 years
  - Search Volume/mo
  - Categories

Step 4: Note Pro-locked fields
  → Total Funding, Latest Round, 12 Month Forecast — all locked
  → Document these as "Pro required"

Step 5: Scroll to get more startups
  → Pagination buttons at bottom: "1", "2", "Next page"
  → "Showing 1-25 of NNNN Results" shows total count
  browser_navigate("https://explodingtopics.com/startups?page=2")
  [Note: URL parameter may vary — check pagination link hrefs]

Step 6: For city-based research
  → Location values are linked: click city name or navigate directly
  browser_navigate("https://explodingtopics.com/startups/location/san-francisco")
  browser_navigate("https://explodingtopics.com/startups/location/london")
  browser_navigate("https://explodingtopics.com/startups/location/berlin")
```

**Output:** Startup discovery report with free-tier data, noting Pro data gaps.

---

## Recipe 4: Keyword + SEO Research Using Free Tools

**Goal:** Run keyword research or competitor analysis without a Pro subscription.

```
Step 1: Navigate to tools hub
  browser_navigate("https://explodingtopics.com/tools")
  browser_snapshot()
  → Get full tool list organized by category

Step 2: Choose appropriate tool
  → For keywords: /tools/keyword-research or /tools/keyword-generator
  → For competitors: /tools/competitor-analysis
  → For AI visibility: /tools/ai-visibility-checker
  → For site traffic: /tools/website-traffic-checker
  → For backlinks: /tools/backlink-checker

Step 3: Navigate to specific tool
  browser_navigate("https://explodingtopics.com/tools/keyword-research")
  browser_snapshot()
  → Identifies input field ref

Step 4: Enter query
  browser_type(ref_of_input, "your keyword or domain")

Step 5: Submit and capture results
  browser_click("Search/Analyze button", ref)
  browser_wait(3000)
  browser_snapshot()
  → Capture output columns and data

Step 6: Note free limits
  → Most tools powered by Semrush, free tier has result limits
  → Document which results are locked vs. visible
```

**Output:** Keyword data table or competitor analysis summary.

---

## Recipe 5: Find Trending Products (E-commerce Research)

**Goal:** Identify trending physical products for e-commerce or dropshipping (Pro required for full data).

```
Step 1: Navigate to topics DB with "Products" type filter
  browser_navigate("https://explodingtopics.com/topic")
  → Standard snapshot to verify loaded

Step 2: Use URL with Products filter (direct navigation preferred over clicks)
  → Attempt: browser_navigate with category + products combination
  → The "Type" filter switches between Topics and Products

Step 3: For specific category product research, use category pages
  browser_navigate("https://explodingtopics.com/beauty-topics")
  browser_navigate("https://explodingtopics.com/fitness-topics")
  browser_snapshot()

Step 4: For individual product detail
  browser_navigate("https://explodingtopics.com/topic/{product-slug}")
  → Same structure as topic pages
  → Products (vs. topics) will show Amazon data fields (Pro)

Step 5: Note Trending Products feature gate
  → Full Trending Products dashboard (3.5K+ products with Amazon data) is Pro-only
  → Feature page: /feature/trending-products
  → Provides: growth rate, search volume, avg Amazon revenue, BSR, price, monthly sales, reviews, top brands
  → Filter: 18 categories, price range, monthly sales, review ratings, growth status
```

**Output:** Product trend list with growth signals; note any Amazon data requires Pro.

---

## Recipe 6: Research a Meta Trend (Pro)

**Goal:** Understand a macro trend and its sub-trends (requires Pro access).

```
Step 1: Navigate to Meta Trends (Pro-only dashboard)
  → Accessible after login at the Pro platform
  → Marketing page: https://explodingtopics.com/feature/meta-trends

Step 2: Browse by category
  → Categories: AI, Wellness, Technology, Beauty, DTC, and more

Step 3: Click into a meta trend of interest
  → Opens detail view with:
    - Background & Analysis (expert-written)
    - Visualization of related micro trends
    - Related macro trends

Step 4: Explore sub-trends
  → Each micro trend links to its own topic detail page
  → Document: meta trend name, sub-trend names, growth signals
```

**Pro requirement note:** Log in first via https://www.semrush.com/login/ before accessing Pro features.

---

## Recipe 7: API Integration Workflow (Pro Business)

**Goal:** Pull trend data programmatically into workflows or dashboards.

```
Step 1: Navigate to API docs
  browser_navigate("https://api.explodingtopics.com/docs/")
  → Documentation for all available endpoints

Step 2: Available endpoint categories:
  - Trends Database (1.1M+ topics)
  - Trending Products
  - Trending Startups
  - Meta Trends
  → All return structured JSON

Step 3: Common integration patterns:
  - Zapier: no-code automation trigger on new trending topics
  - Make.com: workflow automation
  - n8n: self-hosted automation
  - Google Sheets: via API connector
  - Airtable: API integration
  - Slack: webhook notifications on trending signals
  - Postman: API testing and custom dashboards

Step 4: API tiers:
  - 1,000 req/mo: $1,000/mo (add-on to Business plan)
  - 5,000 req/mo: $2,000/mo
  - 25,000 req/mo: $4,000/mo
  - Rate limit: 60 requests/minute

Step 5: NOT available via API:
  - Custom geo-based data lookups
  - Custom keyword-specific trend analysis
  → For these: use the in-app Trend Analysis feature
```

---

## Common browsermcp Gotchas

1. **Button click timeouts**: On ET, many filter buttons trigger JS-heavy dropdowns that cause WebSocket timeouts. **Workaround**: Navigate directly to category URLs instead of clicking filters.

2. **Ref changes on new page loads**: After every navigation, refs (s1e99, etc.) reset. Always take a fresh `browser_snapshot()` before clicking.

3. **Members Only overlays**: Free users see paywall cards embedded in results. In snapshots, these appear as links to `/pricing`. Skip them and note the paywall gate.

4. **Pagination URLs**: For topics pagination, use `/topics?page=N` (plural). Category pages may also paginate similarly.

5. **Topic slug construction**: Most slugs = lowercase hyphenated. But some topics have unique IDs appended (e.g., `/topic/glass-air-fryer-CYRiMQLG`). If direct URL fails, search via the topics page first.

6. **Pro content**: Even with snapshot, Pro-locked sections show structure but not content values (e.g., Key Indicators shows all options but not which is selected).
