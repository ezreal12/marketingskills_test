# Candidates — Entry C-2: Community scan (r/LocalLLaMA + Hacker News)

Sourcing-only pass (no scoring/Method D/Stage1 applied here — that happens downstream per CLAUDE.md §6-3).
Full raw quotes/citations: `raw/entry-c/reddit-localllama.md`, `raw/entry-c/hn-discussions.md`.
Accessed: 2026-07-03.

**🚨 규칙4 라운드5 검증 결함 수정 (2026-07-03):** Candidate 1·2가 인용하는 Reddit 스레드 4개(아래 참조)가 원래
`reddit-localllama.md`에 raw 백업이 없어 §4-2-9/규칙5-4 자동FAIL 사유로 지적됐다. 오케스트레이터가 Playwright로
4개 전부 직접 재방문해 실재 여부·인용 정확성을 확인한 결과 **전부 실재하고 인용도 원문과 정확히 일치**함을 확인했다
(창작 아니었음, 단순 백업 누락). 상세 원문·URL·날짜는 `reddit-localllama.md`의 "규칙4 라운드5 검증 결함 대응" 섹션
참조.

---

## Candidate 1 (NARROW skill anchor — quantization workflow): Quantization-format selection confusion & tooling gap

**Pattern:** Users repeatedly struggle to know which quantization format/bit-width to use for a given model +
hardware combo; results are inconsistent/unpredictable across quantizers; mainstream tools (Ollama) artificially
limit the accessible quant range; non-coders are lost choosing between llama.cpp/Ollama/vLLM backends and
frontends.

**Repeated across independent threads/platforms (≥5 independent sources, 2 platforms):**
1. r/LocalLLaMA "We did years of research so you don't have to guess your GGUF datatypes" (ByteShape post) — a
   commenter states: "I have no coding background, so I've been using Ollama. What size K/V are you using? ...
   Do you recommend llama.cpp for Qwen3-VL? I use open webui, but also open to recs for a front end gui." Also:
   "I've been struggling to get a quant that will fit on my 144GB VRAM. The Q4_K_M offloaded 5% to CPU and was
   unusably slow."
2. r/LocalLLaMA "The Great Quant Wars of 2025" (independent post, different author, ~1 year old) — an entire
   post dedicated to benchmarking which GGUF quant provider/method is actually best, explicitly framed as
   resolving community confusion ("Q: Who provides the best GGUFs now? A: They're all pretty good.").
3. r/LocalLLaMA "MagicQuant: Hybrid Evolution GGUF" (referenced independent post, same week as #1, different
   author/team) — a THIRD independent small-team tool built to solve the same optimal-quantization problem.
4. HN (story 41938473): philipkglass — "There are 22 GGUF quantization variants smaller than 16 bits per weight
   and I can't tell which one is being compared."
5. HN (story 48721903): beacon294 — "Some quants I try are inexplicably bad, some seem better than official
   quants."
6. HN (story 47334694): andai — "performance dropped hard below Q4...I mostly use Ollama which only goes down
   to Q4" (tooling artificially constrains exploration).
7. HN (story 39782876): slowmovintarget — "makes it annoyingly difficult...I'd like to kick the tires on a whole
   host of random GGUF quantizations."

**Assessment:** Very strong repetition — 3 independent Reddit posts (different authors/times) that each
independently attempt to solve "which quant is best/how to pick one," PLUS 4 independent HN commenters
(different stories/dates) expressing the same confusion/tooling-gap. This is the single best-corroborated
pattern in this scan. Directly maps to the user's narrow skill (quantization workflow expertise) — a possible
product angle: a hosted/packaged "pick the right quant for your hardware + model + task" advisor/benchmarking
tool, or a simplified GUI/backend that removes the K/V-cache-sizing and backend-choice confusion for non-coders.

---

## Candidate 2 (NARROW skill anchor — edge/on-device serving): Raspberry Pi / SoC edge-device serving friction

**Pattern:** Real hobbyists running LLMs on Raspberry Pi 5 / Orange Pi / Jetson / RK3588-class SoCs hit thermal
throttling, SD-card-as-swap I/O bottlenecks, MoE expert-offloading not supported well on disk-constrained
devices, and sharp cost increases (RAM price squeeze pushed Pi 5 prices up, eroding the "cheap edge box" value
prop).

