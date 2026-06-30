# Exploding Topics — All Data Fields
# Captured: 2026-06-30 via browsermcp

---

## Topic Card (on /topic list page)

| Field | Access | Format | Example |
|---|---|---|---|
| Topic Name | Free | Text | "Cat toothpaste" |
| Volume | Free | Numeric + unit | "12.1K Volume" |
| Growth % | Free | Percentage | "+230% Growth" |
| Description | Free | 2-3 sentence AI summary | "Specialized product designed to..." |
| "View Topic" link | Free | Link → /topic/{slug} | — |

---

## Topic Detail Page (/topic/{slug})

### Header
| Field | Access | Format | Example |
|---|---|---|---|
| Topic Name | Free | H1 heading | "Claude ai" |
| Volume | Free | Text | "45.5M Volume" |
| Growth % | Free | Text | "+1567% Growth" |

### Discovery / About
| Field | Access | Content |
|---|---|---|
| Discovery Date | Free | "Claude ai was discovered on March 7th 2024" |
| Description paragraph | Free | AI-generated 3-4 sentence summary |
| Discovery text | Free | "it currently has a search volume of X with a growth of +Y%" |

### Channel Breakdown (Pro)
8 channels shown as activity bars:
1. LinkedIn
2. TikTok
3. YouTube
4. Instagram
5. X (Twitter)
6. Facebook
7. Reddit
8. Pinterest

Each channel shows: activity level visualization (bar/chart). Actual data locked behind Pro paywall.

### Key Indicators (Pro — values hidden for free)
| Indicator | Options |
|---|---|
| **Growth** | Exploding / Regular / Peaked |
| **Speed** | Exponential / Constant / Stationary |
| **Seasonality** | High / Medium / Low |
| **Volatility** | High / Average / Low |

Free users can see all option labels; the selected/active value is not revealed.

### Trend Chart
| Field | Access |
|---|---|
| Historical trend line | Free |
| 12-month forecast line | **Pro** (Forecast checkbox toggle) |
| Time period | 1yr / 2yr / 5yr selector |

### Categories
Free tags, each links to a category page:
e.g., Business, Technology, Artificial Intelligence, Automation

### Related Topics
| Field | Access | Format |
|---|---|---|
| Related topic name | Free | Link → /topic/{slug} |
| Growth % | Free | "+X%" |
| "View more related topics" | Free | Expands list |

---

## Startup Card (on /startups list page)

### Free Fields (visible without login)
| Field | Format | Example |
|---|---|---|
| Rank | Number | "1. apilayer" |
| Name | Text | "apilayer" |
| Growth Badge | Badge | "Exploding Growth" / "Regular Growth" / "Peaked Growth" |
| Description (truncated) | Text ~50 words | "Open API marketplace offering..." |
| Location | Text / city link | "Vienna" or "San Francisco" |
| Founded Date | Month + Year | "Feb 2015" |
| Growth % + period | Text | "+720% 2 years Growth" |
| Search Volume | Text | "8.1K/mo Search Volume" |
| Categories | Tags | "business technology software ai programming automation" |
| Key Indicators (labels only) | Grid | Growth/Volatility/Speed/Seasonality labels visible |

### Pro-locked Fields (locked behind subscription)
| Field | Format | Tier |
|---|---|---|
| Total Funding | Dollar amount | Investor+ |
| Latest Round | Round type + amount | Investor+ |
| 12 Month Forecast | ML projection chart | Investor+ |
| Employee Headcount | Number (from methodology page) | Pro |
| Advanced Filtering | Filter options | Pro |

### Key Indicators on Startups (Pro — active value locked)
| Indicator | Options |
|---|---|
| **Growth** | Peaked / Regular / Exploding |
| **Volatility** | High / Medium / Low |
| **Speed** | Slow / Medium / Exponential |
| **Seasonality** | High / Medium / Low |

---

## Trending Products (Pro Feature)

Per product, data includes:
| Field | Source |
|---|---|
| Growth rate | ET trend data |
| Search volume | ET trend data |
| Average Amazon revenue | Amazon data |
| Best Sellers Rank (BSR) | Amazon data |
| Price | Amazon data |
| Monthly sales | Amazon data |
| Customer reviews | Amazon data |
| Top brands/sellers | Amazon data |
| Related products | ET |
| Social platforms driving growth | Channel Breakdown |
| Filter categories | 18 categories (beauty, fitness, home, tech, eco-friendly, etc.) |

Time range filters: 3 months / 6 months / 1 year / 2 years / 5 years / 10 years / 15 years

---

## TikTok Insights (Add-on, $59/mo extra)

Per trending TikTok product:
| Field | Description |
|---|---|
| Total posts | Number of TikTok posts featuring this product |
| Total views | Aggregate view count |
| Total likes | Aggregate like count |
| Post trend | Growth in post activity over time |
| Hashtags | Top hashtags associated with product |
| Top viewed videos | Links/previews of highest-performing videos |
| Views Growth | % growth in view count (key sort metric) |

Filter categories: 18+ (Beauty, Fitness, Home, Pets, Fashion, Health, Kitchen, Technology, etc.)

---

## Meta Trends (Pro Feature)

Per meta trend:
| Field | Description |
|---|---|
| Macro category | Industry bucket (AI, Wellness, Technology, Beauty, DTC, etc.) |
| Title | Meta trend name (e.g., "Functional Pet Food", "AI-Powered Content Generating Tools") |
| Background & Analysis | Expert-written analysis from ET research team |
| Micro trend visualization | Chart/map of related micro trends |
| Related micro trends | List of individual trends within the meta trend |
| Related macro trends | Adjacent meta trends |

---

## Trends API Response Fields

API returns structured JSON including:
| Field | Description |
|---|---|
| search_volume | Monthly search volume |
| growth_pct | Growth % over timeframe |
| trend_forecast | 12-month ML projection |
| key_indicators.growth_speed | Exponential / Constant / Stationary |
| key_indicators.seasonality | High / Medium / Low |
| key_indicators.volatility | High / Average / Low |
| key_indicators.sentiment | Sentiment signal |
| related_trends | Adjacent trending topics |
| categories | Macro + micro category tags |
| trending_products | Product-specific data |
| trending_startups | Startup-specific data |
| meta_trends | Meta trend data |

API Filters available:
- `category` — filter by industry category
- `timeframe` — 1yr / 2yr / 5yr
- `growth_level` — stable / exploding / peaked
- `brand_vs_nonbrand` — brand name vs generic term filter

NOT available via API:
- Custom geo-based lookups
- Specific keyword-level lookups (like in-app Trend Analysis)

---

## Website Analytics (analytics.explodingtopics.com)

Available at `analytics.explodingtopics.com/website`:
- Top websites by traffic, organized by category
- Categories: Entertainment, Government, Investment, Nonprofits, Real Estate, and more
- URL pattern: `/website/global/{category}`

---

## Free Tool Output Fields

### Keyword Research Tool
- Keyword suggestions
- Search volume per keyword
- Competition level
- Growth trend signal

### SEO Checker
- Page SEO audit items (meta, headings, etc.)
- Actionable fix recommendations
- Performance score

### Competitor Analysis
- Competitor traffic estimates
- Top keywords
- Backlink counts
- Traffic sources

### Website Traffic Checker
- Monthly visits estimate
- Engagement metrics
- Organic reach estimate

### AI Visibility Checker
- Whether AI chatbots recommend your domain
- Comparison vs. named competitor
- AI recommendation score
