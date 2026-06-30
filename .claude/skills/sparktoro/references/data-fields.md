# SparkToro — Data Fields

All data captured from the live app via Playwright MCP on 2026-06-30.
Example values are real data from the "Purpose-driven job seekers valuing equity and impact" example report (reportId `707674f9ea21`) — not invented. Tooltip text is quoted verbatim from the app.

---

## Audience Research (/product/audience/new)

### Plan badge (header)
`SparkToro Free` · `Reports remaining until {date}: 3 of 3` (Free plan; date is the period reset, e.g. 7/29/26).

### Describe mode
| Field | Detail |
|---|---|
| Heading | "Describe Your Audience" |
| Mode toggle | `Describe` (default) · `Import` |
| Audience textbox | placeholder "Use natural language to input interests, behaviors, job titles, or any descriptive feature"; ghost examples "E.G. Finance executives at companies with $5M+ in annual revenue" / "E.G. Visits the website sparktoro.com" |
| Char counter | "0 / 500" (max 500 chars) |
| Select Location | dropdown: United States (default) · United Kingdom · Canada · "More regions coming in 2027+" (disabled) |
| Create Report | button — spends 1 report from quota |
| Your Recent Activities | collapsible panel of prior reports |

### Import mode ("Create From Emails")
| Element | Detail |
|---|---|
| Lock heading | "Import Your Email List — Create an audience research report directly from your audience. Upgrade to our Agency plan to gain access to this feature." |
| Upgrade button | "Upgrade Your Account" |
| Testing Mode note | "Since your current plan does not support audience imports, this upload will run in test mode. SparkToro will analyze your audience file and let you know if it meets the minimum requirements to generate a full report." |
| Audience File (CSV) | "Upload a CSV with 5,000-10,000 email addresses." + file picker + "Test Audience" button |
| CSV Format Guide | "Create a single column CSV (no header) with 5,000-10,000 email addresses." + "Download Sample CSV" |

---

## Overview (/product/report/{id}/overview)

### Top action buttons
`Export All Data` · `Download PDF` · `Take Action`

### Total Addressable Market card
| Field | Format | Example |
|---|---|---|
| Estimated Audience Size | range with K/M suffix | 45.4-58.6M |
| vs Prior Year | ▲/▼ percentage | ▲ 2% |
| Est. Market Value | range with M/B suffix | $6.2-$7.8B |
| Methodology | cited paragraph | "Base population from LinkedIn Workforce Insights (US professionals open to new opportunities), filtered by 76% who value purpose-driven work per Deloitte Global Human Capital Trends; market value from IBISWorld Online Employment Services revenue." |

### AI Insights Summary
- Toggle button: "View insights" / "Hide insights".
- Each insight card has three labeled blocks: **Finding** · **Why it matters** · **Action** (key entities bolded, e.g. "idealist.org (affinity 92)").
- Carousel (multiple insights, pagination dots).
- Footer: "AI-generated insights derived from your real audience data".

### Preview widgets (each links to its full sub-page)
Gender · Age Range Distribution · Social Networks (bar) · Search & AI Tools (bar) · Websites (table) + "And here are a few hidden gems" · YouTube Channels · Podcasts · Highest Affinity Keywords · AI Prompt Topics · Social Accounts · SubReddits. Plus a "Use This Data To Take Action" CTA card.

Websites preview table columns: **Website · Affinity (X/100) · Domain Authority · Est. Visits/Month**. Example: Idealist.org 92/100, DA 77, 795K visits.

