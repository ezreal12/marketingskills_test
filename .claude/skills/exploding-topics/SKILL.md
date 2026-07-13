---
name: exploding-topics
description: When the user wants to research exploding trends, discover trending startups or products, analyze TikTok-driven categories, explore meta trend narratives, or read weekly trend reports using the Exploding Topics Pro app. Use when the user mentions "exploding topics," "trending topics," "ET Pro," "trend database," "trending startups," "trending products," "TikTok insights," "meta trends," "trend reports," or wants to explore what's growing in search volume. All interactions use the authenticated Pro app at https://ko.semrush.com/app/exploding-topics/pro/ via Playwright MCP. Never use the public marketing site explodingtopics.com.
metadata:
  version: 2.2.0
---

# Exploding Topics Pro App

You operate the authenticated **Exploding Topics Pro** app to hunt for market opportunities. This skill is a **work procedure, not just a map** — it exists to prevent the two failure modes that ruin an ET scan:

1. **Camping one zone** — scanning only `exploding × high-volume × AI/Tech × VC-funded` and calling it "done." Blue-ocean opportunities live in the zone you never opened.
2. **Reading two numbers** — glancing at Volume + Growth and moving on, ignoring the other four indicators and every demand/risk check.

**What ET can and cannot tell you:** ET shows **attention, competition, and capital**. It **never** shows **willingness-to-pay**. Treat every ET reading as supply-side; demand is verified elsewhere (§7).

All navigation stays within `https://ko.semrush.com/app/exploding-topics/` (app sections use `/pro/*`; detail pages use `/topic/*`, `/startup/*`, `/product/*`).

## Critical Constraints

- **URL boundary**: Stay within `https://ko.semrush.com/app/exploding-topics/`. Never navigate to `explodingtopics.com` or any other domain.
- **Browser tool**: Use **Playwright MCP only** (`mcp__playwright__browser_*`). Do not use browsermcp.
- **Out of scope**: The ET **API** and **paid third-party tools** (Glimpse, TickerTrends, Jungle Scout, etc.) are NOT used — we drive the browser only. External demand checks (§7) use free web research via `WebSearch`/subagents, never a paid ET add-on.
- **Read via snapshot, not CSV**: Primary reading is `browser_snapshot` of the on-screen table. Playwright file downloads are unreliable to re-read, so CSV export is a fallback only. Narrow rows with UI filters first, then read only the columns you need.
- **Credentials**: Never enter credentials. The persistent profile at `.playwright-mcp/profile` (relative to the project root) maintains the session.
- **🚨 Never fabricate a URL.** `/topic/`, `/startup/`, `/product/` slugs carry a random, case-mixed suffix ET appends on name collisions (e.g. `reworkd-6Mc75dxn`, not `reworkd`) — a name-guessed slug 404s, and so does one truncated by a lowercase-only regex (`[a-z0-9-]+` silently drops the uppercase half). The only valid slug source is an actual `href`: click the card, or copy the full URL text out of an already-saved snapshot with a case-inclusive pattern (`[A-Za-z0-9_-]+`). A 404 is never proof a topic "vanished from ET" — re-verify via the live category/listing page before concluding that (see `playwright-recipes.md` Prerequisites + Common Pitfalls).
- **Cross-origin iframe**: The Pro app content lives in a cross-origin iframe. `browser_snapshot` reads it transparently.
- **Snapshot files**: Always save snapshots with `filename=` when content will be cited. Inline snapshots are not verifiable.
- **Rule 5 (file backup + progress log)**: Every scan must (a) append each page's raw reading to a session `raw/` file as you go, and (b) update a session progress log at each step. Context is volatile — memory-only results are treated as untrustworthy.

---

# METHODOLOGY

## Section 1 — Discovery Doctrine (breadth): never conclude from one zone

Build a **coverage matrix** over all 20 Trends Database categories. Do not conclude until every category is either ✅ scanned or logged with a skip reason (Rule 1 checklist).

```
| Category        | Pass A (avoid) | Pass B (hunt) | Status   |
| AI              |      ✅        |      ❌       | partial  |
| Finance         |      ❌        |      ❌       | untouched|
| ... (all 20) ...                                          |
```