**Repeated across independent threads:**
1. r/LocalLLaMA "Qwen3.5-35B-A3B running on a Raspberry Pi 5" — OP + multiple independent commenters: "The issue
   with the PI is basically swapping on SD... Swapping on SD is a really bad design choice regardless of the
   workload" (one commenter); "Have you checked the price of Pi5s recently?" / "There is always someone with a
   pre-squeeze stash" (cost-squeeze exchange between two other commenters); OP notes throttling issues requiring
   a new cooler + SSD HAT.
2. HN "Serving 70B-scale LLMs efficiently on low-resource edge devices" thread — vessenes: real benchmark is
   "26-29 seconds per token for llama2-70b with 8 edge devices, each using 4 gigs of RAM" — confirms edge serving
   is still far from practical for larger models; bytesandbits: "your problem is not memory, is FLOPS...So about
   20-50 times less than a modern iPhone" — the bottleneck is compute, not just quantization/memory tricks.
3. HN Algolia (sigmoid10, story context reasoning models): "reasoning models simply aren't suited for edge
   computing...even at 4bit weight quantisation it blows past 10GB of VRAM."

**Assessment:** Good repetition (3 independent contexts, 2 platforms) directly on the user's narrow edge-serving
skill. Pain is more "structural/hardware-limited" than "solvable by better software alone" for large models, but
the "swap-on-SD/thermal/cost-squeeze" friction for small-to-mid models (where it IS viable, per the OP's actual
1.5-11 t/s results) is addressable with better packaging/tooling (e.g. a turnkey "edge LLM appliance" OS/image
— note one Reddit OP had already built exactly this as a personal project, "Potato OS"/"Potato Chat", not
productized).

---

## Candidate 3 (NARROW skill anchor — edge/on-device serving): Phone/mobile on-device inference battery + NPU/GPU utilization friction

**Pattern:** Users want to run LLMs locally on phones for privacy/offline reasons but battery drain and
inconsistent NPU/GPU support per chipset stop them from actually using it day-to-day.

**🚨 규칙4 라운드6 검증 결함 수정 (2026-07-03):** 아래 인용 전부에 실제 URL·접근일·원문대조를 추가했다(raw/entry-c/reddit-localllama.md "라운드6 검증 결함 대응" 섹션 참조). 원래 "GPU-via-Vulkan vs CPU-only tradeoffs" 서술은 실제 출처(itsfoss.com 기사) 원문에 없는 내용으로 확인돼 제거했다 — 그 기사는 대신 4-bit vs 8-bit 양자화 레벨 비교를 다룬다.

**Repeated across sources:**
1. r/LocalLLaMA Pi5 thread comment (URL: reddit.com/r/LocalLLaMA/comments/1rg87bj/, 접근일 2026-07-03): "I stopped working on local inference on those [phones] because I was
   worried about the battery." Another: "Yeah 100% that! If you run it on mobile it bakes the device... works
   great on Pi where the thermals and power draw are not an issue as much."
