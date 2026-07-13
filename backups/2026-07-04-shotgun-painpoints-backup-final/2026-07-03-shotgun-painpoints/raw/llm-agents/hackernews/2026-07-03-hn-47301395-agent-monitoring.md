# HN: "Ask HN: How are you monitoring AI agents in production?" (id=47301395)

URL: https://news.ycombinator.com/item?id=47301395
Accessed: 2026-07-03 via WebFetch
Date: undated in extract, but item id 47301395 is a recent (2026) HN id — treat as 최신 (recent, exact date unconfirmed — 날짜미상 for exact day, but ID range implies mid-2026)

## OP (jairooh) — VENDOR SELF-PROMO FLAG: YES
"no visibility into what the agent did step-by-step, surprise LLM bills from untracked token
usage, risky outputs going undetected, and no audit trail for post-mortems." Cites incidents
where Claude/Replit agents caused data loss. Author is building "AgentShield" — an
observability SDK (execution tracing, risk detection, cost tracking, human approval gate).
EXCLUDED from independent community DP count (vendor/product-builder framing the problem to
promote own SDK) — but see other commenters below who independently corroborate.

## Comments (genuine community members, not obviously vendor except noted)
- chirdeeps: "observability and governance cannot live inside the agent framework" — needs
  "an independent execution layer that sits between the agents and your business systems"
  for unified auditing across fragmented stacks. Vendor flag: unclear/no product named — NO.
- zippolyon: real gap is understanding *why* agents deviate from plans: "at step T, the
  agent's stated intent was Z, but it executed W instead" — wants intent-vs-execution diffing,
  not just step logging. Vendor flag: NO.
- mej2020: mentions third-party "Lava" (API gateway logging + pre-funded spend keys with hard
  budget limits) — mentions a product but not clearly the poster's own; treat as
  product-mention, not self-promo (uncertain, lower confidence).
- dreadpirates: recommends policy-based spend controls ("evaluates budget, intent, history")
  vs. blunt per-call rate limits. Vendor flag: NO.
- Horos: agents should generate scripts for human review rather than directly touch prod.
  Vendor flag: NO.
- verdverm: suggests OTEL & LGTM stack + guardrails (existing infra, not a pitch). NO.
- al_borland: "I can't imagine giving an agent access to production." — skeptical/reliability
  concern, general sentiment. NO.
- zarathustra333: recommends "Braintrust" (existing 3rd-party eval/observability tool,
  not self-promo). NO.

## Relevance
Strong independent corroboration (chirdeeps, zippolyon, dreadpirates, Horos — 4 distinct
non-vendor commenters, different framing angles) of BOTH clusters already found in GitHub:
(1) observability/step-visibility gap, AND (2) cost/spend-control gap (untracked token usage
/ no budget guardrails) as a DISTINCT but related sub-pain: "no policy-based spend control /
budget guardrail at the framework level, only blunt step-count limits."