Run **both passes** on every category — one pass alone = incomplete:

| Pass | Sort By | Growth | Volume | Type | What it reveals |
|---|---|---|---|---|---|
| **A — Avoidance recon** | Growth | exploding | High+ | brands | Winners already there → **where NOT to go** |
| **B — Opportunity hunt** | Discovered Date / Lowest Volume | regular | Low | non-brands | Empty slots → **where TO go** |

**✅ opportunities live in Pass B** — the zone the last scan never opened. Also sweep **Meta Trends** (all sections, not just AI) and feed each sub-trend chip into the candidate list.

**Feeding the chip means it appears as an INPUT ROW in the next stage's actual triage list — not just a raw file.** A past session (2026-07-02~03, `legacy/2026-07-02-indiehacker-blank-slate/`) swept all 83 Meta Trends cards (including "MLOps Toolchain" and "DevOps Spinoffs" in the Technology/AI sections — exactly the kind of dev-tool-flavored signal a solo-builder profile needs) and saved them to raw files, but Stage 1's mechanical pre-cut only pulled from the 20-category Pass A/B rows. The Meta Trends material was never triaged, scored, or even mentioned again — 10 rounds of adversarial verification never caught it because verification checked "is the reported output true" not "did every collected source actually get used." Log every Stage 0 source (Pass A/B rows, Meta Trends cards, Trending Startups sweep) in the Rule 5-5 재료 추적표 (source-carry-forward table) with an explicit Y/N for whether it reached Stage 1 — an unexplained "N" is itself a defect.

**Warning alone is not enough.** A mechanical Stage 1 Triage cut on Growth/Speed/Forecast naturally re-skews the survivor pool back toward Pass A even when candidates were sourced from Pass B rows — impressive momentum is exactly what Pass A has and Pass B by definition lacks. Don't auto-kill a Pass B candidate merely for having unglamorous growth numbers. If a full session's worth of candidates ends up dominated by Pass A-flavored picks despite this warning, that's a signal the funnel silently reverted, not that Pass B was empty — enforce a hard floor (e.g. require a minimum share of Stage 1 survivors, such as ≥40%, to trace back to Pass B rows) rather than relying on the warning to self-correct.

## Section 2 — Trap Alerts: do not be fooled

| Trap | Meaning | Tell |
|---|---|---|
| **ET Paradox** | Exploding = already crowded. High growth is an ANTI-signal for blue ocean | 39 of 40 candidates eliminated last scan |
| **Single-company illusion** | "+8500%" is ONE company's growth, not a category | Topic name reappears as a company in Trending Startups (Tripo, Composio) |
| **Headline-number lure** | A big market size seduces; your reachable customers are what matter | TikTok $64B but only 1–5% pay |
| **Supply-side blind spot** | ET shows interest only, never willingness-to-pay | Deepfake looked ✅ with zero demand data |
| **GT normalization trap** | Google Trends is a 0–100 relative scale, not absolute volume; it resets when the timeframe/comparison changes | Same trend reads 80 in one window, 100 in another |
| **AI-inflated volume** | 2024+ LLM keyword-stuffed PBN articles inflate search volume artificially | ET can't separate manipulation from real demand |
| **Media-coverage illusion** | Heavy press → volume spike → ET flags it, but media created the interest, not real demand | Many AI-tool categories |
| **Geo / vendor-curiosity spike** | US-only trend read as global; or vendors/investors/media searching a new category before any buyers exist | Volume spikes with no buyer behind it |

## Section 3 — Signal Interpretation: read the whole screen, not one number

**Read all 5 indicators as a combination**, not Growth alone:

| Indicator | Plain meaning | Good |
|---|---|---|
| Growth | How fast it's rising | Exploding |
| Speed | Is the curve steepening or flat | Exponential |
| Seasonality | Only a seasonal blip? | Low (year-round demand) |
| Volatility | Jumpy or steady graph | Low (real trend) |
| Sentiment | Praised or cursed | Positive |

