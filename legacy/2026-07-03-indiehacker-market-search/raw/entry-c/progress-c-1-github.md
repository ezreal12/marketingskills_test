# Progress Log — Entry C-1: GitHub OSS issue scan (llama.cpp / ollama / vLLM)

Purpose: Source recurring unresolved pain patterns from GitHub issues/discussions on llama.cpp, ollama, vLLM
for a niche-deep-tech-skill candidate sourcing pass (quantization / edge-serving anchor). Rule 5 compliant —
raw backups + this live progress log maintained as work proceeds.

Note: `gh` CLI not available in this environment (checked 2026-07-03 20:32, exit 1 / not found).
Used `curl` directly against the public, unauthenticated GitHub REST API
(`api.github.com/search/issues`, `api.github.com/repos/{owner}/{repo}/issues/{n}`) instead — same data `gh
issue list`/`gh api` would have returned, just via raw HTTP. Rate limits observed: search=10 req/min,
core=60 req/hr, unauthenticated — paced with `sleep` between search calls to stay under limit.

- [x] llama.cpp (ggml-org/llama.cpp) — 완료 — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/github-llamacpp.md — 2026-07-03 20:36
- [x] ollama (ollama/ollama) — 완료 — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/github-ollama.md — 2026-07-03 20:39
- [x] vLLM (vllm-project/vllm) — 완료 — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/github-vllm.md — 2026-07-03 20:41


All three projects scanned. See candidates-c-1-github.md for synthesized candidate list and gaps-c-1-github.md for access failures.