2. itsfoss.com 기사(URL: https://itsfoss.com/android-on-device-ai/ "I Ran Local LLMs on My Android Phone", 발행일 2025-09-15 — 12개월 이내 최신, WebSearch로 특정 후 WebFetch로 원문대조 완료, 접근일 2026-07-03): 1인칭 경험담 "The first time I ran a local AI session, I was shocked to see 50% battery gone in under 90 minutes."; MLC Chat power-saving mode를 부분적 워크어라운드로 언급.

**Assessment (라운드6 수정):** Weaker corroboration than Candidates 1-2 (2개 소스뿐, 둘 다 이제 URL·원문 확인됨이나 여전히 §4-2-4의 5개 DP 기준에는 못 미침). Still narrow-skill relevant (edge serving + quantization
for battery-constrained hardware) — worth carrying forward but needs more direct primary corroboration in a
later research phase (독립DP 5개 미달은 여전히 유효한 갭이며, 이는 gaps.md에 별도 기록함).

---

## Candidate 4 (NARROW skill anchor — on-device privacy serving, cross-platform corroborated): Privacy-sensitive vertical/professional unmet need for local LLMs

**Pattern:** People in privacy/compliance-constrained professions or use-cases (medicine, personal-data-handling
apps, AI companion apps, education apps under privacy law) want on-device/local LLMs specifically because
cloud APIs are unacceptable, but say usable, profession-specific/purpose-built tools don't exist yet.

**🚨 규칙4 라운드1 검증 결함 수정 (2026-07-03):** 아래 목록을 "실제 본문을 읽고 인용한 확인 DP"와 "검색결과 목록에서 제목/메타데이터만 확인한 미독 신호"로 명확히 분리했다. §4-2-9(증거≠존재확인) 기준상 후자는 개별 DP로 카운트하지 않는다 — "이 주제가 반복적으로 재등장한다"는 보조 신호로만 취급한다. HN 인용은 HN Firebase API(`https://hacker-news.firebaseio.com/v0/item/<id>.json`)로 실제 게시 시각을 조회해 규칙3 최신성(12개월 기준, 확인일 2026-07-03)을 태깅했다.

**🚨 규칙4 라운드2 검증 결함 수정 (2026-07-03):** krunkworx(HN comment 47968484)를 HN Firebase API로 전문 재조회한 결과, 인용되지 않은 뒷부분에 본인이 직접 만든 경쟁 제품("I built friendAI (friendai.pro)")을 홍보하는 문장이 있어 **벤더 자기홍보 계정**으로 확인됨(§4-2-5 위반 — 유기적 커뮤니티 신호로 오카운트했었음). 아래 목록에서 제외하고 "확인 DP"를 8건→**7건**으로 정정했다. 이로 인해 "2026년 최신 확인 DP"는 2건(krunkworx+PullJosh)에서 **PullJosh 1건**으로 줄었다 — Assessment의 최신성 논거도 이에 맞춰 하향 조정했다.

**🚨 규칙4 라운드3 검증 결함 수정 (2026-07-03):** 라운드3에서 세션 내 모든 HN 코멘트를 전수 재조회한 결과, justagoat(comment 43425101)도 벤더 자기홍보로 추가 확인됨 — justagoat는 GoatDB/goatplatform 제작자 본인이며(HN 제출이력에 "Show HN: GoatDB", "Show HN: SQLite vs. GoatDB" 등 다수), 인용된 dev.to 글의 스택 설명에 자사 제품 "GoatDB"가 포함돼 있다. 게다가 justagoat 본인이 제출한 parent story(43425100) 자체가 HN에 의해 `dead:true`(스팸/프로모션성 판정) 처리된 게시물이다. krunkworx와 동일한 유형의 오분류였다 — 아래 목록에서 추가 제외하고 "확인 DP"를 7건→**6건**으로 재정정했다.

**확인 DP (본문 실제로 읽고 인용함, 총 6건) — Reddit+HN 2플랫폼, 의료+법률/컴플라이언스 2버티컬에 걸침:**
1. r/LocalLLaMA "I regret ever finding LocalLLaMA" — u/mambo_cosmo_ (38 upvotes, 날짜 미상 — 오래됨/날짜미상 처리): "I am a doctor and I care a
   whole lot about these local models! Wish there were some useful ones for my profession, but nobody seems to
   have worked it out sadly :'(" (※ 동일 스레드 내 다른 코멘터와 데이터 독립성 주의 — 아래 "데이터 독립성 caveat" 참조)
2. ~~HN (comment 43425101, story 43425100) — justagoat~~ **[제외 — 벤더 자기홍보(GoatDB/goatplatform)로 확인, 아래 "제외된 항목" 참조]**
3. ~~HN (comment 47968484, story 47968483) — krunkworx~~ **[제외 — 벤더 자기홍보(friendAI)로 확인, 아래 "제외된 항목" 참조]**
4. HN (comment 43159732, story 43154065, **2025-02-24, 12개월 초과 — 오래됨**) — foundzen: proposes an on-device privacy-filter to redact sensitive data (passwords, tax
   documents) before cloud submission — concrete unmet-need/product shape.
5. HN (comment 47653080, story 47652561, **2026-04-05, 최신**) — PullJosh: "stringent privacy laws...I strongly prefer writing code that runs fully
   client-side" (education app context).
6. r/LocalLLaMA "My patient received dangerous AI medical advice" (**opened in full**, 76 comments, 약 2025-11 — 8개월 전, 최신 범위 내, 실제 진료의사 OP가 HuffPost 기고문 작성) — a top comment explicitly calls for "chang[ing] FDA rules on what
   qualifies as a medical device so that developers can build healthcare applications which use private/
   on-device LLMs and process protected health information" — a direct, explicit demand for exactly the kind
   of product the user's on-device-serving skill could build.
7. r/LocalLLaMA "Has anyone found a good medical model?" (**opened in full**, 약 2026-02 — 5개월 전, 최신) — u/ForsookComparison: "1 token/second is
   fine if your goal is infrequent big one-off questions that need absolute privacy" — direct evidence that
   privacy-motivated users tolerate very poor performance for local-only guarantees, validating the core value
   prop even before optimizing speed. Same thread: OP states "no resource for finetuning so will have to use
   RAG I guess" — confirms non-expert users lack fine-tuning skill/resources, which is exactly the user's edge.
8. r/LocalLLaMA "For those running local LLMs at work how do you actually prove to compliance that data isn't
   leaving?" (**opened in full**, 5개월 전 — 최신, 법률/컴플라이언스 버티컬) — OP: "how do you actually demonstrate
   that to a compliance officer..."; top reply gives a full manual DIY compliance-attestation workaround
   (firewall logs/packet captures/air-gap docs/architecture diagram/vendor attestation) — 이건 사실상
   "컴플라이언스 증명 패키지 생성기" 제품의 DIY 스펙처럼 읽힌다. (→ Candidate 5의 핵심 근거이기도 함)

**제외된 항목 (벤더 자기홍보, §4-2-5, 총 2건):**
- HN (comment 47968484, story 47968483, 2026-04-30) — krunkworx: 코멘트 앞부분("AI companion apps expose intimate conversations...market gap for fully local alternatives")만 보면 유기적 불만처럼 보이나, 전문을 확인하면 뒤에 "I built friendAI (friendai.pro)"라는 본인 제품 홍보 문장이 이어짐 — 이 문제를 겪는 제3자가 아니라 경쟁 제품을 만든 벤더 당사자의 발언. 커뮤니티 신호로 카운트하지 않는다.
- HN (comment 43425101, story 43425100, 2025-03-20) — justagoat: "medical AI chat applications requiring HIPAA compliance..." 부분만 보면 유기적 시장논평처럼 보이나, 전문은 본인이 만든 "ChatGPT-style AI assistant" 데모(스택에 자사 제품 GoatDB 포함)를 소개하는 dev.to 글 인용이며, 작성자 본인의 HN 제출이력 전체가 GoatDB/goatplatform 자기 프로젝트 홍보물이다. parent story 자체도 HN이 `dead:true`(스팸/프로모션) 처리함. 벤더 자기홍보로 카운트하지 않는다.

**미독 보조 신호 (제목/메타데이터만 확인, 개별 DP 미카운트 — "이 주제가 반복 재등장한다"는 방향성 근거로만 사용):**
- 의료 버티컬: r/LocalLLaMA "doctor medical local model" 검색에서 11개 추가 게시물 제목 확인(2년에 걸쳐 분포, 최근 8일 전 게시물 포함) — 본문 미독, reddit-localllama.md에 링크 전체 목록.
- 법률/컴플라이언스 버티컬: r/LocalLLaMA "law firm compliance on-premise air-gapped" 검색에서 **10개** 추가 게시물 제목 확인(전체 11개 중 1개는 위 확인DP #8로 이미 opened, 25일 전 게시물 포함) — 본문 미독, reddit-localllama.md에 링크 전체 목록. (규칙4 라운드2 결함수정: 이전에 문서 곳곳에 "13개"로 오기재됐던 부분을 실제 목록 개수인 11개(opened 1 + 미독 10) 기준으로 전부 정정함 — reddit-localllama.md/gaps-c-2-community.md도 동일하게 수정.)

**데이터 독립성 caveat**: #1(r/LocalLLaMA 단일 스레드 내 복수 코멘터)은 서로 다른 발화지만 같은 스레드 컨텍스트이므로 완전히 독립된 5개 DP로 취급하지 않는다(reddit-localllama.md에 이미 이 주의사항 명시됨) — 위 "확인 DP 6건" 카운트에서도 #1은 1건으로만 계산했다.

**Assessment (라운드3 수정):** 확인 DP만 기준으로도 6건이 Reddit+HN 2플랫폼, 의료+법률/컴플라이언스 2버티컬에 걸쳐 반복 확인되어 §4-2-4의 세그먼트당 5개 이상 기준을 충족한다(다만 여유폭이 라운드1 대비 크게 줄었다 — 8건→7건→6건으로 두 차례 벤더자기홍보 발견 때마다 하향). 이 중 **1건(foundzen, 2025년, 오래됨)**만 시간이 지났고, 나머지(2026-04 최신 HN 코멘트 1건(PullJosh) + 2025-11/2026-02/날짜미상의 opened 스레드 3건)가 최근이라 "과거엔 있었지만 지금은 해소된 문제"는 아니라는 근거가 된다. 다만 "확인 DP 8건→6건"으로 25% 줄어든 이력 자체가 이 후보의 근거가 처음 생각보다 약했다는 신호이기도 하다 — Stage 1/Method D 진입 시 추가 DP헌팅(특히 opened 스레드 3건 중심)으로 재확인이 필요하다는 점을 명시한다. 여기에 미독 보조 신호(21개 게시물 제목, 그 중 최근 8~25일 전 게시물 포함)를 더하면 "이 패턴이 지속적으로 재등장한다"는 방향성이 강화되지만, 이건 확정 근거가 아니라 후속 DP헌팅에서 실제로 열어봐야 할 대상 목록으로 취급한다. 이 후보는 세션 내 확인 DP 개수·플랫폼 다양성·버티컬 다양성 기준으로 여전히 상위권이며, 사용자가 명시한 구조적 모트(클라우드 경쟁사가 못 따라오는 온디바이스 프라이버시 처리)와 직접 맞아떨어져 Stage 1/Method D로 이월할 가치가 있으나, "세션 전체 최강 근거"라는 최초 낙관적 프레이밍은 라운드1~3을 거치며 상당히 겸손해진 상태임을 다음 단계 담당자가 인지해야 한다.

---

## Candidate 5 (NARROW skill anchor — enterprise/on-prem ops): Multi-device orchestration/fleet management for on-prem LLM deployments

**Pattern:** Companies wanting compliance-grade on-prem AI deployments lack tooling for managing/orchestrating
a fleet of on-prem inference devices with telemetry.

**Sources — UPDATED after browsermcp resumption, now strongly corroborated with primary Reddit evidence (was
previously only 2 HN comments, flagged weak):**
**🚨 규칙4 라운드2 사후 자체점검 결함 수정 (2026-07-03, 검증에이전트가 지적한 건 아니나 krunkworx 벤더자기홍보 건을 계기로
같은 파일의 나머지 HN 인용도 HN Firebase API로 전문 재조회해 자체 재확인함 — 2건 모두 문제 발견):**
- ~~HN (story 45456345) — allaffa~~ **[재분류]**: 전문 확인 결과 이건 "회사가 이런 솔루션을 필요로 한다"는 제3자 불만이
  아니라 allaffa 본인이 만든 오픈소스 프로젝트 **EdgeFoundry**(온프렘 LLM 배포/모니터링 툴킷, GitHub 링크 포함)의 Show-HN
  런칭 포스트였다. 유기적 수요 신호가 아니라 **이미 존재하는(초기 MVP 단계) 인접 경쟁/솔루션 시도**로 재분류한다 — "아무도
  안 만들었다"가 아니라 "누군가 이미 만들기 시작했다"는 반대신호에 가까움(§4-2-8 확증편향 점검 대상). 수요 근거 목록에서 제외.
- ~~HN (story 38842977) — infinitetape~~ **[제외]**: 전문 확인 결과 이건 불만·수요 코멘트가 아니라 **"Who is Hiring"
  스레드의 채용공고**(Continua AI의 ML 엔지니어 채용글)였다 — 성격이 완전히 다른 콘텐츠를 수요신호로 잘못 인용한 것. 근거에서
  완전히 제외한다.

**남은 확인 근거:**
1. **[NEW, via browsermcp]** r/LocalLLaMA "For those running local LLMs at work how do you actually prove to
   compliance that data isn't leaving?" (5mo ago, 16 comments) — OP states the pain directly: "We can say 'it
   runs locally, nothing phones home' but how do you actually demonstrate that to a compliance officer who
   doesn't understand the tech? They keep asking for documentation and audit trails and I'm not sure what to
   show them beyond 'trust me it's air-gapped.'" Top comment (u/Specific-Act-6622) gives a detailed manual
   workaround — firewall logs, packet captures, air-gap photos, architecture diagrams, vendor attestation —
   that reads like a DIY spec for a productizable "compliance-attestation package generator." A second
   commenter (u/robertpro01) independently confirms: "Thanks dude, I'm on the exact process with my company" —
   i.e. at least 2 independent people in one thread currently solving this manually.
   **⚠️ 규칙4 라운드4 캐비엇**: u/Specific-Act-6622의 댓글이력을 전수 확인한 결과 r/AI_Agents·r/SaaS·r/dropshipping 등
   무관한 다수 서브에 걸쳐 개인경험 없이 획일적 "숫자목록형 조언"을 반복하는 패턴이 관찰됨 — krunkworx/justagoat 같은
   명시적 "I built X" 자기홍보 문구는 없어 확인DP 제외 기준(§4-2-5)에는 해당하지 않지만, 이 댓글을 "실무자 본인의
   매뉴얼"로 과대해석하지 말고 "커뮤니티에서 크라우드소싱된 그럴듯한 워크어라운드" 정도로 신중하게 취급할 것. 핵심
   근거(OP의 pain statement + robertpro01의 독립 확인)는 이 캐비엇과 무관하게 유효함.
2. **[NEW, 규칙4 라운드2 수정: 13→11 정정 — 실제 목록 카운트와 불일치했던 오기재]** r/LocalLLaMA search "law firm compliance on-premise air-gapped" surfaced **11 independent posts**
   (2024-2026, one only 25 days old: "Looking for a local 'NotebookLM for lawyers' setup") spanning legal,
   accounting/CPA, and general enterprise-confidentiality use cases — e.g. "Divorce attorney built a 26-GPU/
   532GB VRAM cluster... while keeping client data local" (42 comments), "CPA-Qwen3-8B-v0: A Specialized LLM
   for Accounting, Auditing, and Regulatory Compliance" (someone already built a narrow vertical model), "How
   do large companies securely integrate LLMs without exposing confidential data?" (22 comments), "Pitching a
   local LLM for small/medium size legal teams" (someone independently exploring the same business idea).
   (이 11개는 대부분 제목만 확인한 미독 신호이며, 그 중 1개("For those running...")만 위 항목1로 opened됨 — Candidate 4와
   동일하게 "확인 DP 1건 + 미독 보조신호 10건"으로 취급한다.)

**Assessment (라운드2 재작성):** 원래 소스 2건(allaffa/infinitetape)이 모두 무효화(자기홍보/채용공고 오분류)돼 실질 근거는
"확인 DP 1건"(For those running local LLMs at work... 스레드, 2인의 독립 코멘터 포함) + "미독 보조신호 10건"으로
재산정된다. Candidate 4와 본질적으로 같은 스레드를 공유하는 companion/sub-problem이라는 평가는 유지하되, "Substantially
upgraded, no longer weak"라는 원래의 낙관적 결론은 과장이었다 — 독립적인 확인 근거만 놓고 보면 여전히 §4-2-4의 5개
기준에 단독으로는 못 미치며, Candidate 4의 프라이버시/컴플라이언스 근거와 통합해서만 강한 후보로 취급해야 한다. 별도
후보라기보다 Candidate 4 산하의 "컴플라이언스 증명(attestation) 기능" 서브테마로 다루는 게 정확하다. 추가로, allaffa의
EdgeFoundry(오픈소스, 초기 MVP)가 이미 존재한다는 사실 자체는 "이 문제를 이미 다른 누군가가 풀기 시작했다"는 반대신호로
Method D 단계에서 반드시 검토해야 한다.

---

## Candidate 6 (context, not a standalone product candidate): Consumer GPU/VRAM cost squeeze ("Poor GPU Club")

**Pattern:** Even well-resourced hobbyists (RTX 5090 + 128GB RAM) report being "priced out" of competitive local
inference; community has a self-deprecating identity ("Poor GPU Club") for VRAM-constrained users unable to run
larger/better models.

**Sources:**
1. r/LocalLLaMA "I regret ever finding LocalLLaMA" — u/QuinQuix: "the current prices have effectively priced
   people out of the most competent models... Even my rtx 5090 and 128 gb ddr5 are barely enough."
2. r/LocalLLaMA "We did years of research..." thread (URL: reddit.com/r/LocalLLaMA/comments/1pj7wjd/, 접근일 2026-07-03, 규칙4 라운드6에서 URL 추가·원문대조 완료) — a commenter references "Poor GPU Club" directly, asking
   vendors not to skip smaller/in-between model sizes.

**Assessment:** This is market CONTEXT (validates that quantization/compression matters economically — ties
back into Candidate 1) rather than an independent product candidate on its own. Noted for completeness, not
elevated to a separate candidate.

---

## BROAD skill anchor (lower priority, noted per task instructions, not over-invested)

**Pattern:** General "local LLM tooling is too immature to build production apps around" sentiment; local
inference can't economically compete with cloud API pricing due to lack of batching; local models lack
tool-use/web-search integration cloud models have.

**Sources:** HN "Local LLM inference – impressive but too hard to work with" (aazo11 OP, Der_Einzige tooling
criticism, larodi economics argument); HN "I used to be excited about running models locally" (monkmartinez,
Aurornis, itake, jacooper — capability/cost/integration gaps vs. cloud).

**Assessment:** Real and repeated (multiple independent HN threads/commenters), but this is generic "LLM agent /
local inference tooling" pain that any full-stack/LLM-agent developer could address — does NOT leverage the
user's narrow quantization/edge-serving moat specifically. Logged per task instructions but intentionally NOT
developed further in this pass; downstream Stage 1 should weight Candidates 1/2/4 (narrow) over this.

---

## Repetition/independence caveats (for downstream Method D / DP-hunting stage)

- Candidates 1 and 4 have genuine cross-thread AND cross-platform (Reddit + HN) corroboration — strongest.
- Candidate 2 has cross-platform corroboration but is partly a hardware/physics constraint (large models) rather
  than a pure software-gap opportunity for models that already fit.
- Candidate 3 leans on one non-primary (3rd-party blog) source for part of its evidence — flag for re-verification.
- Candidate 5 is under-corroborated (2 DPs, 1 platform) — treat as provisional/merge into Candidate 4.
- Per CLAUDE.md §4-2-5: within the r/LocalLLaMA "I regret ever finding LocalLLaMA" thread, multiple commenters
  (mambo_cosmo_, QuinQuix, porkyminch, tat_tvam_asshole) are independent people replying organically to one OP's
  post, not N responses to a single call-for-interest/recruitment posting — treated as distinct anecdotal
  signals, but downstream DP-hunting should still seek corroboration from OTHER threads before treating any
  single thread as satisfying a 5-independent-DP bar by itself. (This scan already did that cross-thread work
  for Candidates 1 and 4 above; Candidates 2/3/5 need more of it.)
- No vendor self-promotion detected among the quoted complaint/need comments (cross-checked account context per
  §4-2-5 — see per-thread notes in reddit-localllama.md and hn-discussions.md). The one clearly vendor-affiliated
  voice (ByteShape team replying in their own thread) was excluded from being counted as a community complaint.

## 재료 추적표 (규칙 5-5, 이 서브태스크 산출물 → 다음 단계 전달 여부)

| 이 단계에서 수집한 재료 | 개수 | 다음 단계(candidates.md SSOT/Stage1)에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| r/LocalLLaMA 스레드 (Playwright 직접 열람, 완독) | 3 | 오케스트레이터가 candidates.md SSOT에 반영 필요 (이 파일은 entry-c 서브 산출물) | 이 서브에이전트 산출물은 raw/entry-c/candidates-c-2-community.md에 저장됨 — 세션 SSOT(candidates.md)로의 병합은 오케스트레이터 책임 |
| HN 스레드/댓글 (WebSearch+WebFetch+Algolia) | 6개 스레드, 약 20개 개별 댓글 인용 | 상동 | 상동 |
| 후보 패턴 (Candidate 1-6 + broad 1개) | 7 | 상동 | 상동 — Stage1 Triage 입력 목록에 포함시키는 것은 오케스트레이터/다음 단계 담당 |
| 저신뢰 소스 (remio.ai) | 1 | N (의도적 배제) | 직접인용·링크·유저명 없는 AI 생성 SEO 콘텐츠로 판단 — gaps 파일에 사유 기록됨 |