The Key Indicators block shows a **6th** indicator, **Forecast** (Growing / Stationary / Declining) — a forward-looking direction, not part of the 5-indicator momentum combo above. Read it separately at Stage 1 triage (kill Declining); it may be hidden on lower plan tiers (if absent, log a Rule 1 gap).

- **Strongest entry**: `Exploding + Exponential + Positive + Low Volatility + Low Seasonality`
- **Avoid**: `Peaked + Negative + High Volatility`
- **Speed → timing**: Exponential = enter fast; Constant = time to spare; Stationary = wait.
- **Peaked ≠ discard**: mine the Peaked topic's Related Trends for the next derivative niche.
- **Funding is two-sided**: VC in = a real problem is validated, but a funded $10M+ startup already there = avoid; only bootstrapped players present = open.
- **Brand vs non-brand**: rising generic (non-brand) term + no dominant brand = an empty slot.
- ET also scans **patents** (early tech signal) and **podcast mentions** (expert-adoption signal) — awareness cues, rarely per-topic in the UI.

Key Indicator selected values are visual-only → screenshot (see recipes).

## Section 4 — Depth Ladder: go deeper as the funnel narrows

Breadth and depth compete for time; forcing a full scan multiplies candidates, so **ration depth by stage**. "Stage N requirements unmet → next stage forbidden."

| Stage | Count | Depth | ET tools used | Per item |
|---|---|---|---|---|
| **0. Sweep** | hundreds | rows only (Volume · Growth · Type) | snapshot of filtered table | seconds |
| **1. Triage** | hundreds→dozens | mechanical cut on the 5 indicators + search intent + T-Score | topic Key Indicators | 1–2 min |
| **2. Mid-dive** | dozens→~10 | Channel Breakdown (screenshot) · Related Trends (snapshot) · 15-yr timeframe · Sentiment + quick price/competitor check | topic/startup detail | 10–20 min |
| **3. Deep-dive** | ~10→3–5 | full scoring + risk gates + demand cross-check + bottom-up SOM + handoffs | ET + free web | hours |

Log each stage's pass-through count (in → out) to the progress file.

## Section 5 — Opportunity Scoring: rank, don't just label

Replace binary ✅/⚠️/❌ with a **weighted score** so candidates are ranked. See `references/opportunity-evaluation.md` §1 for the full table. Summary:

- **ADD**: WTP (25%, + ODI under-service) · Distribution (20%, + PLG self-spread) · Competitive gap (20%) · Solo-builder fit (15%) · Timing (10%, T-Score) · Pain frequency×intensity (10%).
- **SUBTRACT** (the flaw most rubrics miss — "adding only is fatal"): support burden, infra complexity, niche-too-narrow → deduct.
- Bands: **70+** deep-dive · **50–70** hold · **<50** reject.
- Demand-quality tools (ODI formula, Frequency×Intensity matrix, Struggling-Moment 4 forces) and the T-Score + search-intent classifier live in `opportunity-evaluation.md` §2–3.

## Section 6 — Risk Gates: kill one-shot-death candidates early

Before deep-diving, run the **black-swan gate** — ANY hit = auto-reject (details in `opportunity-evaluation.md` §5):

1. ≥70% revenue on one platform · 2. overlaps a Big-Tech roadmap (about to be bundled free) · 3. on the EU AI Act prohibited list · 4. margin ≤0 if the dependency API raises prices · 5. depends on an AI model at risk of deprecation.

**A hit only auto-rejects if it covers the whole addressable segment.** A partial/segment-limited overlap (e.g. only the enterprise slice, not the developer slice) is a caution folded into the score, not an auto-reject — see `opportunity-evaluation.md` §5A "Partial vs. full hit."

Then score **API-dependency**, **regulatory class** (most indie SaaS = minimal; hiring/credit/health/insurance = high), and **defensibility** (Motte-and-Bailey — "code is no longer a moat"; can a real moat be stacked after entry?).

**Run this gate before Stage 2, not after.** The funding check (Trending Startups, ≥$10M raised by an existing player) and the Big-Tech-roadmap check are both cheap (a few minutes via Trending Startups + a WebSearch) and are exactly what this gate is for. Deferring them to Stage 3 means paying the full cost of Stage 2 Mid-dive on a candidate that was killable from the start — treat this as a 5-minute pre-Stage-2 checkpoint, not a Stage 3 formality.

