# Public Bookcase — Stage 3 Deep-Dive (2026-07-03)

Category: Retail (Little Free Library-style neighborhood book-sharing boxes). Method D (Stage 2): PASS — market is nonprofit (501c3) in character, VC-funding-competitor concept doesn't strictly apply, but Little Free Library has de facto dominant category presence.

## A. Weighted Opportunity Score (§1)

| Dimension | Weight | Score(1-10) | Rationale |
|---|---|---|---|
| WTP | 25% | 4 | No open commercial market for "public bookcases" as a category — Little Free Library (nonprofit) sells charter kits/signs as program revenue, not as an open commercial market. A real but crowded adjacent commercial layer exists: [Etsy](https://www.etsy.com/market/little_free_library_kit) shows 1,000+ listings across "Little Free Library Kit/Box/Custom" search terms — confirms real willingness-to-pay for box kits/plans/decor, but it's already served by a long tail of small crafters at low price points. |
| Distribution | 20% | 5 | Confirmed organic distribution channel: Nextdoor — [Nextdoor blog](https://blog.nextdoor.com/2017/03/15/neighbors-everywhere-build-little-free-libraries-with-nextdoor/) documents neighbors organizing installs, replenishing stolen books, and negotiating HOA approval via the platform. Real community channel exists, but it's a channel for *behavior* (installing a free box), not obviously a channel that converts to paid commercial transactions for a new entrant. |
| Competitive gap | 20% | 2 | Doubly saturated: (a) movement/registry layer owned by Little Free Library nonprofit (see §B/5D), (b) commercial goods layer already served by 1,000+ Etsy sellers offering kits, plans, charter signage, and custom builds. No identified unoccupied angle within the "public bookcase" framing itself. |
| Solo-builder fit | 15% | 3 | Physical build + shipping (bulky wooden boxes) is a heavy-logistics, low-margin-per-unit business already facing direct competition from thousands of existing small sellers — poor fit for a fast-first-revenue solo build. |
| Timing (MRS proxy) | 10% | 2 | ET shows Volume 210, +4000%, but Stage 2 already found 6 of 8 Related Trends terms are furniture-shopping queries ("Bookcase Clearance," "Bookcase Shopping," "Black Bookcase Unit," etc.) unrelated to community book-sharing — the underlying search-volume signal is likely measuring bookshelf-furniture purchase intent, not the "public bookcase" community trend at all. This is a probable false-positive/data-contamination case, not a genuine "now" timing signal. |
| Pain frequency×intensity | 10% | 2 | Not a recurring "pain" in the pain/frequency sense — a discretionary, one-time community/hobby project with no urgency or budget authority behind it. Dead Zone. |

Weighted sum = 0.25(4) + 0.20(5) + 0.20(2) + 0.15(3) + 0.10(2) + 0.10(2)
= 1.00 + 1.00 + 0.40 + 0.45 + 0.20 + 0.20 = **3.25 / 10 → 32.5/100 pre-subtract**

### SUBTRACT layer
| Landmine | Deduction | Rationale |
|---|---|---|
| Niche too narrow / data-validity landmine | −15 | The core ET demand signal itself is likely contaminated by unrelated furniture-shopping search traffic (see Stage 2 relatedtrends file + confirmed again this round) — meaning even the entry signal that surfaced this candidate is suspect, independent of the competitive-saturation finding. |

(Competitive saturation and weak defensibility are already reflected in the low ADD scores above — not double-counted as a separate subtract to avoid over-penalizing.)

**Net score: 32.5 − 15 = 17.5 ≈ 18/100**

**Band: <50 → REJECT** (clear reject, not a borderline hold case).

## B. Risk Gate (§5)

1. Platform-revenue dependency ≥70% — **PASS/insulated**. Physical goods, no platform dependency.
2. Big-Tech roadmap overlap — **PASS/insulated**. N/A.
3. EU AI Act prohibited list — **PASS/insulated**. N/A, not AI.
4. Margin ≤0 if dependency API price rises — **PASS/insulated** in the literal API sense (lumber/materials commodity-cost risk is ordinary COGS risk, not a black-swan gate hit).
5. AI model deprecation — **PASS/insulated**. N/A.

**§5B API-dependency: N/A — explicit.** Pure physical-product concept as scoped. If a "community-curation app" or "LFL steward management tool" companion-software pivot (raised as an alternate angle in Stage 2) were pursued instead, standard SaaS/AI dependency gates would need separate evaluation — not applicable to the current physical-box framing.

**§5C Regulatory — PARTIAL HIT, localized.** Evidence:
- Zoning/permits are real but location-dependent: Chicago proposed (2023) requiring a public-way-use permit for Little Free Libraries on city-owned parkway property — [Block Club Chicago](https://blockclubchicago.org/2023/10/03/little-free-libraries-on-city-property-may-soon-require-permits/), [WTTW](https://news.wttw.com/2023/11/01/reprieve-little-free-libraries-after-city-council-delays-vote-measure-would-require) (vote was delayed/reprieved as of Nov 2023 — status should be treated as unresolved/evolving, not settled). Holly, MI conversely *exempts* qualifying installations from permits — [municipal code](https://codelibrary.amlegal.com/codes/holly/latest/holly_mi/0-0-0-9823).
- HOA approval is frequently required and is a documented friction point significant enough that Little Free Library maintains a dedicated FAQ on it — [LFL FAQ](https://littlefreelibrary.org/faq/how-do-i-get-my-homeowners-association-hoa-to-allow-a-little-free-library/).
- Segment exposed: installations on public right-of-way/city property in permit-active municipalities, and HOA-governed private communities without prior approval.
- Segment insulated: private-yard installations outside HOA jurisdiction (the majority default case); and critically, **any commercial angle limited to selling a build kit/plan shipped to the customer** — siting/permit/HOA risk then transfers entirely to the buyer, not the seller, which meaningfully de-risks a "sell kits" angle specifically (though that angle is still commercially saturated per Etsy evidence above).

**§5D Defensibility — CRITICAL FINDING, effectively dead for the "public bookcase" framing.** Evidence:
- Little Free Library (nonprofit, 501c3, St. Paul MN) has deep, hard-to-replicate network effects: 150,000-200,000+ registered installations (source discrepancy noted below), presence in 115-128 countries depending on source/date, a global charter-map/registry app, an official charter-sign system, and 15+ years of brand-building since 2009 — [Wikipedia](https://en.wikipedia.org/wiki/Little_Free_Library), [LFL history](https://littlefreelibrary.org/about/history/). Note: this round's ALA-adjacent search returned "150,000+ in 115-120 countries" while Stage 2's crossval file cited "200,000+ in 128 countries" — a real source/date discrepancy (likely different snapshot years or counting methodology) that should be flagged, not silently reconciled, per §4-2-9.
- This is a **FULL HIT at the "own the movement/registry" level** — no new commercial entrant can realistically out-brand or out-network-effect a 15-year-old, globally registered nonprofit standard for the *core "public bookcase" concept itself*.
- Per the CLAUDE.md Method D nuance and §5A partial-hit principle, this full hit blocks the *specific angle* of "brand/own a public book-sharing box concept," not necessarily every conceivable adjacent angle. This research pass explicitly checked for an unoccupied adjacent angle (per the CLAUDE.md 6-3 requirement to check before declaring an audience-wide NO-GO) and found:
  - **Kit/plan/custom-box sales**: already crowded — 1,000+ active Etsy listings (`Little Free Library Kit`, `Little Free Library Box`, `Custom Little Library`, etc.) — a real commercial layer exists but is itself saturated by long-tail small sellers, not a gap.
  - **LFL-steward management/maintenance tooling** (software angle raised in Stage 2): not evaluated in depth this round (would require its own Stage 1-3 pass as a distinct SaaS candidate; flagged as a genuinely different candidate, not scored here).
  - No other unoccupied angle was identified in this pass.
- **Honest verdict: this candidate, in the "public bookcase" physical-product framing, has no viable un-saturated commercial angle identified.** This is not softened — the evidence points to an effectively dead opportunity as scoped, consistent with the score (18/100, reject band).

## C. Demand Cross-Check (§6)

**Reddit retries (2 new queries, distinct from gaps.md-logged prior query "Little Free Library reddit community book sharing box neighborhood"):**
1. `reddit "little free library" steward problems vandalism theft maintenance` → returned results, but the only substantive source was littlefreelibrary.org's own article citing an internal steward survey (n=337: 70% little/no vandalism, 24% small incidents, 6% big incidents) — [source](https://littlefreelibrary.org/who-would-vandalize-a-little-free-library/). **No actual reddit.com thread text was retrieved** — this is organizational self-reported data, not independent community discussion.
2. `reddit neighborhood book box "free library" HOA permit not allowed` → returned LFL's own HOA FAQ and a Quora thread, again **no reddit.com original text**.
Both retries technically returned useful secondary evidence (vandalism-rate data, HOA-friction confirmation) but **failed the specific ask of retrieving original Reddit community text** — this is the 3rd/4th consecutive failure to get raw Reddit text for this candidate across Stage 2 + Stage 3.

**Substitute/community-request signal (non-Reddit, confirmed):**
- Nextdoor: [Nextdoor blog](https://blog.nextdoor.com/2017/03/15/neighbors-everywhere-build-little-free-libraries-with-nextdoor/) documents organic neighbor-driven demand (install requests, HOA negotiation support, replenishment drives) — a genuine dark-funnel-adjacent community signal, though it is Nextdoor's own promotional blog post about its platform, not neutral third-party reporting, and should be discounted somewhat for that reason.
- Etsy: 1,000+ live listings across multiple "Little Free Library" search variants confirms ongoing transactional demand for the *kit/build* commercial layer specifically (strengthens the WTP finding above, but for an already-crowded segment).

**Verdict: demand cross-check = partial confirmation** — real audience/community-behavior demand is strong and well-evidenced (arguably stronger than most candidates in this session, via the nonprofit's own scale), but (a) it channels toward the incumbent nonprofit and existing Etsy sellers, not toward an open gap, and (b) independent Reddit-originated discussion remains unconfirmed after 4 cumulative attempts.

## D. Market Size Recalculation (§7)

Attempted Census/community-development/library-association and industry-analog sources per task instruction:
- **American Library Association**: maintains extensive public-library statistics but **no ALA-specific dataset on Little Free Libraries or neighborhood book-box commerce was found** — [ALA Library Statistics](https://libguides.ala.org/librarystatistics). ALA's Movers & Shakers award (2013) recognized LFL's founders but this is recognition, not market data.
- **Little Free Library's own figures** (impact metrics, not commercial TAM): this search round surfaced "150,000+ registered in 115-120 countries" (2022 snapshot per Wikipedia/history page), which **differs from Stage 2's cited "200,000+ in 128 countries"** — flagged as an unresolved source/date discrepancy, not reconciled.
- **Adjacent commercial-market proxy attempted**: "Residential Outdoor Storage Products" market ($1.52-1.62B in 2022-2024 → $2.14B by 2032, ~3.5-4.0% CAGR, per GrandViewResearch/DataBridge/MarketResearchFuture — all report-mill sources, several on or adjacent to the §7 reject list e.g. Data Bridge, Market Research Future). This is judged **too broad/wrong-category to serve as a legitimate proxy** — it covers sheds and general outdoor storage, not book-sharing boxes; including it would be an inappropriate stretch analogy, so it is reported here only to show the search was attempted, not adopted as a market-size estimate.
- **Woodworking/DIY box-kit segment**: no Statista/IBISWorld-level data found; only Etsy/Walmart/Amazon retail listings (confirms product exists commercially, provides no $ market size).

**Honest conclusion, as flagged in the task as a likely outcome: there is NO commercial TAM for "public bookcase" as a category.** The only quantified figures available (150-200k+ installations, 115-128 countries, 500M+ books shared) are nonprofit **impact metrics**, not commercial market-size data, and cannot be converted into a bottom-up revenue estimate for a new entrant because the core activity (installing/using a free box) is non-monetized by design. The one real adjacent commercial layer identified (Etsy kit/plan sales) has no aggregate market-size figure available from any source, trusted or report-mill — only anecdotal "1,000+ listings" evidence of activity, not a dollar figure.

**Primary-source-confirmed: NO / N/A** — no commercial TAM exists to confirm; the nonprofit-impact figures are reasonably well-sourced (Wikipedia, LFL's own site) but are not market-size data and should not be mistaken for it.

## Access failures (Rule 1 format)
- [ ] `reddit "little free library" steward problems vandalism theft maintenance` — Reddit 원문 스레드 확보(Stage3 재시도) — reddit.com 원문 없음, littlefreelibrary.org 자체 서베이 데이터만 확보 — 2026-07-03
- [ ] `reddit neighborhood book box "free library" HOA permit not allowed` — Reddit 원문 스레드 확보(Stage3 재시도 2) — reddit.com 원문 없음, LFL FAQ·Quora만 확보 — 2026-07-03
- [ ] American Library Association / Census 등 "public bookcase" 상업적 시장규모 데이터 — §7 신뢰소스 확보 시도 — 니치 전용 상업 시장규모 데이터 자체가 존재하지 않음(비영리 임팩트 지표만 존재) — 2026-07-03
- [ ] LFL 등록 박스 수 소스 간 불일치(150k+/115-120개국 vs 200k+/128개국) 재확인 — 정확한 최신 수치 확정 — 두 수치 모두 LFL/Wikipedia 출처이나 스냅샷 시점 상이 추정, 원본 갱신일 대조로 해소 안 됨 — 2026-07-03
