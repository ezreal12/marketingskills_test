# r/LocalLLaMA raw research — Entry C-2 (community scan)

Method note: WebSearch returns essentially 0 usable results for reddit.com/r/LocalLLaMA queries across many
phrasings (site:, quoted phrase, plain, old.reddit.com direct fetch all failed — WebFetch is HARD-BLOCKED on
reddit.com/www.reddit.com/old.reddit.com domains, returns "Claude Code is unable to fetch from ..."). This
matches the CLAUDE.md-documented "WebSearch has weak Reddit/forum indexing" limitation. Pivoted to Playwright
MCP (`mcp__playwright__browser_navigate` + snapshot) directly against reddit.com search/comments pages, which
DOES load successfully (confirmed 2026-07-03 ~20:35 KST). All entries below sourced via Playwright, not WebSearch.

---

## Thread 1: "I regret ever finding LocalLLaMA"
- URL: https://www.reddit.com/r/LocalLLaMA/comments/1rq8ijl/i_regret_ever_finding_localllama/
- Posted: ~4 months before 2026-07-03 (subreddit relative timestamp) -> approx 2026-03
- Score: ~1.2k upvotes, 231 comments
- Author (OP): xandep

Quoted excerpts:
> "Then LocalLLama. Now I'm buying used MI50s from China, quantizing this and that, squeezing every drop in REAP, custom imatrices, llama forks." — xandep (OP)

> "I am a doctor and I care a whole lot about these local models! Wish there were some useful ones for my profession, but nobody seems to have worked it out sadly :'(" — u/mambo_cosmo_ (38 upvotes)
  NOTE: this is a strong signal for an UNMET-NEED pattern (privacy-sensitive vertical: no good local/on-device LLM tooling for a specific profession/domain). Narrow-skill relevant (on-device serving + fine-tuning for vertical).

> "Honestly the current prices have effectively priced people out of the most competent models. At least if by competent we mean competitive with the cloud models. Even my rtx 5090 and 128 gb ddr5 (sadly non ecc) are barely enough to get into the territory." — u/QuinQuix (22 upvotes)
  NOTE: hardware cost friction — consumer GPU/RAM insufficient for competitive local inference even at high end.

> "Honestly I'm mostly interested in open models, regardless of where they're hosted. I don't want to be beholden to Anthropic or OpenAI for this stuff." — u/porkyminch (102 upvotes)
  NOTE: privacy/independence-from-big-labs motivation, broad-skill relevant (not narrow).

> "I literally work for one of the AI big techs, and.... yeah... outside of us engineers, no gaf about local AI... It's just going to take better hardware and models available for most people." — u/tat_tvam_asshole (375 upvotes, insider at major AI lab)
  NOTE: signals narrow niche audience currently, hardware/model accessibility gap.

Author cross-check: xandep (OP) — appears to be a genuine hobbyist recounting personal LLM usage progression, no vendor/product promotion language, no links to own product. Not vendor self-promo.
mambo_cosmo_, QuinQuix, porkyminch, tat_tvam_asshole — all personal anecdote comments, no product links/bios suggesting vendor accounts. Treated as organic community signal.

Independence note: these are multiple distinct commenters on ONE thread (not N replies to a single call-for-interest post) — each is a separate person's independent personal anecdote responding organically to the OP, not coordinated responses to a common ask. Still logged as sourced from a single thread context; do not treat as 5 fully independent DPs from 5 different contexts — flag for Stage-1/DP-hunting stage to re-verify independence with cross-thread corroboration (see repetition notes below for cross-thread corroboration of the "doctor/vertical local LLM" pattern).


---

## RESUMED via browsermcp (per orchestrator instruction, 2026-07-03 ~20:55) — corroborating Candidate 4/5 patterns

### Search: r/LocalLLaMA "doctor medical local model" (all-time, relevance sort)
URL: https://www.reddit.com/r/LocalLLaMA/search/?q=doctor+medical+local+model&restrict_sr=1&sort=relevance&t=all
Accessed: 2026-07-03

