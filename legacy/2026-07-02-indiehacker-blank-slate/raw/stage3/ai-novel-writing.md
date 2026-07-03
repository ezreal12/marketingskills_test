# Stage 3 Deep-dive Raw — Ai novel writing (Entertainment)

Date: 2026-07-03. All data from live WebSearch queries this session (no invented data).

## A. Weighted opportunity score

| Dimension | Score /10 | Weight | Weighted | Rationale |
|---|---|---|---|---|
| WTP | 8 | 25% | 2.00 | Two paying competitors confirmed: Sudowrite $1.8M ARR (2025, bootstrapped, getlatka.com), NovelAI/Anlatan LLC $5M revenue (2024, $15M valuation, cbinsights/getlatka). Both are subscription SaaS ($10-30/mo range per public pricing pages referenced in comparison blogs). Clear transactional intent. |
| Distribution access | 6 | 20% | 1.20 | Existing communities exist (r/nanowrimo, r/selfpublish, r/writingwithai referenced in comparison content) but direct fresh Reddit thread pulls this session returned "no links found" for several targeted queries (search index gap, not necessarily audience absence — see gaps below). ET-confirmed "Novel" related search volume 550K (Stage 2). No confirmed ≥10k owned community. |
| Competitive gap | 5 | 20% | 1.00 | Not a clean gap — two funded/revenue-generating incumbents (Sudowrite, NovelAI) plus "many comparison blogs" (Stage 2) indicate a moderately crowded niche already. Gap exists only in sub-niches (e.g., structure/outline tooling, workshop/community feature) not in "AI novel writing" broadly. |
| Solo-builder fit | 8 | 15% | 1.20 | Literal software candidate — MVP is an LLM API wrapper + editor UI, buildable solo in weeks (as instructed, scored literally). |
| Timing | 6 | 10% | 0.60 | Category is maturing, not emerging — incumbents already at $1.8-5M ARR with multi-year track records; window is "compete on features" not "get in early." |
| Pain freq x intensity | 6 | 10% | 0.60 | Writing a novel is a long, recurring effort (weeks-months), but per-session monetary intensity is moderate; author budget authority is real but low (see market-size section — most indie authors earn very little). |

**Weighted subtotal: 2.00+1.20+1.00+1.20+0.60+0.60 = 6.60 → normalized 66/100 (raw sum already on 0-10 scale x10 = 66)**

### SUBTRACT layer
- Support burden: none triggered — self-serve SaaS, no hand-holding needed.
- Infra complexity: none triggered — standard LLM API wrapper infra, well-understood ops.
- Niche too narrow: NOT triggered — bottom-up calc below shows category-level revenue in the $10-20M/yr range, large enough for a profitable solo SaaS niche player.
- Risk-gate hit: see §B — no full hit, but flagged caution (partial/moderate) for legal/IP risk — apply **-10** caution deduction for live litigation overhang (Authors Guild v. OpenAI ongoing; even though it targets model vendors not app-layer tools, if training-data restrictions tighten, downstream fine-tuned/wrapper products could face secondary exposure or model access disruption).

**Final score: 66 - 10 = 56/100 → Band: HOLD / needs validation** (not the 70+ "deep-dive priority" that Stage 2's "확인/CONFIRMED" audience-evidence label might have implied — audience-evidence confirmation and opportunity-score are different axes; this session's opportunity math lands it in HOLD due to already-present funded competition and legal overhang, not a rejection of audience existence).

## B. Risk gate