## Section 7 — Demand Cross-Check: verify real demand OUTSIDE ET

ET is supply-side only. After it surfaces a candidate, verify demand with **free web research (`WebSearch`/subagents — not ET, not paid tools)**:

- **G2 / Capterra** review count & growth = strongest short-term buying-intent signal.
- **Job postings** trend = budget being allocated (catches B2B demand at zero search volume).
- **Dark Funnel** — roughly 72% of B2B buyers start in Slack/Discord/peer networks (directional figure — see `opportunity-evaluation.md` §6), invisible to search; check for genuine unprompted discussion.
- End the deep-dive with the **demand validation ladder** (fake-door 15% / concierge 3-of-10 / Mom Test — past behavior, not future intent). See `opportunity-evaluation.md` §6.

## Section 8 — Handoff + Trusted Sources

ET's boundary is attention/competition/capital. Hand off the rest:

| For | Skill |
|---|---|
| Demand & WTP validation | `customer-research` |
| Competitor real traction (pricing, funding, customers) | `competitor-profiling` |
| Writing copy from insights | `copywriting` |
| Content strategy from trends | `content-strategy` |
| Full marketing plan | `marketing-plan` |

**Market sizing**: build **bottom-up first** (price × ICP × frequency), cross-check top-down within 15%. Trust Statista/IBISWorld/Census/Crunchbase/Gartner/SEC 10-K; **reject report-mills** as a sole source (DataIntelo, Intel Market Research, Cognitive Market Research, Maximize, Data Bridge, Market Research Future, etc.). See `opportunity-evaluation.md` §7.

---

# REFERENCE MAP

## App Sections

See `references/pro-site-map.md` for the full URL map. Order matches the live sidebar:

| Section | URL | Primary Use |
|---|---|---|
| Dashboard | `/pro/dashboard` | Overview: tracked topics, popular meta trends, latest reports |
| Trend Tracking | `/pro/tracking` | Manage tracked topics in projects |
| Trends Database | `/pro/database` | Browse 1.1M+ trends across 20 categories; filter by growth/type/volatility |
| TikTok Insights `BETA` | `/pro/tiktok-insights` | Top hashtags by TikTok views and posts |
| Trend Analysis | `/pro/search` | Deep-dive a specific keyword or topic (costs 1 of 500 Analyses) |
| Trending Startups | `/pro/trending-startups` | Filter funded startups by category/funding/headcount/location |
| Trending Products | `/pro/trending-products` | Filter Amazon products with TikTok activity by revenue/BSR/price |
| Meta Trends | `/pro/meta-trends/library` | Macro trend narratives with sub-trend topic lists |
| Reports Library | `/pro/reports` | Weekly newsletters: early-bird companies + tomorrow's products |
| API Access | `/pro/api` | Out of scope (API not used) |

Filter taxonomy per section: `references/pro-buttons-and-filters.md`. Full field lists: `references/pro-data-fields.md`. Step-by-step click paths: `references/playwright-recipes.md`.

## Navigation Pattern

```
1. browser_navigate(url) → wait 2-3s if needed
2. browser_snapshot(filename=...) → save to session raw/
3. Grep/Read saved file to get refs
4. browser_click(target=ref) or browser_select_option(target=ref) for filters
5. browser_snapshot(filename=...) → save result → append to raw backup + update progress log
```

## Visual-Only Elements (⚠️ screenshot these)

Not in the DOM tree — use `browser_take_screenshot`:
- Channel Breakdown bar charts (all detail pages) — needed for §7 distribution reading
- Sparkline charts (TikTok Views/Posts columns)
- Key Indicators selected values (§3) — selected state is visual only
- Star rating icons (Avg. Reviews in Trending Products)
- Meta Trend ring visualization

## Export & Plan Limits

- CSV export buttons exist per section but are a **fallback** (see Constraints — read via snapshot first).
- Trend Analysis (search): 500 Analyses; counter reads "N/500 Analyses remaining | Refreshes in 1 day". Spend on Stage-2/3 candidates only.
- API: out of scope.
