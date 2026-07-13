# Gaps / Failures — Entry C-2: Community scan (r/LocalLLaMA + Hacker News)

Format: `- [ ] URL/query — purpose — failure reason (+ indexing-limitation vs no-demand judgment) — YYYY-MM-DD`

## WebSearch reddit.com indexing failures (tool limitation, NOT no-demand)

Tried >10 distinct query phrasings against r/LocalLLaMA content: `site:reddit.com r/LocalLLaMA quantization pain
frustrating`, `site:reddit.com r/LocalLLaMA "raspberry pi" LLM slow struggle`, `reddit LocalLLaMA GGUF
quantization tooling annoying broken`, `reddit LocalLLaMA on-device privacy deployment enterprise no cloud`,
`old.reddit.com r/LocalLLaMA quantization confusing which quant to use`, `reddit.com/r/LocalLLaMA imatrix
quantization calibration dataset confusing`, `reddit.com/r/LocalLLaMA/comments quantization` (and /edge device,
/raspberry pi, /privacy company variants), `LocalLLaMA reddit quantization "which quant" recommendation
confusion 2026`, `LocalLLaMA reddit jetson nano orange pi local LLM inference struggle`, `reddit LocalLLaMA
"fine-tuning" quantized model degraded quality complaint`, `reddit LocalLLaMA small business self-hosted LLM
cost cloud alternative`.

- [x] All of the above WebSearch queries — locate real r/LocalLLaMA thread bodies/comments — returned "No links
  found" or generic non-Reddit filler almost every time (one exception: an Android battery-drain query surfaced
  3rd-party blog summaries, not primary Reddit threads — the specific article, itsfoss.com/android-on-device-ai/,
  was subsequently identified and verified by the orchestrator during 규칙4 라운드6 결함수정, 2026-07-03) — **judgment: WebSearch indexing limitation, NOT
  no-demand.** Reasoning: r/LocalLLaMA is a large, highly active subreddit (500k+ members) with daily front-page
  posts on exactly these topics (confirmed once direct browser access was used — see reddit-localllama.md, which
  found 3 solid threads including a whole recurring "which quant is best" sub-genre spanning 3+ independent
  posts). WebSearch could not surface any of this despite it clearly existing. This matches the CLAUDE.md
  documented Reddit/forum indexing weakness — 2026-07-03.
- [x] `https://old.reddit.com/r/LocalLLaMA/...`, `https://www.reddit.com/r/LocalLLaMA/...` via WebFetch — direct
  fetch — **hard blocked**: WebFetch returns "Claude Code is unable to fetch from {old.,www.,}reddit.com" for
  every reddit.com host tried (not a 403/JS-render issue — the tool refuses the domain outright). Alternate
  method tried and successful: Playwright MCP (`mcp__playwright__browser_navigate` + snapshot) loaded these same
  URLs without any bot-block/CAPTCHA and returned full real thread/comment content (see reddit-localllama.md) —
  2026-07-03.

## Reddit access method correction (mid-task, per orchestrator instruction)

- [x] Continue r/LocalLLaMA deep-dives beyond the 3 threads already captured via Playwright — **RESUMED and
  completed via browsermcp** once the extension was restored (orchestrator notified 2026-07-03 ~20:53 that
  `mcp__browsermcp__*` tools were re-registered; confirmed via ToolSearch). All further Reddit browsing in this
  pass used `mcp__browsermcp__browser_navigate` / `browser_snapshot` exclusively, per instruction — Playwright
  was NOT used again for Reddit after the switch. — 2026-07-03 20:55.
- [x] Corroborate the "doctor wants local LLM for medical profession, nobody has built one" unmet-need pattern
  (found once, in the "I regret ever finding LocalLLaMA" thread, u/mambo_cosmo_ comment) across additional
  independent threads — **RETRIED via browsermcp, SUCCESS, strongly corroborated.** A reddit search for "doctor
  medical local model" surfaced 12+ independent posts over 2 years on the exact same theme (best-local-medical-
  model requests, medical RAG, medical fine-tunes, on-device medical note models, etc.), including one 8 days
  old. Opened two of these in full: "My patient received dangerous AI medical advice" (76 comments) contains a
  direct policy-angle comment calling for FDA rule changes "so that developers can build healthcare applications
  which use private/on-device LLMs and process protected health information"; "Has anyone found a good medical
  model?" contains a direct quote tolerating 1 token/sec local inference "if your goal is...absolute privacy."
  See raw/entry-c/reddit-localllama.md ("RESUMED via browsermcp" section) for full quotes/links/dates. — 2026-07-03.
- [x] Corroborate "enterprise/compliance on-prem no-cloud deployment" pattern with more than the one non-Reddit
  aggregator source (remio.ai, itself low-reliability) — **RETRIED via browsermcp, SUCCESS, strongly
  corroborated, plus found a SECOND parallel vertical (legal/compliance).** A reddit search for "law firm
  compliance on-premise air-gapped" surfaced 11 independent posts (규칙4 라운드2 수정: "13"으로 오기재됐던 것을 정정, 2026-07-03) (one only 25 days old), including "For those
  running local LLMs at work how do you actually prove to compliance that data isn't leaving?" — opened in full;
  contains the core pain statement verbatim from the OP plus a detailed community-crowdsourced manual workaround
  (firewall logs, packet captures, air-gap documentation, architecture diagrams, vendor attestation) that reads
  like a DIY spec for a "compliance-attestation package generator" product. See
  raw/entry-c/reddit-localllama.md for full quotes/links/dates. — 2026-07-03.

## Candidate 3 (폰/모바일 배터리 마찰) — 독립 DP 5개 미달 (규칙4 라운드6 결함수정으로 명시 등록, 2026-07-03)

- [ ] Candidate 3의 독립 DP는 2건뿐(Pi5 스레드 코멘트 1건 + itsfoss.com 기사 1건, 둘 다 규칙4 라운드6에서 URL·원문 확인 완료) — §4-2-4 기준(세그먼트당 5개 이상) 미달. "니치가 조용해서"가 아니라 "이번 조사에서 폰/모바일 전용 서브스레드를 추가로 못 찾아서"일 가능성 — Stage 1/Method D 진입 전 추가 DP헌팅(예: r/LocalLLaMA "phone" "mobile" "battery" 키워드로 browsermcp 재조사) 필요. — 2026-07-03

## Low-reliability source flagged (not used as strong evidence)

- [x] https://www.remio.ai/post/localllama-on-reddit-open-models-win-freedom-lose-simplicity — fetched via
  WebFetch successfully, but contains ZERO direct quotes, zero linked threads, zero usernames — appears to be
  AI-generated SEO/content-mill summary of "general vibes" about r/LocalLLaMA rather than reporting on actual
  verified posts. Not counted as an independent DP; only used as a directional pointer that was independently
  verified against the real thread ("I regret ever finding LocalLLaMA") via Playwright — 2026-07-03.