1. Platform dependency (≥70% revenue on one platform): PARTIAL. The product depends on one or more third-party LLM APIs (OpenAI/Anthropic/etc.) for core generation — not a single distribution platform (app store/social), so this doesn't trigger the "one platform" trigger in the store/social sense, but does trigger a related dependency concern captured in trigger #4/#5 below.
2. Big-Tech roadmap overlap: **PARTIAL HIT.** Google Gemini shipped "Gemini Storybook" (Aug 2025) — generates personalized illustrated storybooks with narration in 45+ languages (gemini.google/overview/storybook, fltmag.com, tech.yahoo.com, 2026). This is closer to children's-book/short-story generation than long-form novel writing, so it does not fully overlap "AI novel writing" (60k-100k word long-form fiction with continuity/plot tools), but it is a directional signal that consumer-facing big-tech storytelling features are being shipped free inside flagship chat apps. ChatGPT Canvas is positioned for "flexible canvas-based editing for longer-form creative work" (buildmvpfast.com, medium.com/@tonimaxx, 2026) — general-purpose, not novel-specific, but usable for the same job. **Exposed segment:** casual/short-form fiction users who could be satisfied by free ChatGPT/Gemini features. **Insulated segment:** serious long-form novelists needing continuity tools, character/plot bibles, story-structure tooling — underserved by generic chat canvases.
3. EU AI Act prohibited list: PASS — fiction generation is not on the prohibited-use list.
4. Margin collapse if dependency API raises prices: PARTIAL — if reliant on a single LLM vendor and that vendor raises API prices materially, margin is exposed; mitigated by multi-vendor routing (a solo builder can architect for OpenAI/Anthropic/open-weight fallback), so this is a design-mitigable risk, not existential.
5. Model deprecation risk / legal risk: **PARTIAL HIT, flagged as caution.** Authors Guild v. OpenAI class action (Grisham, Picoult, Baldacci, George R.R. Martin, et al., filed 2023) remains **active as of late March 2026, no settlement/judgment** (authorsguild.org, janefriedman.com, forensisgroup.com, 2026). Separately, Bartz v. Anthropic settled for $1.5B (training-data piracy, not fair-use of legally acquired books) — training on legally acquired books was ruled fair use by Judge Alsup in June 2025. Net effect: base model training-data legality is trending toward "fair use if legally acquired," which is actually a stabilizing signal, but the OpenAI fiction-specific suit is unresolved and specifically targets fiction-generation use cases — direct relevance to this candidate's core function.

**Overall risk-gate verdict: PARTIAL HIT (not auto-reject).** No full-segment kill; caution applied as a -10 SUBTRACT deduction above.

**Moat/defensibility check:** No evidence found of proprietary fine-tuning on published fiction, workshop/community features, or proprietary story-structure tooling being a differentiator claimed by Sudowrite or NovelAI in search results retrieved — both appear to be "LLM wrapper + writing-specific UI/prompts" plays. This confirms a **thin moat** for the category overall (both incumbents and a new entrant) — differentiation would have to come from UX/community, not defensible tech.

## C. Demand cross-check

- **G2**: Sudowrite has a G2 reviews page (g2.com/products/sudowrite/reviews) but WebFetch to it returned HTTP 403 (blocked) — could not retrieve exact review count/rating; search snippet only says "G2 shows a tiny number of reviews (weak evidence)." **Logged as access failure per Rule 1.**
- **Trustpilot**: Sudowrite = 25 reviews, 3.2/5 rating (trustpilot.com/review/www.sudowrite.com, accessed via search 2026-07-03). NovelAI = 1 review, 3.4/5 (trustpilot.com/review/novelai.net). Both counts are small — weak/thin review-volume signal industry-wide, consistent with a niche-but-real (not mass-market) category.
- **Dark funnel / Reddit**: Direct targeted WebSearch queries for r/writingwithai, r/selfpublish, r/nanowrimo threads returned **"No links found"** for this session (search index did not surface specific threads) — **logged as access/search failure per Rule 1**, needs browsermcp re-investigation per Rule 2 (not done in this task — out of scope, WebSearch/WebFetch only per task instructions). Independent qualitative complaint captured instead: reviewer content (nerdynav.com, amrytt.com, dreamgen.com Sudowrite-vs-NovelAI comparison blogs, 2025-2026) exists in volume, indicating real ongoing organic interest/comparison-shopping behavior even without direct forum-thread access this session.

## D. Market size — bottom-up calculation

**Corrected base figure (important correction to Stage 2 framing):** Publishers Weekly / Bowker data (publishersweekly.com "Book Output Topped Four Million in 2025", 2026-dated article, PRIMARY TRADE SOURCE — legitimate, not report-mill): **total US book output (all ISBN'd titles) was just over 4 million in 2025**; of that, **self-published titles rose 38.7% to more than 3.5 million (up from 2.5 million in 2024).** (Stage 2's "4.2M self-published titles" was imprecise — 4.2M is closer to total output; ~3.5M is the self-published subset. Corrected here.)

