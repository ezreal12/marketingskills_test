# Exploding Topics Pro — Buttons and Filters

All data captured from live Pro app via Playwright MCP on 2026-06-30.

---

## Trends Database (/pro/database)

### Landing Page Elements
| Element | Function |
|---|---|
| "Search Trends Database" textbox | Search across all categories |
| Category cards (20 categories) | Click to enter category sub-view |

### Category Sub-View (URL pattern: /app/exploding-topics/{category}-topics — e.g. /app/exploding-topics/business-topics)

#### Action Buttons
| Button | Function |
|---|---|
| Export Trend Data to CSV | Download filtered results |

#### Filters (5 total — confirmed from Business Topics sub-view)

| Filter | Default | Options |
|---|---|---|
| Sort By | Growth | Growth · Trend Line · Discovered Date · Highest Volume · Lowest Volume |
| Timeframe | 5 years | Future Forecast: 1yr / Past: 3mo · 6mo · 1yr · 2yr · 5yr · 10yr · 15yr |
| Growth | all | all · regular · peaked · exploding |
| Type | brands + non-brands | brands + non-brands · brands · non-brands |
| Volatility | Volatile + Stable | Volatile + Stable · Stable |

---

## Trend Analysis (/pro/search)

### Inputs
| Element | Function |
|---|---|
| Keyword textbox | Enter search term |
| Geo dropdown | Select country/region |

### Action Buttons
| Button | Function |
|---|---|
| Track Topic | Add the main result topic to Trend Tracking |
| Export Related Trends Data | Export the Related Trends table (in the Related Trends section) |

Note: the `/pro/search` result has no standalone "Export To CSV" on the main card — only "Track Topic". The only export here is "Export Related Trends Data".

---

## Topic Detail (/topic/{slug})

### Header Buttons
| Button | Function |
|---|---|
| Export To CSV | Download topic data |
| Startup Details | Link → `/app/exploding-topics/startup/{slug}` (⚠️ observed on one topic; not confirmed whether it appears on all topics) |
| Track Topic | Add to tracking |

### Chart Controls
| Control | Options |
|---|---|
| Timeframe dropdown | "5 years" (default) — ⚠️ full option list not captured for this page |
| Forecast toggle | ON/OFF checkbox (default ON) |

### Key Indicators (read-only labels, values are visual — ⚠️)
| Indicator | Possible Values |
|---|---|
| Growth | Exploding · Regular · Peaked |
| Speed | Exponential · Constant · Stationary |
| Seasonality | High · Medium · Low |
| Volatility | High · Average · Low |
| Sentiment | Positive · Neutral · Negative |
| Forecast | Growing · Stationary · Declining |

---

## Trend Tracking (/pro/tracking)

### Action Buttons
| Button | Function |
|---|---|
| Create New Project | Open "Create New Project" modal (enter name → "Create" button) |
| Export Projects To CSV | Download all projects |
| (Project cards) | Click to open project dashboard |

---

## Trending Startups (/pro/trending-startups)

### Action Buttons
| Button | Function |
|---|---|
| Export Startups to CSV | Download filtered results |

### Pagination
| Control | Function |
|---|---|
| Next | Next page of results |

### Filters (8 total)