Social Networks preview (this report, ranked #1→#13, with +/-% vs US Average): youtube.com (-6.1%) · linkedin.com (+20.0%) · facebook.com (-6.5%) · reddit.com (-3.6%) · instagram.com (-5.0%) · x.com (-12.6%) · tiktok.com (-30.3%) · pinterest.com (-35.5%) · substack.com (+42.5%) · medium.com (-27.5%) · github.com (-31.5%) · quora.com (-51.8%) · whatsapp.com (-32.6%).

Search & AI Tools preview (ranked): google.com (+0.2%) · chatgpt.com (+9.4%) · bing.com (-9.7%) · claude.ai (+222.8%) · yahoo.com (+3.1%) · gemini.google.com (+9.7%) · copilot.microsoft.com (+4.6%) · opera.com (-2.3%) · duckduckgo.com (+6.9%) · semanticscholar.org (+247.0%) · researchrabbit.ai (+17.1%) · lummi.ai (+22.9%) · glean.com (+28.7%).

---

## Demographics

All four chart pages have an **"Export Demographic Data"** button. Chart geometry is visual (img), but every label and percentage is in the DOM.

### Geography (/demographics/geography)
| Card | Format | Example |
|---|---|---|
| State Distribution | bar % (Show More) | California 11.9% · New York 6.9% · Texas 6.04% · Florida 4.68% |
| City Distribution | bar % (Show More) | New York 3.84% · Washington 3.4% · Chicago 2.28% |
| Country Distribution | bar % | United States 100% |

### Gender & Age (/demographics/gender-age)
| Card | Format | Example |
|---|---|---|
| Gender Distribution | donut, 3 segments | Female 62.4% · Male 37.4% · Nonbinary/Other 0.2% |
| Age Range Distribution | bar (18-25/26-35/36-50/51-65/66+) | 20.6% / 40.6% / 29% / 8.3% / 1.4% |

### Bio/Profile Terms — "Bio Keywords" (/bio-keywords)
Table of terms appearing in audience social bios. Buttons: `Add to List`, `Export .csv`, `Select All` checkbox.

| Column | Format | Example | Tooltip (verbatim) |
|---|---|---|---|
| (keyword) | text + 6 search links | "development" | links to Google Trends, Facebook, LinkedIn, Google, Reddit, Twitter search for that term |
| Affinity | X/100 (sortable) | 24/100 | "A score from 0-100 that estimates an audience's likelihood of Googling the keyword. Higher scores indicate a greater percent of the searched-for audience is likely to use." |
| Volume | integer (sortable) | 87,000 | "An estimate of average, monthly Google searches for this term via MarketMuse's SERP data." |
| CPC | dollar (sortable) | $5.79 | "An estimate of the average cost-per-click in Google Ads via MarketMuse's SERP database." |
| Volume History | sparkline (⚠️ visual only) | — | "A historical view of average, monthly Google searches for this term via MarketMuse's SERP database." |

### Job & Salary (/demographics/employment)
| Card | Format | Example |
|---|---|---|
| Salary Distribution | donut | <$45,000 14.7% · $45,000-$70,000 52.3% · $70,000-$100,000 27.3% · $100,000-$250,000 5.3% · >$250,000 0.4% |
| Years of Experience | bar | 0-5 8.2% · 6-10 24.4% · 11-20 37.9% · 21-30 16.5% · 31+ 13% |

### Skills & Education (/demographics/education)
| Card | Format | Example |
|---|---|---|
| Most Mentioned Skills | bar % (Show More) | Customer Service 23% · Microsoft Office 22% · Human Resources 22% · Leadership 17% |
| Highest Education | donut | High School 46.5% · Bachelors 26.3% · Masters 16.4% · Associates 2.5% · Doctorates 2% · N/A 6.2% |
| Degrees Earned | bar % (Show More) | High School 94% · Bachelor Of Arts 15% · Bachelor Of Science 13% · Master Of Arts 3.6% |
| Education Majors | bar % (Show More) | Management 7.9% · Business Administration 6.5% · Human Resources Management 5.2% · Psychology 4.9% |
| Most Mentioned Schools | bar % (Show More) | — |

---

## Platforms (8 sub-pages — identical structure)

Heading: "{Category} Usage". Top: grouped bar chart "Your Audience vs US Average" ranked #1..N with +/-% difference labels (bars visual; the rank labels, domain names, and +/-% values are in the DOM). Bar-chart subtitle varies by category, e.g. Networks "% who visited these networks in the prior month by {audience}"; Search & AI Tools "% who searched/prompted these properties 1X+ /mo by {audience}".

Buttons: `Chart Customizations` · `Add to List` · `Add To Graph` · `Export .csv`.

### Table columns
| Column | Format | Example (youtube.com) | Tooltip (verbatim) |
|---|---|---|---|
| (app/site) | favicon + name + description + link | Youtube.com | — |
| Audience Usage | percentage + "View History" (sortable) | 90% | "A score from 0-100 that estimates an audience's likelihood of using a given service or application. Higher scores indicate a greater percent of the searched-for audience is likely to use the service." |
| US Avg Usage | percentage (sortable) | 96% | "A score from 0-100 that estimates the likelihood of someone from the United States using a given service or application. Higher scores indicate a greater percent of the audience from the United States is likely to use the service." |
| Audience vs US Avg | +/- percentage (sortable) | -6.06% | "A measure of the difference between how popular a service/application is with the searched-for audience vs. across all users in the United States (calculated using relevant members of Datos' 10M+ device clickstream panel). This metric is especially useful to see services/apps that are more popular, on average, with the searched-for audience vs. all web users." |

`View History` (per row) → "Usage History" modal: line chart "Usage History for {domain}" over time (observed range 12/2024–04/2026).

The 8 categories: Social Networks (`/networks`) · Search & AI Tools (`/ai`) · Productivity Apps (`/productivity`) · Entertainment (`/entertainment`) · Lifestyle (`/lifestyle`) · Finance (`/finance`) · Sports (`/sports`) · E-commerce (`/ecommerce`).

---

## Websites (4 sub-pages — identical structure)

`/websites` (High Affinity), `/websites-gems` (Hidden Gems), `/press` (Press & Media), `/websites-broad` (All Websites).

Top: line chart "Audience Affinity from {start} to {end}" (e.g. Nov 2024 to Apr 2026) with per-site legend chips ("Audience Affinity: X/100"). Controls: "Compare Affinity to: [{Month Year}]" date selector · `Add to List` · `Add To Graph` · `Export .csv`.

### Table columns
| Column | Format | Example (idealist.org) | Tooltip (verbatim) |
|---|---|---|---|
| (website) | favicon + name + description + link | Idealist.org | — |
| Affinity | X/100 + "View History" (sortable) | 92/100 | "A score from 0-100 that estimates an audience's likelihood of visiting a given website. Higher scores indicate a greater percent of the searched-for audience is likely to visit the site." |
| Traffic | NK/NM per Month (sortable) | 795K/Month | "An estimate of unique devices (mobile and desktop) that visit a website on average each month. Calculated using the past year's trend via Datos' clickstream panel of 10M+ worldwide devices." |
| Domain Authority | X/100 (sortable) | 77/100 | "A 0-100 score developed by Moz that predicts how well a website will rank in search results (often abbreviated as "DA")." |
| Change in Affinity | "from {YYYY-MM}" +/- % | +2.7% | (reflects the "Compare Affinity to" date) |

Distinctions: **Hidden Gems** = high traffic but low affinity, easier-to-win (e.g. applicantpro.com 13/100 @ 750K, adzuna.com 9/100 @ 796K). **Press & Media** = news/media outlets (nytimes.com 40/100 @ 89M, theguardian.com 23/100, usnews.com 18/100).

---

## YouTube & Podcasts

### YouTube (/youtube)
Top: bar chart (subscribers + affinity). Buttons: `Chart Customizations` · `Add to List` · `Export .csv`.
| Column | Format | Example (AmeriCorps) | Tooltip (verbatim) |
|---|---|---|---|
| (channel) | thumbnail + name + description + link | AmeriCorps | — |
| Affinity | X/100 | 100/100 | "A score from 0-100 that estimates an audience's likelihood of visiting a given YouTube Channel. Higher scores indicate a greater percent of the searched-for audience is likely to subscribe/watch the YouTube Channel." |
| Subscribers | integer | 12,200 | — |
| Avg # of Views | integer | 27,406 | "Avg number of views reported by YouTube when SparkToro last crawled this channel" |
| Last Video | date "Mon D, 'YY" | May 29, '26 | — |

### Podcasts (/podcasts)
Top: bar chart "Audience Affinity (highest to lowest)" + Reviews. Buttons: `Chart Customizations` · `Add to List` · `Export .csv`.
| Column | Format | Example |
|---|---|---|
| (podcast) | artwork + name + description + link | The Nonprofit Leader's Guide by Boundless |
| Affinity | X/100 | 86/100 |
| # of Episodes | integer | 65 |
| Last Podcast | date "Mon D, 'YY" | Apr 27, '26 |

---

## Keywords & Prompts

### Keywords (/keywords)
Top: bar chart (search volume by keyword, ordered by affinity). Buttons: `Add to List` · `Export .csv` · `Intro Video` · `Chart Customizations`. Same 4 columns + tooltips as Bio Keywords (Affinity / Volume / CPC / Volume History), plus 6 per-keyword search links.
Example: "impactful careers" — Affinity 100/100, Volume 30/month, CPC $3.33.

### AI Prompt Topics (/prompts)
Buttons: `Add to List` · `Export .csv`. Topics audiences explore in AI tools (each topic shows Google-AI + SparkToro icons).
| Column | Format | Example |
|---|---|---|
| Topic | text | Nonprofit Career Opportunities |
| Affinity | X/100 | 98/100 |
| Example Prompts | button → modal | — |

**Example Prompts modal**: title = topic + "Examples of prompts around this topic users are likely to use in AI tools"; a numbered list of 5 real example prompts (each clickable); footer buttons `Copy All` · `Export .csv`. (Example prompt 1: "What are some key skills and qualifications that employers look for in candidates seeking nonprofit career opportunities, and how can I effectively develop these skills?")

---

## Social Accounts

### All Accounts (/social) and Hidden Gems (/social-gems)
Buttons: `Add to List` · `Export .csv`. (`/social` streams — may show "Loading…" briefly.)
| Column | Format | Example (Candid) | Tooltip (verbatim) |
|---|---|---|---|
| (account) | avatar + name + @handle + platform link + description | Candid | — |
| Affinity | X/100 | 65/100 | (likelihood the audience follows this account) |
| SparkScore | X/100 | 53/100 | "Measures a social account's reach relative to its following (i.e. lots of RTs, shares, etc compared to similarly-followed accounts = high scores)" |
| Est. Social Followers | range with K/M suffix | 126-180K | — |

### Reddit (/reddit/subreddits)
Top: bar chart "Audience Affinity (highest to lowest)" + Subscribers. Buttons: `Add to List` · `Export .csv`. (Reddit pages show only Overview + Take Action in the sub-tab bar.)
| Column | Format | Example (/r/activism) |
|---|---|---|
| (subreddit) | icon + name + description + link | "/r/activism: a place for activists of all types" |
| Affinity | X/100 | 26/100 |
| Members | integer | 12,430 |

(Other observed rows: a philanthropy subreddit 29/100 @ 11,568 members; /r/humanrights 25/100 @ 16,150. The top row by name is "/r/Charity - Redditors Helping Charitable Causes".)

---

## Take Action (/take-action)

Header: "Take Action" + free-credit banner "Free Actions Available — You have N free Actions remaining. Try any of the actions below."
Left sidebar: **Categories** (6, below) · **Previous Actions** ("View All Previous Actions") · "Learn More About Take Action". Main: `Search actions…` textbox + action cards. Right: **My Favorites** ("No favorites yet. Create a favorite by clicking the star icon by the Action title.").

### The 6 categories and every action (title — description)

**Branding and Positioning**
- Generate Headline Ideas — Generate headline ideas for a product with a specified audience designed to drive a given objective
- Craft Positioning — Craft a positioning framework for a given product or brand, and a particular audience.

**Content Creation**
- Brainstorm Visual Content Ideas — Generate ideas for visual content that resonates with your audience.
- Suggest Provocative Content Ideas — Generate a list of unusual opinions and positions on a given topic that are most likely to elicit an emotional response.
- Create a Content Outline on Specific Subjects — Create an outline for content on a subject designed to serve a particular audience with specific goals in mind
- Brainstorm High-Value Content Ideas — Extract content ideas from your audience data that are likely to bring increased brand reach, resonance, and conversion lift.
- Identify Content Gaps `Beta` — Find the topics your audience cares about most that your website fails to answer.

**Conversion Rate Optimization**
- Make Better Landing Pages — Craft landing page headlines and messaging based on this audience's demographics, behaviors, and needs
- Rate How Compelling a Landing Page Is — Rate how compelling a landing page is for an audience (and which gaps to close)
- Checklist for a High-Converting Landing Page — Create a checklist of key information to provide on a high-conversion landing page for this audience

**Social Media Marketing**
- Identify Important and Highly Followed Accounts — Identify highly followed accounts reaching this audience on a particular network
- Brainstorm Social Post Ideas — Brainstorm social media post ideas and content based on this audience's preferences.

**Public Relations & Media Outreach**
- Identify Media Outlets — Identify media outlets most likely to cover a brand's story, content, research, or product launches.
- Identify High Impact Media Angles — Identify the narrative angles and story framings most likely to attract earned media coverage and amplification among the publications and sources of influence for the target audience.

**Search Engine & AI Tool Visibility**
- Optimize a Page of Content — Help me optimize a page of content on my site to resonate with my audience and rank for the largest contingent of relevant keywords (and help my brand appear in potential AI prompts)
- Find AI-influential Publications — Identify publications most likely to accept my contributions or pitches for coverage that also influence AI tools and Google's AI Overviews

### Action flow
Click an action's "Take Action" → `/take-action/{slug}` → gate "Try Take Action Free" + "Use Free Credit (N remaining)" + "No credit card required". Clicking the gate unlocks an **input form** (action-specific). The credit is spent only when the form's final "Take Action" runs (opening the form left the counter unchanged at 3).

**Example form — Generate Headline Ideas** (field labels verbatim):
| Field label | Type | Options |
|---|---|---|
| "What is your primary objective for this content headline?" | dropdown | Lead Generation · Sales · Engagement · Social Shares · Generate Conversation · Awareness |
| "Which business type are you targeting?" | dropdown | B2B · B2C |
| "What is your product category?" | text | placeholder "ie: cybersecurity software, fitness app" |
| "What is your product?" | text | placeholder "ie: name of product or service" |
| "What funnel stage are you targeting?" | dropdown | Awareness · Consideration · Decision |
| "What is the primary traffic source to this page?" | dropdown | Organic search · Paid search · Email · Affiliate · Organic social · Paid Social |
| "What is the content type this headline will be used for?" | dropdown | Blog post · Article · Podcast · Landing Page · Email Subject Line |
| (submit) | button | "Take Action" → generates (spends 1 credit) |

---

## Lists (/product/lists)

Heading "My Lists" — "Lists provide a way to save data between multiple queries and share with team members." Button `Create List` + how-to video.
- **Create List** → "New List" modal: "List Name:" textbox + "Create New List" button.
- List detail (per the in-app demo): saved items grouped by type (Websites, Keywords, Demographics, Topics, Channels, Podcasts…), with `Export All Data`, per-row metrics (e.g. Monthly Visitors, Unique Visitors), `Add to List` / `Remove from List`, and **`Get Contact Info`** to pull outreach contacts for a site/publication.

## Projects (/product/projects → /all)

Heading "Projects" — "Organize your audience reports into projects." Button `Create New Report`.
- Left rail: **My Projects** (`New` link) · **Uncategorized** ("All uncategorized reports — N reports").
- Right pane (per project): `Add to Project` (dropdown) · `Rename` · Delete (trash icon) · `Filter by report name…` textbox.
- **New** → "Create New Project" modal: "Project Name:" textbox + "Description: (optional)" textbox + "Project Color:" picker + "Create Project" button (disabled until a name is entered).

## Plans & Pricing (/pricing)

Four tiers (prices shown are the annual-billing monthly rate; comparison row "Reports / month" = 3 · 4 · 25 · 250):

| Tier | Price | Ideal for | Reports/mo | Users | Key inclusions |
|---|---|---|---|---|---|
| **Free** | $0/mo | Basic audience research | 3 | 1 | Preview data only (self-created reports are preview; the 6 Help Hub example reports are full) |
| **Personal** | $38 USD/mo ($450/yr, save $150) | Small businesses, solo consultants | 4 | 1 | All data types · Custom logo on reports · MCP Access |
| **Business** *(Most Popular)* | $112 USD/mo ($1,344/yr, save $456) | In-house marketers, small agencies | 25 | 10 | Everything in Personal + **Take Action** |
| **Agency** | $225 USD/mo ($2,700/yr, save $900) | Marketing teams, larger agencies | 250 | 100 | Everything in Business (+ email-list import, per the Import-mode gate) |

Plan-gated features: **All data types** & **MCP Access** start at Personal; **Take Action** starts at Business; **email-list Import** is Agency. On Free, your own reports show preview data only — but the Help Hub example reports unlock as full reports ("Score! You unlocked a free, full report.").

## Help Hub (/product/hub)

- Greeting "Hi, {name}!" + "Please email us any feedback or feature requests." + `Create New Report`.
- **Example Queries** — 6 always-free example reports (see `site-map.md`).
- **New Product Updates & Tutorials** — blog post links (MCP Server, TAM in reports, upgraded Keyword data, AI Prompt Topics, …).
- **Quick How To Videos** (8, with lengths): Persona Development (5:01) · Social Media Marketing (5:35) · Get Started for Audience Research (2:26) · Apply to Content Strategy (6:04) · PR Success (5:42) · Competitive Advantage in SEO (5:27) · B2B vs. B2C Use Cases (5:27) · Graphs and Charts (5:29).
- "We're here to help" — support@sparktoro.com.