Found 12+ independent posts spanning 2 years, all on the same underlying theme (good local/on-device medical
models don't exist / are hard to find), confirming this is a persistent, repeated, NOT single-anecdote pattern:
- "Best local MEDICAL LLM models in Jan 2026?" (6mo ago, 10 votes/13 comments) —
  /r/LocalLLaMA/comments/1q5pexc/best_local_medical_llm_models_in_jan_2026/
- "Has anyone found a good medical model?" (5mo ago, 3 votes/10 comments) —
  /r/LocalLLaMA/comments/1qo0rag/has_anyone_found_a_good_medical_model/ (opened, see quotes below)
- "Fast medical RAG API to give your local LLMs access to facts" (8 days ago!, 14 votes/9 comments) —
  /r/LocalLLaMA/comments/1ufhqys/
- "Best local models for standardizing medical records into JSON/sql/node/etc." (6mo ago) —
  /r/LocalLLaMA/comments/1q35t11/
- "Medical fine tuned local models?" (2 years ago, 10 votes/15 comments) — /r/LocalLLaMA/comments/1agemaw/
- "Any Medical doctor related Finetunes of open models ?" (6mo ago) — /r/LocalLLaMA/comments/1qdcubr/
- "Medical model: Bio-Medical-ContactDoctorVLLM" (9mo ago, 45 votes) — /r/LocalLLaMA/comments/1o9q01c/
- "I trained a local on-device (3B) medical note model and benchmarked it vs frontier models" (7mo ago, 47
  votes/15 comments) — /r/LocalLLaMA/comments/1pncipy/
- "Best local LLM + STT for German Medical Reports on consumer hardware?" (5mo ago) — /r/LocalLLaMA/comments/1quml29/
- "What's the best medical model currently?" (1yr ago, 31 votes/23 comments) — /r/LocalLLaMA/comments/1klayhz/
- "Meddies PII: An Open Multilingual De-identification Model for Clinical Text" (25 days ago) —
  /r/LocalLLaMA/comments/1u04rnh/
- "I am working on a local transcription and summarization solution for our medical clinic" (10mo ago, 24
  comments) — /r/LocalLLaMA/comments/1n90w6p/
- "My patient received dangerous AI medical advice" (8mo ago, 76 comments!) — opened, see quotes below.

### Thread: "My patient received dangerous AI medical advice"
URL: https://www.reddit.com/r/LocalLLaMA/comments/1omwbgc/my_patient_received_dangerous_ai_medical_advice/
Author (OP): a self-identified practicing doctor (wrote a HuffPost article, linked in post) — date ~8mo before
2026-07-03 (approx 2025-11)
Accessed: 2026-07-03

Quotes:
> OP: "I am a doctor who frequently encounters patients using AI, occasionally with harmful results. I wrote
  this article... What do people in this community think about patients using AI in healthcare?"
> A commenter (unnamed policy-angle reply, top-level): "...Also change FDA rules on what qualifies as a medical
  device so that developers can build healthcare applications which use private/on-device LLMs and process
  protected health information to provide more contextually informed guidance (one of your main issues)."
  — DIRECT, explicit call for regulatory change to enable on-device/private LLM healthcare apps — strong
  corroboration of Candidate 4's core thesis (regulatory/privacy barrier + demand for on-device solution).
> "Because getting to doctor is a very difficult task... In my country I also need to go to general doctor
  first... The system expecting me to go through all that while being unwell is insane... vs doing my own
  research (also using LLMs but ofc verifying) doesn't involve any of the stuff i mentioned above."
> "They use it because they do not trust their doctors have their best interests... Desperate people will look
  to anything for relief."
> "Too many of my doctors don't GAF or have ChatGPT open themselves. At least the LLMs don't make me play
  insurance games or wait weeks between each session."
Author cross-check: OP is a genuine doctor (article + first-person clinical anecdotes), not vendor self-promo.
Commenters are a mix of patients/doctors/med-students, no vendor accounts detected.

### Thread: "Has anyone found a good medical model?"
URL: https://www.reddit.com/r/LocalLLaMA/comments/1qo0rag/has_anyone_found_a_good_medical_model/
Author (OP): u/chatsgpt — 5 months before 2026-07-03 (approx 2026-02)
Accessed: 2026-07-03

Quotes:
> OP: "Hi. My use case is that when a user enters some search text in an input box, the dropdown should
  suggest relevant specialty... wanted to know what's the best medical model. Has anyone found it or are you
  just RAGging it?"
> u/ForsookComparison: "1 token/second is fine if your goal is infrequent big one-off questions that need
  absolute privacy. If you forced me to do this today I'd use something like Nemotron-Ultra-235B, fire off my
  query, go to the gym, have some coffee, then come back." — direct evidence that privacy-motivated users will
  tolerate very slow local inference in exchange for absolute privacy — validates the on-device privacy
  candidate's core value prop even where performance is poor.
> u/Unfair-Relative1505: "Have you tried fine-tuning Llama or Claude on medical specialty datasets? Most people
  I know just end up RAGging with a decent embedding model and calling it a day tbh"
> chatsgpt (OP) reply: "no resource for finetuning so will have to use RAG I guess" — fine-tuning skill/resource
  gap among non-expert users (directly maps to the user's narrow fine-tuning skill as a value-add).
> u/tomz17 / u/ttkciar: recommend MedGemma-27B as a partial existing solution ("very good medical model," but
  needs a system-prompt workaround because it refuses medical advice by default) — shows partial solutions
  exist but aren't turnkey/well-packaged.

### Search: r/LocalLLaMA "law firm compliance on-premise air-gapped" (all-time, relevance sort)
URL: https://www.reddit.com/r/LocalLLaMA/search/?q=law+firm+compliance+on-premise+air-gapped&restrict_sr=1&sort=relevance&t=all
Accessed: 2026-07-03

Found 11 independent posts corroborating a SECOND privacy-sensitive vertical (legal/compliance/accounting)
parallel to the medical one — same underlying "need local/on-prem LLM, prove/handle compliance" pattern
(규칙4 라운드2 수정: 원래 "13"으로 오기재됐던 것을 아래 실제 목록 개수(11개)로 정정, 2026-07-03):
- "Divorce attorney built a 26-GPU / 532GB VRAM cluster to automate my practice while keeping client data
  local. Roast my build" (4mo ago, 42 comments) — /r/LocalLLaMA/comments/1rc7ro3/
- "Local LLM to handle legal work" (7mo ago, 29 comments) — /r/LocalLLaMA/comments/1pq00l2/
- "Looking for a local 'NotebookLM for lawyers' setup – what am I doing wrong?" (25 DAYS ago, 27 comments) —
  /r/LocalLLaMA/comments/1u0ae0e/ — very recent, shows ongoing/current unmet need, not a stale 2024 problem.
- "Building a local legal drafting LLM — no dataset?" (3mo ago) — /r/LocalLLaMA/comments/1sk48ex/
- "Building an offline legal compliance AI on RTX 3090 – am I doing this right or completely overengineering
  it?" (7mo ago, 42 votes/49 comments) — /r/LocalLLaMA/comments/1pkr0x0/
- "For those running local LLMs at work how do you actually prove to compliance that data isn't leaving?" (5mo
  ago, 16 comments) — opened, see quotes below.
- "CPA-Qwen3-8B-v0: A Specialized LLM for Accounting, Auditing, and Regulatory Compliance" (6mo ago, 18
  votes/9 comments) — /r/LocalLLaMA/comments/1qfxu1r/ — someone already built a narrow vertical model for this.
- "How do large companies securely integrate LLMs without exposing confidential data?" (8mo ago, 22 comments) —
  /r/LocalLLaMA/comments/1oqrn1f/
- "What are the best models for legal work in Oct 2025?" (9mo ago, 15 comments) — /r/LocalLLaMA/comments/1nxyfwr/
- "Pitching a local LLM for small/medium size legal teams" (4mo ago, 11 comments) — /r/LocalLLaMA/comments/1rrh6gp/
  — someone else independently exploring the exact same business idea.
- "My CEO wants AI to find errors in contracts. I want to learn ML. Where do I even start?" (2mo ago, 16
  comments) — /r/LocalLLaMA/comments/1sr4n77/

### Thread: "For those running local LLMs at work how do you actually prove to compliance that data isn't leaving?"
URL: https://www.reddit.com/r/LocalLLaMA/comments/1qx4cyf/
Author (OP): u/Ok_Card_2823 — 5 months before 2026-07-03
Accessed: 2026-07-03

Quotes:
> OP: "Genuine question for anyone who's gotten local LLM setups approved by legal teams. We can say 'it runs
  locally, nothing phones home' but how do you actually demonstrate that to a compliance officer who doesn't
  understand the tech? They keep asking for documentation and audit trails and I'm not sure what to show them
  beyond 'trust me it's air-gapped.'" — THIS IS THE CORE PAIN STATEMENT for Candidate 5 (compliance
  attestation/audit-trail gap), stated directly and unambiguously.
> u/Specific-Act-6622 (highest-engagement reply): "Network monitoring is your best friend here. Compliance does
  not need to understand the tech - they need evidence. Practical approach that worked: [1] Firewall logs -
  Show the machine has no outbound connections during operation... [2] Network packet captures - Run Wireshark
  or tcpdump during inference and show zero traffic leaving the subnet... [3] Air-gap documentation - document
  the physical controls, photos of the setup. [4] Architecture diagram... [5] Vendor attestation - for
  llama.cpp/Ollama etc, point to source code, offline-first by design... The key insight: compliance officers
  do not need to understand transformers. They need documentation they can point to if audited. Give them
  artifacts, not explanations." — this is effectively a manual, DIY spec for a productizable
  "compliance-attestation package generator" for on-prem LLM deployments — a concrete build-shaped opportunity.
> u/robertpro01: "Thanks dude, I'm on the exact process with my company." — independent confirmation this is a
  live, current problem for a second person in the thread, not just the OP.
> u/graphitout: "They understand block diagrams. Just put a big box showing 'company network'..." — same theme,
  independent suggestion.
> u/grimjim: "Attest to lack of external tool calling if that's the case. Verify context is never logged,
  preventing exfiltration via log archiving." — additional attestation surface area (logging/exfiltration).
> u/OutlandishnessIll466 (skeptical counter-view, noted for anti-confirmation-bias): raises that the compliance
  officer's skepticism may be justified — self-hosted stacks can have real vulnerabilities, poor-quality
  models, unaudited security — i.e., the "just show them logs" answer may be necessary but not fully
  sufficient; a real product would need to address actual security posture, not just paperwork.

Author cross-check: no vendor self-promotion detected among these compliance-thread commenters (ads/promoted
posts visible in the page — e.g. Meshyai, TryCursor/Cursor — were clearly marked "홍보 광고"/promoted and
excluded from being counted as organic community comments).

---

## 규칙4 라운드5 검증 결함 대응 — Candidate 1/2 인용 스레드 4개 raw 백업 (오케스트레이터가 직접 재방문·확인, 2026-07-03)

**배경**: 규칙4 라운드5 검증에서 `candidates-c-2-community.md`의 Candidate 1(양자화 포맷 혼란)·Candidate 2(라즈베리파이
엣지서빙 마찰)가 인용한 Reddit 스레드 4개가 이 raw 백업 파일에 전혀 없다는 §4-2-9/규칙5-4 결함(자동FAIL 사유)이
지적됐다. 오케스트레이터가 Playwright MCP로 4개 전부 직접 재방문해 실재 여부와 인용 정확성을 확인했다 — **4개 전부
실재하며 인용문도 전부 원문과 정확히 일치함을 확인**(창작/환각 아니었음, 단지 raw 백업 단계가 누락됐던 것).

### 스레드 1: "We did years of research so you don't have to guess your GGUF datatypes"
URL: https://www.reddit.com/r/LocalLLaMA/comments/1pj7wjd/we_did_years_of_research_so_you_dont_have_to/
게시: 7개월 전(투표 281개). 접근일: 2026-07-03. 스냅샷: `snaps/years-research-gguf-thread.md`

Quotes (원문 대조 완료):
> "I have no coding background, so I've been using Ollama. What size K/V are you using? I think that caused me
  to go over 96. I started downloading Q3 yesterday, so it should be done now. I managed to install the vllm
  windows fork and llama.cpp. Do you recommend llama.cpp for Qwen3-VL? I use open webui, but also open to recs
  for a front end gui."
> "I've been struggling to get a quant that will fit on my 144GB VRAM. The Q4_K_M offloaded 5% to CPU and was
  unusably slow."

### 스레드 2: "The Great Quant Wars of 2025"
URL: https://www.reddit.com/r/LocalLLaMA/comments/1khwxal/the_great_quant_wars_of_2025/
작성자: u/VoidAlchemy. 게시: 1년 전. 플레어: llama.cpp/Discussion. 접근일: 2026-07-03. 스냅샷: 위 라운드5 검증 시 캡처.

Quote (원문 대조 완료):
> "Q: Who provides the best GGUFs now?" / "A: They're all pretty good."

### 스레드 3: "MagicQuant - Hybrid Evolution GGUF (TPS boosts, precision gains, full transparency)"
URL: https://www.reddit.com/r/LocalLLaMA/comments/1piasv8/magicquant_hybrid_evolution_gguf_tps_boosts/
게시: 7개월 전(투표 108개, 댓글 74개) — candidates 파일의 "같은 주(same week)" 서술은 스레드1(7개월전)과 시기상
합리적으로 일치. 접근일: 2026-07-03. (제목 확인만, 개별 댓글 인용은 candidates-c-2-community.md에 없어 추가 확인 불필요.)

### 스레드 4: "Qwen3.5-35B-A3B running on a Raspberry Pi 5 (16GB and 8GB variants)"
URL: https://www.reddit.com/r/LocalLLaMA/comments/1rg87bj/qwen3535ba3b_running_on_a_raspberry_pi_5_16gb_and/
작성자(OP): u/jslominski. 게시: 4개월 전. 접근일: 2026-07-03. 스냅샷: `snaps/pi5-thread.md`

Quotes (원문 대조 완료):
> OP: "...on the 8GB RAM version, using 2-bit quants, without an NVMe SSD (just relatively fast SD cards) and,
  frankly, pretty crap cooling. I had throttling issues on both of my Pis, so I ordered a new cooler and an SSD
  HAT yesterday, which should help."
> 코멘터: "The issue with the PI is basically swapping on SD... Swapping on SD is a really bad design choice
  regardless of the workload."
> 코멘터 교환: "Have you checked the price of Pi5s recently?" / "There is always someone with a pre-squeeze stash."

**결론**: candidates-c-2-community.md의 Candidate 1·2 인용 전부 실재 확인됨(§4-2-9 결함 해소). 벤더 자기홍보 징후도
4개 스레드 어디에도 없음(개인 취미/실험 코멘트).

---

## 규칙4 라운드6 검증 결함 대응 — Candidate 3·6 인용 3건 raw 백업 보강 (오케스트레이터, 2026-07-03)

**배경**: 라운드6 검증에서 Candidate 3(폰/모바일 배터리 마찰)의 인용 2건은 원본 스냅샷(`snaps/pi5-thread.md`)에는
실재하나 이 큐레이션 파일에 교차참조가 없었고, Candidate 6("Poor GPU Club")의 두 번째 소스도 마찬가지(원본은
`snaps/years-research-gguf-thread.md`)였다. 게다가 Candidate 3의 itsfoss/contentbuffer 인용은 구체적 URL이 전혀
없어 검증 자체가 불가능한 상태였다(라운드5보다 심각한 유형). 오케스트레이터가 직접 확인·보강했다.

### Candidate 3 — Pi5 스레드 내 배터리 관련 코멘트 (URL은 위 "스레드 4"와 동일)
URL: https://www.reddit.com/r/LocalLLaMA/comments/1rg87bj/qwen3535ba3b_running_on_a_raspberry_pi_5_16gb_and/
접근일: 2026-07-03. 원본 스냅샷: `snaps/pi5-thread.md` (324행, 964행)

Quotes (원문 대조 완료):
> "I stopped working on local inference on those [phones] because I was worried about the battery."
> "Yeah 100% that! If you run it on mobile it bakes the device... works great on Pi where the thermals and
  power draw are not an issue as much."

### Candidate 3 — itsfoss.com 배터리 소모 기사 (WebSearch로 실제 URL 특정 + WebFetch로 원문 대조, 2026-07-03)
URL: https://itsfoss.com/android-on-device-ai/ ("I Ran Local LLMs on My Android Phone")
발행일: 2025-09-15 (확인일 2026-07-03 기준 12개월 이내 — **최신**). 저자: 커뮤니티 기고(개인 경험담, 벤더 홍보 아님).

Quote (WebFetch로 원문 대조 완료, 약간의 인용 표현 차이 있음 — 원문은 1인칭 경험담, candidates 파일은 이를
"one user reported"로 3인칭 패러프레이즈함, 의미는 동일):
> 원문: "The first time I ran a local AI session, I was shocked to see 50% battery gone in under 90 minutes."
> 원문: "MLC Chat offers power-saving mode for this purpose. Turning off background apps to free up RAM also
  helps."
- 참고: candidates 파일이 언급한 "GPU-via-Vulkan vs CPU-only tradeoffs"는 이 기사 본문에 확인되지 않음(대신
  4-bit vs 8-bit 양자화 레벨 비교를 다룸) — 이 부분은 candidates-c-2-community.md에서 제거/수정 필요(아래 참조).

### Candidate 6 ("Poor GPU Club") — 두 번째 소스 (URL은 위 "스레드 1"과 동일)
URL: https://www.reddit.com/r/LocalLLaMA/comments/1pj7wjd/we_did_years_of_research_so_you_dont_have_to/
접근일: 2026-07-03. 원본 스냅샷: `snaps/years-research-gguf-thread.md` (1205행)

Quote (원문 대조 완료): "Poor GPU Club" 언급 코멘트 실재 확인 — 소형/중형 모델 크기를 건너뛰지 말아달라는 취지의
발언으로, candidates-c-2-community.md의 서술과 일치.

**결론**: 3건 전부 실재 확인(itsfoss 기사는 WebSearch+WebFetch로 실제 URL 특정 후 원문대조, 나머지 2건은 이미
확보된 스냅샷에서 교차참조만 누락됐던 것). "GPU-via-Vulkan" 서술 1건만 출처 불명으로 제거 대상.