| Filter | Default | Options |
|---|---|---|
| TIMEFRAME | - | Future Forecast: 1yr / Past: 3mo · 6mo · 1yr · 2yr · 5yr · 10yr · 15yr |
| category | all | All + 24 categories: AI · beauty · CPG · cybersecurity · eco · ecommerce · education · fashion · finance · fitness · food · gaming · health · home · legal · marketing · pets · real estate · science · software · sports · supplements · technology · travel |
| Growth | all | all · Peaked · Regular · Exploding |
| Volume | all | all · Low (10–1,000) · Medium (1,001–10,000) · High (10,001–100,000) · Very High (101,000+) |
| TOTAL FUNDING | all | All · Below $100K · $100K–$1M · $1M–$10M · $10M–$100M · Over $100M |
| LATEST ROUND | all | All + 24 types: Angel · Bootstrapped · Pre Seed · Seed · Series A–H · Convertable Note (app's spelling) · Corporate Round · Crowdfunding · Debt Financing · Grant · Initial Coin Offering · Non Equity Assistance · Post IPO Debt · Private Equity · Public · Venture Round · Acquired |
| NO. EMPLOYEES | all | All · 1–10 · 11–50 · 51–100 · 101–250 · 251–500 · 501–1,000 · 1,001–5,000 · 5,001–10,000 · 10,000+ |
| LOCATION | all | All · Africa · Asia · Europe · North America · Oceania · South America |

---

## Startup Detail (/startup/{slug})

### Header Buttons
| Button | Function |
|---|---|
| Export To CSV | Download startup data |
| Track Topic | Add to Trend Tracking |

### Chart Timeframe Buttons
| Options |
|---|
| 5 years (default) |

---

## Trending Products (/pro/trending-products)

### Action Buttons
| Button | Function |
|---|---|
| Export Products to CSV | Download filtered results |

### Filters (9 total)

| Filter | Default | Options |
|---|---|---|
| Timeframe | 5 years | Future Forecast: 1yr / Past: 3mo · 6mo · 1yr · 2yr · 5yr · 10yr · 15yr |
| Category | all | All + 18 categories: baby · beauty · CPG · eco · education · fashion · fitness · Food & Beverage · gaming · health · home · kitchen · luxury · pets · sports · supplements · technology · travel |
| Growth | all | all · Peaked · Regular · Exploding |
| Volume | all | all · Low (10–1,000) · Medium (1,001–10,000) · High (10,001–100,000) · Very High (101,000+) |
| Revenue | all | all · Below $5K · $5K–$10K · $10K–$20K · $20K–$50K · $50K–$100K · $100K–$500K · $500K–$1M · Over $1M |
| BSR | all | all · Below 1k · 1k–5k · 5k–10k · 10k–50k · 50k–100k · 100k–500k · Over 500k |
| Price | all | all · Below $20 · $20–$50 · $50–$100 · $100–$200 · $200–$500 · $500–$1,000 · Over $1,000 |
| Sales | all | all · Below 200 · 200–500 · 500–1k · 1k–2k · 2k–5k · 5k–10k · Over 10k |
| Reviews | all | all · ⭐⭐⭐⭐ & up (slug: -4-stars-up) · ⭐⭐⭐ & up (-3-stars-up) · ⭐⭐ & up (-2-stars-up) · ⭐ & up (-1-star-up) |

Note: Star rating icons are img elements — star count identified via URL slug only (⚠️ visual-only).

---

## Product Detail (/product/{slug})

### Header Buttons
| Button | Function |
|---|---|
| Export To CSV | Download product data |
| Track Topic | Add to Trend Tracking |

### Chart Controls
| Control | Options |
|---|---|
| Timeframe button | 5 years (default) |
| Forecast checkbox | ON (checked by default) |

### Tabs
| Tab | Content |
|---|---|
| Key Metrics | Channel Breakdown (⚠️ visual) + Key Indicators + Categories |
| TikTok Insights ADD-ON | TikTok Overview + Top Recent Posts + Activity Over Time + Top Related Hashtags |
| Top Sellers | (DOM confirmed, not clicked) |
| Related Products | (DOM confirmed, not clicked) |
| Related Trends | (DOM confirmed, not clicked) |

### TikTok Insights ADD-ON Tab Controls
| Control | Options |
|---|---|
| TikTok Overview combobox | Past Month (default) · Past Week |
| TikTok Activity Over Time combobox | Last 12 Months · Last 6 Months · Last 3 Months |

---

## TikTok Insights (/pro/tiktok-insights)

### Action Buttons
| Button | Function |
|---|---|
| Export TikTok Insights to CSV | Download filtered results |

### Inputs
| Element | Function |
|---|---|
| # Search TikTok Hashtags textbox | Hashtag search |

### Filters (3 total)

| Filter | Default | Options |
|---|---|---|
| Sort By | Views Growth | Views Growth · Total Views · Posts Growth · Total Posts |
| Timeframe | Past 30 days | Past 30 days · Past 7 days |
| Category | All Categories | All + 18 categories (same as Trending Products) |

---

## Meta Trends Library (/pro/meta-trends/library)

### Navigation Controls
| Element | Function |
|---|---|
| All Meta Trends link (on library page) | Navigate to `/pro/meta-trends` (bare path) |
| Category section cards | Browse by Trending/Technology/Wellness/AI/Beauty/B2B/Food and Beverage/DTC/All Meta Trends |
| "View Analysis" on each card | Navigate to `/pro/meta-trends/{slug}` |

---

## Meta Trend Detail (/pro/meta-trends/{slug})

### Navigation
| Element | Function |
|---|---|
| "All Meta Trends" breadcrumb link | → `/pro/meta-trends/library` |
| Related Meta Trends "View Trend" link | → `/pro/meta-trends/{slug}` |

### Action Buttons
| Button | Function |
|---|---|
| Read More | Expand full Background & Analysis text |
| Track Topic (in sub-trend inline panel) | Add sub-trend topic to Trend Tracking |

---

## Reports Library (/pro/reports)

### Report Cards (clickable)
Each card shows: Date · 4 topic preview thumbnails · "Read Report" link → `/pro/reports/{date-id}`

---

## API Access (/pro/api)

### Pricing Buttons
| Button | Tier |
|---|---|
| Add Package | 1K REQUESTS ($1000/mo) |
| Add Package | 5K REQUESTS ($2000/mo) |
| Add Package | 25K REQUESTS ($4000/mo) |
| Request Pricing | CUSTOM (Commercial Use) |
