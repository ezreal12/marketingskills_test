# Exploding Topics — All Buttons, Filters, and Interactive Elements
# Captured: 2026-06-30 via browsermcp

---

## /topic — Topics Database Page

### Filter Bar (horizontal, top of results)
| Filter | Type | Options | Default |
|---|---|---|---|
| **Time Period** | Dropdown | 1 year / 2 years / 5 years | 2 years |
| **Category** | Dropdown | All Categories + 13 category slugs (see site-map.md) | All Categories |
| **Type** | Dropdown | Topics / Products | Topics |
| **Growth** | Dropdown | stable / exploding / peaked | stable |
| **Search Trends** | Textbox | Free-text keyword search | (empty) |
| **Search submit** | Button (icon) | Submits keyword search | — |

### Topic Card (per result)
| Element | Type | Action |
|---|---|---|
| Card title link | Link | → `/topic/{slug}` |
| "View Topic" button | Link-button | → `/topic/{slug}` |
| "Members Only" overlay | Paywall overlay | → `/pricing` (locks ~5th result onward for free users) |

### Pagination
| Element | Type | Action |
|---|---|---|
| Page number buttons | Button | Navigate to `/topics?page=N` |
| Next page arrow | Button | → next page |

### Category Browser (bottom of page)
8 category tiles: Business, Technology, Beauty, Health & Wellness, Entertainment, Food & Beverage, Finance, Lifestyle & Culture — each links to its category URL.

---

## /topic/{slug} — Individual Topic Detail Page

### Top Action Buttons
| Button | Access | Action |
|---|---|---|
| **Export To CSV** | Pro (Investor+) | Downloads topic data as CSV |
| **Track Topic** | Pro | Adds to tracked trends dashboard |

### Time Period Selector
| Button | Default | Options |
|---|---|---|
| **"2 years"** dropdown | 2 years | 1 year / 2 years / 5 years |

### Chart Controls
| Element | Type | Action |
|---|---|---|
| **Forecast** label + checkbox | Checkbox toggle | Shows/hides 12-month ML forecast line on chart (Pro) |

### Inline Keyword Tool (free widget)
| Element | Type | Action |
|---|---|---|
| "Enter Topic" textbox | Textbox | Enter a topic name |
| "Analyze" button | Button | Triggers Semrush keyword analysis |

### Content Sections (read-only)
| Section | Access | Content |
|---|---|---|
| Volume badge | Free | Monthly search volume (e.g., 45.5M) |
| Growth badge | Free | Growth % over selected period (e.g., +1567%) |
| Discovery date | Free | "Claude ai was discovered on March 7th 2024..." |
| About the Topic | Free | AI-written description paragraph |
| Channel Breakdown | **Pro** | 8-channel activity visualization (see data-fields.md) |
| Key Indicators | Partial free / **Pro** | Growth/Speed/Seasonality/Volatility (values locked for free) |
| Categories | Free | Tag links → category pages |
| Related Topics | Free | 6 adjacent trends with growth %, "View more" link |

### Key Indicators Detail
Each indicator shows 3 options (one highlighted per topic):
- **Growth**: Exploding / Regular / Peaked
- **Speed**: Exponential / Constant / Stationary
- **Seasonality**: High / Medium / Low
- **Volatility**: High / Average / Low

### Bottom CTA
| Button | Action |
|---|---|
| "Claim Free Trial" | → /pricing |

---

## /startups — Startups Database Page

### Filter Bar
| Filter | Type | Options | Default |
|---|---|---|---|
| **All Categories** | Dropdown | All + industry categories | All Categories |
| **All Locations** | Dropdown | All + major cities | All Locations |
| **Past 2 years** | Dropdown | (time period options) | Past 2 years |
| **Funding** | Dropdown | Funding stage filter (Pro) | (unlocked with Pro) |
| **Volume** | Dropdown | Sort by search volume | — |
| **Export To CSV** | Button | Export visible results as CSV | — |

### Startup Card (per result)
| Element | Type | Access | Content |
|---|---|---|---|
| Startup name + chart icon | Heading/link | Free | Name + trend chart icon |
| Growth badge | Badge | Free | "Exploding" / "Regular" / "Peaked" |
| Description | Text | Free (truncated) | Short description |
| "Read More" button | Toggle | Free | Expands full description |
| Location | Text/link | Free | City (links → `/startups/location/{city}`) |
| Founded Date | Text | Free | Month + Year |
| **Pro Total Funding** | Button (locked) | **Pro** | Total funding raised |
| **Pro Latest Round** | Button (locked) | **Pro** | Most recent funding round |
| Growth % + period | Text | Free | e.g., "+720% 2 years Growth" |
| Search Volume/mo | Text | Free | e.g., "8.1K/mo" |
| **Pro 12 Month Forecast** | Button (locked) | **Pro** | ML forecast button |
| **Pro Advanced Filtering** | Button (locked) | **Pro** | Advanced filter options |
| Categories | Tags | Free | Category labels |
| Key Indicators | Grid | Free (options visible, value locked) | Growth/Volatility/Speed/Seasonality |

### Key Indicators on Startups
- **Growth**: Peaked / Regular / Exploding
- **Volatility**: High / Medium / Low
- **Speed**: Slow / Medium / Exponential
- **Seasonality**: High / Medium / Low

### Pagination
| Element | Action |
|---|---|
| Page number buttons | Navigate pages (5189 total results shown) |
| "Next page" button | → next page |
| "Showing 1-25 of NNNN Results" | Result count text |

### "Members Only" overlay
Appears after result #10 and #18 for free users → links to `/pricing`.

---

## /tools — Free Tools Hub

### Tab Navigation
4 section anchors at top:
- Keyword Research (#keyword-research)
- Competitor Intelligence (#competitor-intelligence)
- Link Building (#link-building)
- Performance Tracking (#performance-tracking)

### Topic Search Widget (bottom of page)
| Element | Action |
|---|---|
| "Enter topic..." textbox | Free-text topic lookup |
| "Search" button | Triggers ET topic search |

### Tool Cards (per tool)
Each card is a link → individual tool URL.
"Learn More" links per section go to blog posts.

---

## /tools/keyword-research (and other tool pages)
Individual tool pages contain:
- Domain/keyword input textbox
- Submit/search button
- Results table (below the fold after query)
- Powered by Semrush data
- Free tier has result limits (varies per tool)

---

## /newsletter
| Element | Action |
|---|---|
| Email input | Enter email address |
| Subscribe/Sign Up button | Submits newsletter signup |
- Frequency: weekly, every Tuesday
- Content: curated trending topics

---

## Global Nav (all pages)
| Element | Access | Action |
|---|---|---|
| Trending dropdown | All | Submenu: topic categories |
| Platform dropdown | All | Submenu: features + solutions |
| Free Tools dropdown | All | Submenu: tool categories |
| Blog | All | → /blog/library |
| Newsletter link | All | → /newsletter |
| Login button | All | → semrush.com login |
| Pricing button | All | → /pricing |

---

## Pro Gate Locations (where free users see a lock)
1. Topics DB: ~every 5th card shows "Members Only" paywall card
2. Topic detail: Channel Breakdown section locked
3. Topic detail: Key Indicators values blurred (options visible, selection hidden)
4. Topic detail: Forecast toggle grayed out / hidden
5. Topic detail: Export To CSV locked
6. Topic detail: Track Topic locked
7. Startups DB: Total Funding, Latest Round, 12 Month Forecast buttons locked
8. Startups DB: Advanced Filtering locked
9. Startups DB: ~every 10th result shows "Members Only" overlay
