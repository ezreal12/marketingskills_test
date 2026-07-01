# Exploding Topics Pro — Data Fields

All data captured from live Pro app via Playwright MCP on 2026-06-30.
Example values are real data from the Pro app — not invented.

---

## Dashboard (/pro/dashboard)

### Recommended Trends (section 1)
| Field | Format | Example |
|---|---|---|
| Topic name | text | "Spinner suitcase" |
| Volume | number with K/M suffix | 1.3K |
| Growth | percentage | +3900% |
| Action | "+ Track Topic" button | — |

Controls: "Categories" dropdown (88 options — see `pro-buttons-and-filters.md`), "Browse Trends Database" link, Previous/Next pagination.

### Topics You're Currently Tracking (section 2)
| Element | Detail |
|---|---|
| "All projects" dropdown | Switch which tracked project is displayed |
| "View All Projects" link | → `/pro/tracking` |
| Empty state title | "Add Topics To Your Project" |
| Empty state description | "Use our growing Trends Database of 1.1M+ topics to easily find emerging trends in dozens of different industries." |
| Empty state button | "Find Trends To Track" |

### Trending Products (section 3)
| Field | Format | Example |
|---|---|---|
| Product name | text | "AI dishwasher" |
| Avg. Revenue | dollar with K suffix | $55.5k |
| Growth | percentage | +8100% |
| Action | "+ Track Topic" button | — |

### TikTok Insights preview (section 4)
| Column | Format | Example |
|---|---|---|
| Topic | text + description | "Beef tallow balm" |
| TikTok Views | "Past 12 months" label (sparkline visual only — ⚠️) | — |
| Total Views | number with M suffix + "Past 30 days" + "+X% vs. prev 30 days" | 8.7M (+17.8K%) |
| TikTok Posts | "Past 12 months" label (sparkline visual only — ⚠️) | — |
| Total Posts | number + "Past 30 days" + "+X% vs. prev 30 days" | 19 (+50%) |

### Trending Startups (section 5)
| Field | Format | Example |
|---|---|---|
| Startup name | text | "Partiful" |
| Funding | dollar amount or status text | $20M / Bootstrapped / Unknown |
| Growth | percentage | +99X+ |
| Action | "+ Track Topic" button | — |

### Latest Trend Reports (section 6)
| Field | Format | Example |
|---|---|---|
| Date | "DD Mon YYYY" | "23 Jun 2026" |
| Topic previews | 4 topic names + images | Path Robotics, Joyburst, … |
| Action | "Read Report" link → `/pro/reports/{date-id}` | — |

### Popular Meta Trends (section 7)
| Field | Format | Example |
|---|---|---|
| Meta trend name | text link → `/pro/meta-trends/{slug}` | "Holiday Tech Gifts" |
| Action | "View All Meta Trends" link → `/pro/meta-trends/library` | — |

Note: the Dashboard widgets §3 (Trending Products), §4 (TikTok Insights), §5 (Trending Startups) each also carry a "View All …" link to their full section.

---

## Trends Database (/pro/database)

### Category browser (landing)
| Field | Format | Example |
|---|---|---|
| Category name | text | "Business" |
| Topic count | integer with comma | 379,531 |

**Available categories (20 top-level):**
Business · Technology · Beauty · Health & Wellness · Home · Entertainment · Fashion · Finance · Food & Beverage · Industry · Lifestyle & Culture · Retail · Productivity · Supply Chain & Logistics · Marketing · Cybersecurity · Human Resources · Legal · Real Estate · Workplace

### Topic card (category view)
| Field | Format | Example |
|---|---|---|
| Topic name | text | "Claude ai" |
| Volume | number with K/M suffix | 45.5M |
| Growth | percentage | +99X+ |
| Trend chart | sparkline visual (⚠️ visual only) | — |
| Description | short text | — |
| Action | "Track Topic" button | — |

### Sortable columns (category view)
Sort By options: Growth · Trend Line · Discovered Date · Highest Volume · Lowest Volume

---

## Trend Analysis (/pro/search)

