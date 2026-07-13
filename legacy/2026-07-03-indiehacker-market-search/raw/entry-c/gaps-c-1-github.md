# Gaps/failures log — Entry C-1: GitHub OSS issue scan

- [ ] GitHub Discussions on ggml-org/llama.cpp, ollama/ollama, vllm-project/vllm — purpose: check for
  recurring pain themes in Discussions (separate from Issues) that might surface different/earlier signal
  than issue trackers — failure reason: Discussions search requires the GitHub GraphQL API; this
  environment's unauthenticated GraphQL rate limit is 0 requests/hour (`api.github.com/rate_limit` confirmed
  `graphql: {limit: 0, remaining: 0}`), so no GraphQL queries could be made at all. `gh` CLI (which could
  authenticate and query Discussions) is also not installed in this environment. — 2026-07-03

- [ ] `gh` CLI (`gh issue list`, `gh api`) — purpose: task instructions suggested using `gh` CLI as a
  convenience tool for this scan — failure reason: `gh` is not installed/on PATH in this environment
  (`command -v gh` returned nothing, exit code 1). Worked around by calling the same public GitHub REST API
  endpoints directly via `curl` (no auth required for public read), which returns equivalent data to what
  `gh` would show. — 2026-07-03

- [ ] Exhaustive keyword coverage per repo (e.g. "battery", "offline", "privacy", "on-device", "power
  consumption" as title-search keywords across all three repos) — purpose: broaden theme discovery beyond
  npu/vram/quantization/OOM keywords — failure reason: not a hard block, but a scope/time-budget tradeoff —
  unauthenticated GitHub search API is capped at 10 requests/minute, and each additional keyword × 3 repos
  consumes calls; prioritized keywords with strongest a priori link to the narrow quantization/edge-serving
  anchor (npu, vram, quantization, OOM) and reaction/comment-sorted general sweeps over exhaustive keyword
  coverage. Recommend a follow-up pass if more candidate volume is needed. — 2026-07-03

None of the above blocked the core deliverable — all three repos were scanned via issue search (reactions-
and comments-sorted general sweeps, which surface the highest-signal recurring themes regardless of keyword
choice) and multiple keyword-scoped searches, and multiple independent, well-evidenced recurring pain themes
were found and documented in the per-repo raw files with quoted excerpts.
