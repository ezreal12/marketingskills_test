# Opportunity Evaluation — Scoring, Timing, Risk & Demand Rubrics

Detailed rubrics referenced by `SKILL.md` sections 5–8. Exploding Topics shows **attention, competition, and capital** — it never shows **willingness-to-pay**. These rubrics turn raw ET readings into a ranked, risk-screened, demand-verified shortlist.

Provenance: distilled from a 5-agent web research pass (109+ searches, archived to `legacy/market-scan/synthesis/2026-06-30-indie-opportunity-scan/deep-research-synthesis.md` as of 2026-07-02) and an internal skill-improvement plan. Tag every unverified assumption `⚠️ ASSUMPTION` in outputs.

---

## 1. Weighted Opportunity Score — rank, don't just label

Replace binary ✅/⚠️/❌ verdicts with a score so candidates can be **ranked**. Score each dimension 1–10, multiply by weight, sum, normalize to 0–100.

### ADD dimensions (default weights, tuned for "fast first revenue" solo builder)

| Dimension | What it measures | Weight | How to read it |
|---|---|---|---|
| **Willingness-to-pay (WTP)** | Do people already pay for a similar tool? Commercial/transactional search intent? | 25% | Competitor paid plans exist (desk-verify price page); intent tags (§3) |
| **ODI under-service** | Importance + max(Importance − current Satisfaction, 0) | +to WTP | See §2 |
| **Distribution access** | Can you reach the buyer WITHOUT paid ads? | 20% | ET Channel Breakdown (screenshot) → dominant channel; existing community ≥10k |
| **PLG self-spread** | Does the product expose itself to non-users as it's used? | +to Distribution | See §4 |
| **Competitive gap** | No dominant player, OR the dominant player is angering users | 20% | ET brand vs non-brand; "[X] alternative" rising; forum "I wish…" |
| **Solo-builder fit** | Buildable by one person + matches the builder's unfair advantage | 15% | MVP ≤2–8 weeks; domain experience 3yr+ OR seeded audience 500+ |
| **Timing** | Is now the entry window? | 10% | T-Score (§3) — NOT gut feel |
| **Pain frequency × intensity** | Recurring pain + budget authority + bottom-up SOM turns a profit | 10% | Frequency×Intensity matrix (§2); price × 500–5,000 users = profitable? |

**🚨 "Solo-builder fit" must name the specific unfair advantage, not generic buildability (IMPORTANT).** A past session scored "white-label sourcing from a Chinese ODM factory, Amazon FBA path" and "MVP is an LLM API wrapper" as high solo-builder-fit (7/10 and 8/10) for a builder whose stated edge was LLM agent development + quantization/fine-tuning + edge LLM serving — neither score named that edge at all, because "any solo generalist could ship this" was scored as if it were the same thing as "this specific builder has an edge here." Those are opposite signals: broad buildability is a *floor* (does it disqualify the builder?), not a *score driver* — the highest scores on this dimension should go to candidates that **use a skill this builder has and most competitors don't**, and any score of 7+ must cite which named skill (from the builder's stated profile) is actually exercised, not just "buildable in N weeks."