### Input
| Field | Type | Notes |
|---|---|---|
| Topic | text input | "Search for any topic" |
| Geo | dropdown | 44 options total (Worldwide + 43 countries) |
| Usage counter | read-only | "499/500 Analyses remaining | Refreshes in 1 day" |

### Geo filter options (44)
Worldwide · United States · Argentina · Australia · Austria · Brazil · Canada · China · Colombia · Czech Republic · Denmark · Ecuador · Finland · France · Germany · India · Indonesia · Italy · Japan · Mexico · Netherlands · New Zealand · Norway · Paraguay · Peru · Philippines · Poland · Portugal · Qatar · Romania · Russian Federation · Saudi Arabia · Singapore · Slovenia · South Africa · Spain · Sweden · Thailand · Turkey · Ukraine · United Arab Emirates · United Kingdom · Uruguay · Venezuela

### Main topic card (search result)
| Field | Format | Example (matcha) |
|---|---|---|
| Topic name | text | "Matcha" |
| Volume | number with K/M suffix | 4.09M |
| Growth | percentage | +324% |
| Status badge | growth-status badge (⚠️ only "exploding" observed; full value set not confirmed) | "exploding" |
| Timeframe | dropdown button | "5 years" |
| Channel Breakdown | 8-channel bar chart (⚠️ visual only) | — |
| Action | "Track Topic" button | — |

### Related Trends table (search result)
| Column | Format | Example |
|---|---|---|
| Topic | text | "matcha near me" |
| Growth (1 Year) | percentage (sortable) | +49% |
| Volume (1 Month) | number (sortable) | 2.24M |
| Track | "TRACK TOPIC ▼" dropdown button | — |

---

## Topic Detail (/topic/{slug})

### Header
| Field | Format | Example (Claude ai) |
|---|---|---|
| Topic name | H1 heading text | "Claude ai" |
| Volume | number with K/M suffix | 45.5M |
| Growth | percentage | +99X+ |
| Timeframe | dropdown button | "5 years" |
| Forecast | checkbox (checked = ON) | ON |

### Key Indicators (6 indicators — selected value is visual only — ⚠️)
| Indicator | Possible Values |
|---|---|
| Growth | Exploding · Regular · Peaked |
| Speed | Exponential · Constant · Stationary |
| Seasonality | High · Medium · Low |
| Volatility | High · Average · Low |
| Sentiment | Positive · Neutral · Negative |
| Forecast | Growing · Stationary · Declining |

### Channel Breakdown
8 channels: LinkedIn · TikTok · YouTube · Instagram · X(Twitter) · Facebook · Reddit · Pinterest
(⚠️ channel names and bar values are visual only — DOM contains img elements without alt text)

### Related Trends table
| Column | Format | Example |
|---|---|---|
| Related topic | text link → `/pro/search?query={term}&geo=ALL` | "claude ai login" |
| Growth | percentage | +1011% |

Pagination: "Page X of Y" + "Next" (e.g. Claude ai = Page 1 of 21, 14 cards per page).

Note: the topic detail also has an "About The Topic" description paragraph above the Channel Breakdown.

---

## Trend Tracking (/pro/tracking)

### Project list
| Field | Format | Example |
|---|---|---|
| Project name | editable text | "Initial Project" |
| Topic count | "No topics tracked" / count | — |
| Action | "Add Topics" button | — |

### Project detail — topic table (columns from skeleton UI)
| Column | Notes |
|---|---|
| Topic | topic name |
| Growth (5 Year) | percentage |
| Volume (1 Month) | number |
| Track Topic | remove/manage button |

Note: No tracked topics in this account — column headers confirmed from loading skeleton screenshot; actual data rows not captured.

---

## Trending Startups (/pro/trending-startups)

### Table columns
| Column | Format | Example |
|---|---|---|
| Company Name | text + logo | "abacus ai" |
| Growth | percentage | +99X+ |
| Volume | number with K suffix | 246K |
| Total Funding | dollar amount or status | $90.3M / Bootstrapped / Undisclosed |
| Latest Round | funding stage text | Series C / Bootstrapped / Seed |
| No. Employees | range text | "101-250" |
| Categories | space-separated category tags | "Business Technology Software" |

