# Cluster: Runaway agent loops burning API cost / no deterministic loop-breaking

Accessed: 2026-07-03 via WebFetch (GitHub issue pages) + GitHub Search API

## Genuine independent bug reports (non-vendor)
1. langchain-ai/langgraph#6731 — "Agent infinite looping until recursion limit error is hit"
   Author: jacobreesmontgomery. Created 2026-01-30. State: closed (not planned).
   Quote: "Recursion limit of 20 reached without hitting a stop condition." Agent kept
   retrying failed DB queries; regression from v0.6.x to v1.0.6.
   URL: https://github.com/langchain-ai/langgraph/issues/6731
   Vendor flag: NO (genuine end-user bug report)

2. crewAIInc/crewAI#330 — "allow_delegation=True leading to infinite loop"
   Created 2024-03-08 (오래됨/stale — >12mo but issue theme still recurring in 2026, see below).
   State: closed. 12 comments.
   URL: https://github.com/crewAIInc/crewAI/issues/330
   Vendor flag: NO

3. microsoft/autogen#108 — "Infinite Loops"
   Author: adriangalilea. Created 2023-10-04 (오래됨/stale, but historically establishes
   the pattern is long-running/systemic, not new).
   Quote: "I got a few instances of infinite loops running the above with gpt4 ... A bunch
   of calls for no reason 💸" (referencing microsoft-autogen-experiments content_agent.py)
   URL: https://github.com/microsoft/autogen/issues/108
   Vendor flag: NO

4. crewAIInc/crewAI#6414 — "[FEATURE] Native deterministic guardrail to prevent infinite
   agent delegation and tool loops"
   Author: Devaretanmay. Created 2026-07-01. State: open.
   Quote: "One of the most expensive and frustrating failure modes in multi-agent Crews is
   the infinite loop ... Currently, these loops run indefinitely, burning thousands of
   dollars in LLM API credits before the user manually kills the process."
   Describes two failure modes: "Delegation Ping-Pong" (Agent A <-> Agent B loop) and
   "Tool Loop" (same tool call repeated).
   URL: https://github.com/crewAIInc/crewAI/issues/6414
   Vendor flag: AMBIGUOUS — author also filed a similar proposal on MervinPraison/PraisonAI
   (per WebSearch), suggesting a cross-repo "concept pitcher" pattern rather than a single
   organic user complaint; references own "Microloop" Rust project but no public repo/PyPI
   found via search. Treated as weak/uncertain single data point, NOT counted toward the
   5-DP independent threshold at full weight.

## Vendor self-promotion issues found (excluded from independent DP count, but corroborate
## demand — multiple unrelated small vendors independently building point-solutions for the
## exact same problem in the same ~3 month window is itself a signal worth noting)
- crewAIInc/crewAI#6219 "LoopHalter" — author Jacopos311, created 2026-06-18, promotes own
  PyPI package https://pypi.org/project/LoopHalter/ and repo
  https://github.com/Jacopos311/LoopHalter.git — 벤더 자기홍보, excluded from DP count.
- microsoft/autogen#7409 "Architecture Proposal: Deterministic Loop-Breaking via Topological
  State Machine" — author allornothingai, created 2026-03-16, states "my engineering firm
  (allornothingai) is ready to design and PR the deterministic loop-breaking engine" —
  벤더 자기홍보 (agency pitching services), excluded from DP count.

## Cross-repo vendor spam pattern noticed (excluded, flagged for transparency)
- agent-morrow posted near-identical "RFC: behavioral drift" issues on BOTH
  crewAIInc/crewAI#5155 (2026-03-28) AND langchain-ai/langgraph#7327 (2026-03-28), same day,
  both promoting own tool "compression-monitor"
  (https://github.com/agent-morrow/compression-monitor). This is ONE vendor promoting ONE
  product across 2 repos on the same day — counted as ONE data point (self-promo, excluded
  from community-signal DP count per Rule 4-2-5), not two independent signals.
  Vendor flag: YES (self-promo) for both.

## Assessment
"Runaway/infinite-loop agents burning API cost, no deterministic loop-breaking primitive in
the frameworks" is a recurring, cross-framework (langgraph + crewAI + autogen), cross-time
(2023 → 2026) pain point with 3 genuine non-vendor independent DPs (langgraph#6731,
crewAI#330, autogen#108) — meets the ≥2 independent source bar. The fact that at least 3
different solo builders (Jacopos311, allornothingai, agent-morrow-adjacent) are ALREADY
shipping point-solutions for this in 2026 is a competitive-crowding signal to weigh (Rule
4-2B tech-push / Method D consideration) even though none of them appear to have traction
yet (no stars/downloads data checked — gap).