**🚨 Distinguish broad/commodity skills from narrow/structural-moat skills (IMPORTANT).** In that same session, "AI interview practice" (56) and "AI novel writing" (55) both matched the builder's *broad* skill ("LLM agent development") but got capped by risk-gate PARTIAL HITs the moment Method D was re-checked — funded competitors (Cluely, $20.3M Series A led by a16z; Interviewing.io, $13M cumulative) and Big Tech feature encroachment (LinkedIn's native AI interview coaching; Google Gemini Storybook / ChatGPT Canvas) were sitting right there. **A broad AI/LLM skill match is not a positive signal by itself — it may mean the candidate sits in the most heavily-funded, most crowded part of the market right now**, since every other builder with the same broad skill is searching the same space. A *narrow* skill (e.g., quantization, on-device/edge serving) is more likely to be a genuine structural moat, because it lets you do something cloud-funded competitors structurally cannot replicate (on-device processing for privacy-sensitive orgs that a cloud SaaS like Otter/Krisp/Sonix can never offer, by business-model construction — not just by not having built it yet). A score of 7+ on this dimension must state *why* the named skill is a structural moat (competitors can't replicate it even if they wanted to), not merely that the skill is *used*.

> "Most rubrics only add points — this is a fatal flaw." A candidate can score high on upside and still be a landmine. Subtract:

| Landmine | Deduction trigger |
|---|---|
| **Support burden** | Heavy hand-holding / human-in-the-loop per customer |
| **Infra complexity** | Ops burden a solo builder can't sustain |
| **Niche too narrow** | Total payers too few for a bottom-up profit (fails §2 SOM test) |
| **Any Risk-Gate hit** | See §5 — a gate hit is an auto-reject, not a deduction |

`⚠️ ASSUMPTION` — suggested deduction magnitude is **−10 to −20 points per landmine, tune to taste**. This range is not sourced from the research; it is a default the builder sets. The research establishes only that a subtract layer must exist ("adding only is a fatal flaw"), not the size of each deduction.

### Bands
- **70+** → deep-dive priority
- **50–70** → hold / needs one more validation
- **<50** → reject
- Weights are subjective — adjust per goal (e.g., raise WTP + Distribution for fastest revenue).

---

## 2. Demand-quality rubrics

### 2A. ODI Opportunity Score (Outcome-Driven Innovation, Tony Ulwick)
```
Opportunity = Importance + max(Importance − Satisfaction, 0)
```
- High Importance + Low Satisfaction = **under-served, high-value** = best opportunity.
- Adds the **satisfaction** axis the raw pain-frequency read lacks.
- Example: "detect AI-generated fake video" = high importance, low satisfaction (few good tools) → high opportunity; "write a résumé" = high importance, high satisfaction (many good tools) → low opportunity.

### 2B. Pain Frequency × Intensity matrix
```
               Intensity LOW            Intensity HIGH
Frequency HIGH  Vitamin Zone            Sweet Spot  ★  (subscriptions live here)
                (nice-to-have,          (recurring + urgent = pays monthly)
                 rarely pays)
Frequency LOW   Dead Zone               Hair-on-Fire
                (ignore)                (rare but so urgent it pays NOW —
                                         e.g. got hacked, got sued)
```
Do not discard Hair-on-Fire just because frequency is low. A subscription needs recurring pain **or** acute urgency + budget authority.

### 2C. Struggling Moment + Four Forces (JTBD switch)
People buy when they **can no longer tolerate** the pain. At the switch moment four forces act:
- **Push** (current way is painful) + **Pull** (new thing is attractive) → drive switch
- **Habit** (inertia) + **Anxiety** (fear of the new failing) → block switch

Ask per candidate: *what is the concrete moment the customer leaves the current solution?* This is the individual-level trigger (NFX 3-force / T-Score cover the market-level trigger).

---

## 3. Timing — the T-Score (quantify "too early / too late")

Replace gut-feel "Why now?" with a number. **Source formula:** `T-Score = (MRS × DI) ÷ CAC-volatility`.

### Step 1 — MRS (Market Readiness Score): weighted average of 7 signals, each scored 1–10

| Signal | Weight | Score = 1 | Score = 10 |
|---|---|---|---|
| Search trend | 15% | <500 monthly searches | >50K + 100% YoY |
| Funding velocity | 15% | 0–2 companies / <$5M | >20 companies / $500M+ |
| Competitive density | 15% | 0–2 competitors | >20 competitors (11–20 is optimal, ~7–8) |
| Customer sophistication | 20% | needs 2 hr+ education | expert comparison-shopping / <1 mo to decide |
| Infrastructure maturity | 15% | build from scratch | 50+ ready integrations |
| Media attention | 10% | no coverage | 50+ articles/yr |
| Regulatory clarity | 10% | no framework | mature compliance |

Weights sum to 100%; **MRS ∈ [1, 10]**.

### Step 2 — full T-Score and bands
`T = (MRS × DI) ÷ CAC-volatility`, where **DI** = demand intensity and **CAC-volatility** = month-to-month CAC swing.

**Bands** (source): **T < 8** = too early (≈70% fail) · **T 8–12** = borderline (≈45% success) · **T 12–20** = optimal fast-follower window (≈78% success) · **T > 20** = late (≈52% success).

`⚠️ ASSUMPTION / source gap` — the source states the T formula and bands but does **not** specify numeric scales for DI or CAC-volatility, so the full T cannot be computed desk-only without CAC data. **Desk proxy:** use the MRS score on its native 1–10 scale as the timing signal — **MRS ≥ 7 = strong timing · 4–7 = borderline · < 4 = weak** — and reserve the full T bands (which need DI + measured CAC-volatility) for when that data exists via `customer-research`. Do not force a 1–10 weighted MRS into the >8/12/20 T bands; they are different scales.

- In AI, the fast-follower window is only **6–12 months**; a T < 8 AI category risks the platform finishing market education, then commoditizing it.
- Cross with ET: a topic can be **Exploding yet late** (exploding = already crowded — the ET Paradox). Exploding growth alone is NOT a green light.

### Search intent classification (feeds WTP)
Tag the candidate's driving keywords:
- **Informational** ("how to", "what is", "tutorial") — huge volume, ~<1% landing conversion. Learning demand ≠ buying demand.
- **Commercial** ("best X software", "X vs Y", "alternative to X") — evaluating vendors, 2–5%+ conversion.
- **Transactional** ("buy", "pricing") — ready to pay.
- **Navigational** (brand name) — already knows the brand.

ET volume does not tell you intent — infer it from the modifiers. Reward commercial/transactional; discount pure informational. "[X] alternative" rising = churning customers = an entry point.

---

## 4. Distribution & PLG

### 4A. Distribution-before-product
Before selecting an opportunity, confirm a reachable audience **already exists**: a ≥10k-member subreddit/community, a newsletter/influencer covering the niche, or a prior Product Hunt success in the category. No gathering place = nowhere to launch.

### 4B. Channel Breakdown → channel strategy (screenshot the chart)
| ET dominant channel | Distribution move |
|---|---|
| Reddit | Subreddit participation, community-led |
| YouTube | Video SEO, demo content |
| LinkedIn | Founder content, B2B outreach |
| TikTok | Short-form demo (B2C) |
| Google Search | SEO + "alternative to" pages |
Then **cross with the builder's own channel strength** — "YouTube dominant but the builder has no channel" = distribution mismatch flag.

### 4C. PLG self-spread test
- Is the user's output shared externally? (e.g. Calendly link exposes Calendly on every send)
- Do non-users discover the product through a user's output?
- Marketplace-embedded distribution (Shopify/Notion/Chrome store)?
High self-spread lowers CAC — decisive for a solo builder.

### 4D. Distribution failure checklist (avoid)
Lives beside the workflow, not inside it · vague ICP · 7 channels at once · $9/mo price trap (needs ≥$49–99/mo for solo economics) · no channel/audience before launch · no answer to "why this over ChatGPT/the incumbent?".

---

## 5. Risk Gates — kill one-shot-death candidates early

### 5A. Black-swan gate (ANY hit = auto-reject)
1. **≥70% of revenue depends on one platform** (TikTok, Apple/Google store, one social API)
2. **Overlaps a Big-Tech published roadmap** (about to be bundled free)
3. **On the EU AI Act prohibited list**
4. **Margin goes ≤0 if the dependency API raises prices**
5. **The AI model it depends on risks deprecation**

**Partial vs. full hit (added, IMPORTANT) — this distinction cost multiple verification rounds to discover ad hoc in a past session; codify it up front instead of rediscovering it each time.** A hit is only a true auto-reject when it applies to the ENTIRE addressable segment with no carve-out. If the overlap only touches a subset — e.g. a Big-Tech roadmap overlap hits only the enterprise/consumer-companion slice of the audience while the developer/regulated-industry slice is insulated — classify it as a **partial hit**, not an auto-reject: fold it into the ADD/SUBTRACT score as a caution instead. Document explicitly which customer segment is exposed vs. insulated, with evidence (not just asserted). Applying the gate at the whole-candidate level when the actual hit is segment-limited is itself a scoring error — the binary framing of "ANY hit" must not be allowed to collapse this distinction. The same principle applies one level up, at the audience-selection stage (CLAUDE.md Rule 6-3 Method D): a funded competitor kills the specific product angle it occupies, not the whole audience — check whether an unoccupied angle remains before discarding the audience entirely.

### 5B. API-dependency score
Full reliance on one OpenAI/Anthropic API = high risk. Real events: OpenAI 11 incidents in 28 days (2026-01); Assistants v1 shutdown (2024-12); Sora shutdown (2026-04). Mitigate with a multi-model abstraction layer + proprietary data pipeline. Compound SLA: two 99.9% dependencies chain to 99.8% (~17.5 hrs/yr downtime); p99 agent-loop cost can be 80× the median.

### 5C. Regulatory classifier
- Most indie SaaS (productivity/analytics) = **minimal risk** → low burden.
- Hiring / credit / healthcare / insurance AI = **high risk** → avoid, OR compliance itself becomes the moat.
- EU AI Act high-risk obligations deferred to **2027-12-02**.

### 5D. Defensibility roadmap (Motte-and-Bailey)
> "Code and features are no longer a moat — AI clones 3 months of work in 1–3 days."
- **Bailey (enter fast)**: distribution speed, brand, community.
- **Motte (fortify)**: workflow embedding, accumulating data, ecosystem integration depth.
Score whether a real moat can be stacked *after* entry — a features-only story fails here.

---

## 6. Demand Cross-Check — verify real demand OUTSIDE ET

ET is supply/attention-side only. After ET surfaces a candidate, verify demand with **free web research (WebSearch / subagents — not ET, not paid tools)**:

- **G2 / Capterra** review count & growth = strongest short-term buying-intent signal (someone actively evaluating vendors is on a shortlist).
- **Job postings** trend = companies allocating budget (catches B2B demand ET can't see even at zero search volume).
- **Dark Funnel** — roughly 72% of B2B buyers start in Slack/Discord/peer networks (dark-funnel marketing research; directional figure, not a primary-source stat), invisible to search. Relatedly, Gartner finds ~61% of buyers prefer a rep-free experience. Check the relevant community for genuine, unprompted discussion.

### Demand validation ladder (end of deep-dive)
Strongest signal is money changing hands:
1. Fake-door landing → **15%+** click-to-signup = real interest
2. Concierge / pre-sale → **3 of 10** pay = real demand
3. Mom Test — ask about **past behavior**, never future intent.

---

## 7. Trusted market-sizing sources (whitelist)

Build **bottom-up first** (price × ICP count × frequency), then cross-check **top-down within 15%**.

- **Trust**: Statista · IBISWorld · U.S. Census · Crunchbase · Gartner / McKinsey · SEC 10-K · industry associations.
- **Reject** as a sole source (report-mill / low-quality estimate): DataIntelo · Intel Market Research · Cognitive Market Research · Maximize · Data Bridge · Market Research Future · datainsightsmarket · Global Growth Insights.
- A market size from a report-mill + a single blog stat = **not enough** to justify a "build it" verdict. (This is exactly what made the deepfake pick fail its own rubric.)

---

## 8. Advanced frameworks (apply at deep-dive only)

- **PMF 4-signal convergence** — Desirability + Retention + Economics + Organic Pull; ask "can this converge to PMF?" before committing.
- **Spreadsheet-replacement scan** — a workflow step still run in Excel = an indie-SaaS opening.
- **Vertical selection** — "boring vertical" + workflow depth retains 91% vs 78–85% horizontal.
- **Freemium vs Trial** — TTV < 1 hr → Freemium; TTV > 1 hr → Trial.
- **Billing model** — hybrid (base subscription + usage overage) led growth in 2025 (~21% uplift); solo economics need ≥$49/mo.