### Startup detail fields
| Field | Format | Example (rē•spin by Halle Berry) |
|---|---|---|
| Startup name | generic text (no H1) | "rē•spin by Halle Berry" |
| Description | paragraph | — |
| Founded Date | date or "—" | — |
| No. Employees | range | 1-10 |
| Total Funding | dollar amount or status | Bootstrapped |
| Latest Round | stage | Bootstrapped |
| Location | text or "—" | — |
| Website | link | re-spin.com |
| Social Platforms | icon links | Facebook · Twitter |
| Volume | number | 70 |
| Growth | percentage | +99X+ |
| Channel Breakdown | 8-channel bar chart (⚠️ visual only) | — |
| Key Indicators | 6 indicators (same as Topic Detail) | — |
| Categories | category links | Health & Wellness · Fitness & Exercise · Mental Health |
| Related Startups | 4 cards: name + description + Growth% | Evernow +200% · Elektra Health +422% |
| Related Trends | topic links + Growth% (paginated: "Page X of Y") | berry reviews +136% (e.g. Page 1 of 1) |

---

## Trending Products (/pro/trending-products)

### Table columns
| Column | Format | Sortable | Example |
|---|---|---|---|
| Product Information | text + image | — | "Wolverine peptide" |
| Growth | percentage | yes | +99X+ |
| Volume | number with K suffix | yes | 49.5K |
| TikTok Activity | "influencer_name view_count" | — | "Kelly Murphy 2m" |
| Avg. Revenue | dollar amount | yes | $541,289.69 |
| Avg. BSR | integer | yes | 183,314 |
| Avg. Price | dollar amount | yes | $34.17 |
| Avg. Sales | integer | yes | 14,199 |
| Avg. Reviews | "X.X/5 (N)" | yes | 4.5/5 (12,753) |

### Product detail fields

**Amazon metrics card:**
| Field | Format | Example (Wolverine peptide) |
|---|---|---|
| Product name | generic text (no H1) | "Wolverine peptide" |
| Description | paragraph | — |
| Avg. Revenue | dollar amount | $541,289.69 |
| Avg. BSR | integer | 183,314 |
| Avg. Price | dollar amount | $34.17 |
| Avg. Monthly Sales | integer | 14,199 |
| Avg. Reviews | "X.X/5 (N)" + star icons (⚠️ visual) | 4.5/5 (12,753) |

**Trend chart:**
| Field | Format | Example |
|---|---|---|
| Volume | number with K suffix | 49.5K |
| Growth | percentage | +99X+ |
| Timeframe | button | 5 years |
| Forecast | checkbox | ON |

> **⛔ OUT OF SCOPE — the three "TikTok Insights ADD-ON tab" blocks below.** This is a paid add-on ($59/mo) and is NOT used (see SKILL.md constraints). Recorded for reference completeness — do not click the tab or operate it. (The free standalone `/pro/tiktok-insights` section further below IS in scope.)

**TikTok Insights ADD-ON tab — BETA banner:**
"TikTok Insights is currently in beta — features may evolve as we improve the experience."

**TikTok Insights ADD-ON tab — Overview:**
| Metric | Format | Example (Past Month, Wolverine peptide) |
|---|---|---|
| Total Posts | integer + Database Avg + Category Avg | 46 / 242.3k / 29.3k |
| Total Views | number with M/B suffix + averages | 2m / 36.1b / 4.1b |
| Total Likes | number + averages | 9.5k / 1.2b / 136.7m |
| Top Views | number + averages | 200.4k / 2.7m / 2m |
| Top Likes | number + averages | 4.1k / 156.2k / 111k |

**TikTok Insights ADD-ON tab — Top Recent Posts** (video thumbnail grid with Previous/Next pagination):
| Field | Format | Example |
|---|---|---|
| Creator name | text | "Kelly Murphy" |
| Views | integer | 200.4k |
| Link | TikTok URL | — |