**Income context (ALLi 2025 Indie Author Income Survey, cited via publishersweekly.com and manuscriptreport.com, 2025):** committed full-time indie median income = **$13,500/yr**, but the same self-selected sample's **mean is >$80,000/yr** — long-tail distribution (a small % of authors earn a lot, most earn very little).

**BLS primary source (bls.gov/ooh, Writers and Authors, 2024-34 projections, accessed 2026-07-03):** median annual wage for writers/authors (traditionally employed) = $72,270 (May 2024); ~13,400 openings/yr projected; employment growth 4% 2024-2034 (slower-than-average growth) — this covers traditionally-employed writers, a different population from self-published indies, included for context only.

**Bottom-up calculation:**
- Self-published titles/yr: 3.5M (2025, Bowker/PW)
- Assume ~50% are novel-length fiction (desk estimate — self-pub includes nonfiction, children's, poetry, etc.; no primary breakdown found, flagged ⚠️ assumption) → 1.75M fiction titles/yr
- Assume average indie fiction author publishes ~2 titles/yr (desk estimate, common indie-author advice is 2-4/yr; flagged ⚠️ assumption) → ~875,000 unique indie fiction authors/yr
- Assume 5-10% of these would pay for a $20-30/mo AI writing tool (desk estimate given low median income of $13,500/yr — most cannot afford subscription tools, only the more serious/better-resourced segment; flagged ⚠️ assumption) → 43,750–87,500 paying users
- At $25/mo average (mid-point of $20-30 range) × 12 months: **43,750 × $300 = $13.1M/yr** to **87,500 × $300 = $26.25M/yr** → **category-wide bottom-up estimate ≈ $13M-$26M/yr total addressable revenue if fully captured across all players.**

**Convergence check against actual observed revenue:** Sudowrite ($1.8M ARR) + NovelAI ($5M ARR) = **$6.8M combined actual revenue** for the two named incumbents. This is **within the same order of magnitude** as the bottom-up category estimate ($13-26M) — the two incumbents together capture roughly 26-52% of the modeled category ceiling, which is plausible for a 2-player-dominant niche market with room for more entrants. **Not a ±15% precise match** (bottom-up is ~2-4x the two named incumbents' combined actuals), but directionally consistent — stated here as "**converges at order-of-magnitude level, not at ±15% precision**" per task instructions.

**Primary source found: YES.** Publishers Weekly (trade press, publishersweekly.com, 2026) for book output; BLS (bls.gov, government primary source) for traditional writer employment; ALLi Income Survey (industry association survey, 2025) for indie income distribution. No report-mill sources used for market-size figures in this section.

## Search queries used (for traceability)
- Sudowrite funding Crunchbase 2026
- NovelAI funding Crunchbase revenue
- OpenAI Google Anthropic "AI fiction writing" product roadmap novel
- Authors Guild lawsuit AI fiction generator copyright 2026
- Sudowrite G2 reviews NovelAI Trustpilot reviews count
- reddit r/writingwithai Sudowrite complaint OR praise 2026 (no results)
- reddit r/selfpublish AI writing tool novel opinion 2026 (no results)
- ChatGPT canvas creative writing feature novel Gemini storybook feature 2026
- Sudowrite users number revenue estimate
- Association of American Publishers self-published authors statistics 2026
- Bureau of Labor Statistics writers authors employment 2026 occupational outlook
- Publishers Weekly 4.2 million self-published titles 2025 median income $13,500

## Rule 1 — access failure checklist
- [ ] g2.com/products/sudowrite/reviews — get exact G2 review count/rating for Sudowrite — WebFetch HTTP 403 Forbidden — 2026-07-03
- [ ] r/writingwithai Sudowrite threads — dark-funnel demand signal — WebSearch returned 0 indexed results — 2026-07-03
- [ ] r/selfpublish AI writing tool threads — dark-funnel demand signal — WebSearch returned 0 indexed results — 2026-07-03
- [ ] r/nanowrimo AI writing threads — dark-funnel demand signal — not attempted separately this session (folded into r/writingwithai query which failed) — 2026-07-03
