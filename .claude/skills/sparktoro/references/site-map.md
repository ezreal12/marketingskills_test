# SparkToro — Site Map

Base URL: `https://sparktoro.com/product/`
All data captured from the live app via Playwright MCP on 2026-06-30 (account: SparkToro Free).

## Top Navigation (all sections)

| Nav Label | URL | Notes |
|---|---|---|
| SparkToro logo | `/` | Home |
| Audience Research | `/product/audience/new` | Report creation |
| Lists | `/product/lists` | |
| Projects | `/product/projects` | Redirects to `/product/projects/all` |
| Help Hub | `/product/hub` | Example reports + tutorials |
| Account avatar ("S") | (opens menu) | See Account Menu below |

## Account Menu (avatar dropdown)

Header shows the account name + email. Items:

| Item | URL |
|---|---|
| Billing | `/account/billing` |
| Upgrade Plan | `/pricing` |
| Account Settings | `/account/settings` |
| User Settings | `/user/settings` |
| Switch Accounts | `/account/switch` |
| Help Center | `/support/` |
| Logout | `/account/logout` |

Login page (when session expired): `/account/login`.

## Report Route Map

A report lives at `/product/report/{reportId}/{section}`. Example reportId: `707674f9ea21`.

```
/product/report/{id}/overview

# Demographics
/product/report/{id}/demographics/geography      ← also resolves at /geography
/product/report/{id}/demographics/gender-age     ← also resolves at /gender-age
/product/report/{id}/bio-keywords                ← "Bio/Profile Terms" (note: NOT under /demographics/)
/product/report/{id}/demographics/employment     ← "Job & Salary"
/product/report/{id}/demographics/education      ← "Skills & Education"

# Platforms
/product/report/{id}/networks                    ← "Social Networks"
/product/report/{id}/ai                          ← "Search & AI Tools"
/product/report/{id}/productivity                ← "Productivity Apps"
/product/report/{id}/entertainment
/product/report/{id}/lifestyle
/product/report/{id}/finance
/product/report/{id}/sports
/product/report/{id}/ecommerce                   ← "E-commerce"

# Websites
/product/report/{id}/websites                    ← "High Affinity Sites"
/product/report/{id}/websites-gems               ← "Hidden Gems"
/product/report/{id}/press                       ← "Press & Media"
/product/report/{id}/websites-broad              ← "All Websites"

# YouTube & Podcasts
/product/report/{id}/youtube                     ← "YouTube Channels"
/product/report/{id}/podcasts

# Keywords & Prompts
/product/report/{id}/prompts                     ← "AI Prompt Topics" (⛔ excluded, see SKILL.md)
/product/report/{id}/keywords                     ← Playwright only (get_search_keywords MCP tool excluded)

# Social Accounts
/product/report/{id}/social                      ← "All Accounts"
/product/report/{id}/social-gems                 ← "Hidden Gems"
/product/report/{id}/reddit/subreddits           ← "Reddit"

# Take Action
/product/report/{id}/take-action
/product/report/{id}/take-action/{action-slug}   ← individual action form
                                                   (e.g. .../brainstorm-headline-ideas-for-product-audience)
```

### Report tab bar (8 tabs, left to right)
`Overview` · `Demographics ▾` · `Platforms ▾` · `Websites ▾` · `YouTube & Podcasts ▾` · `Keywords & Prompts ▾` · `Social Accounts ▾` · `Take Action`

The report-name button (left of the tab bar, next to the "Audience Research" H2) opens a **Rename Report** modal — it is NOT a report switcher.

## Help Hub — Always-Free Example Reports (6)

Use these to explore the full UI/data without spending report quota. URLs are `/product/report/{id}/overview`:

| Example audience | reportId |
|---|---|
| Purpose-driven job seekers valuing equity and impact | `707674f9ea21` |
| Seattle restaurant owners seeking cleaning services | `a29517f196c5` |
| Backyard grillers researching recipes and equipment | `afd8b0306bdd` |
| Health-focused U.S. women winter outdoor runners | `7e6ee6c933de` |
| Canadian enterprise IT network security professionals | `551634c45962` |
| Enterprise UK HR onboarding and recruiting professionals | `77f9e0f8f8b2` |

Note: example reportIds may change over time — re-read the Help Hub (`/product/hub`) to refresh them.

## Page Heading Reference

The Platforms pages use a "{Category} Usage" heading. Confirmed directly:
- `/networks` → "Networks Usage"
- `/ai` → "Search & AI Tools Usage"
- `/ecommerce` → "E-Commerce Apps/Websites Usage"

The other five Platforms pages (`productivity`, `entertainment`, `lifestyle`, `finance`, `sports`) follow the same structure and heading pattern (not each verified individually).

Other confirmed headings: Overview "Overview"; "Geography"; "Gender & Age"; "Bio Keywords"; "Job & Salary"; "Skills & Education"; "Websites"; "Press & Media"; "YouTube"; "Podcasts"; "Keywords"; "AI Prompt Topics"; "Social"; "SubReddits"; "Take Action".