---

## TikTok Insights (/pro/tiktok-insights)

### Table columns
| Column | Format | Example (Beef tallow balm) |
|---|---|---|
| Topic | text + description + image | "Beef tallow balm" |
| TikTok Views | 12-month sparkline (⚠️ visual only) | — |
| Total Views | "NM Past 30 days +X% vs. prev 30 days" | 8.7M (+17.8K%) |
| TikTok Posts | 12-month sparkline (⚠️ visual only) | — |
| Total Posts | "N Past 30 days +X% vs. prev 30 days" | 19 (+50%) |
| Hashtags | top 3: "#tag(count) …" | #beeftallow(409) #skincare(206) #tallowbalm(178) |

---

## Meta Trends (/pro/meta-trends/library)

### Meta trend card
| Field | Format | Example |
|---|---|---|
| Card title | heading[level=5] | "Holiday Tech Gifts" |
| Description | paragraph × up to 3 | — |
| Action | "View Analysis" link → `/pro/meta-trends/{slug}` | — |

### Meta trend detail fields
| Field | Format | Example (Holiday Tech Gifts) |
|---|---|---|
| Ring visualization | Inner Ring + Outer Ring labels + img (⚠️ visual layout) | — |
| Background & Analysis | paragraph × 3 (expandable via "Read More") | — |
| Related Meta Trends | 4 cards: name + "View Trend" link | AI in Education · Men's Essentials |
| Sub-trend chips | topic name buttons (2 columns) | AI Shoes · AI Pet camera · 5.4 Earphones |

### Sub-trend inline panel (after clicking chip)
| Field | Format | Example (AI Shoes) |
|---|---|---|
| Topic name | generic text | "AI Shoes" |
| Volume | number with K suffix | 4.4K |
| Growth | percentage | +99X+ |
| Description | paragraph | — |
| Status badge | growth-status badge (⚠️ only "exploding" observed; full value set not confirmed) | "exploding" |
| Action | "Track Topic" button | — |

---

## Reports Library (/pro/reports)

### Report card
| Field | Format | Example |
|---|---|---|
| Date | "DD Mon YYYY" | "23 Jun 2026" |
| Topic previews | 4 × (img + topic name) | Path Robotics · Joyburst · … |
| Action | "Read Report" → `/pro/reports/{date-id}` | — |

### Report detail structure
| Section | Content |
|---|---|
| Breadcrumb | Reports Library / {date} |
| Date header | "DD Mon YYYY" |
| Intro | Greeting + table of contents summary |
| Early Bird Companies | H2 per startup: "{name} (website, search trend)" + analysis paragraphs + external source links |
| Tomorrow's Products Today | H2 per trend: "{trend name} (search trend)" + analysis paragraphs + external source links |

**Example entries from 23 Jun 2026 report:**
- Early Bird Companies: Path Robotics · Joyburst · Firestorm Labs · Hypershell
- Tomorrow's Products Today: Nitric Oxide Gummies · Synthetic Data · Burnout Recovery · Portable Sauna

---

## API Access (/pro/api)

> **⛔ OUT OF SCOPE.** This skill uses Playwright MCP only and does not use the ET API. The pricing below is recorded for reference completeness — do not act on it or drive an upgrade flow.

### Pricing tiers
| Tier | Price | Type | Includes |
|---|---|---|---|
| 1K REQUESTS | $1000/mo | Internal Use Only | 1,000 API requests per month · All API endpoints |
| 5K REQUESTS | $2000/mo | Internal Use Only | 5,000 API requests per month · All API endpoints |
| 25K REQUESTS | $4000/mo | Internal Use Only | 25,000 API requests per month · All API endpoints |
| CUSTOM | Contact Us | Commercial Use | Custom package |

**Upgrade contact:** app-center@semrush.com (email link on the page). Upgrade message: "Access our growing index of exclusive trends, proprietary metrics, and more."

Note: API endpoint documentation is not accessible without a subscription (not captured).
