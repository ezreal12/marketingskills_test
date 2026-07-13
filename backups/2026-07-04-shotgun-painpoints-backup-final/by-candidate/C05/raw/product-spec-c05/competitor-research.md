# C05 제품명세용 경쟁사 실기능 조사 (2026-07-05, WebSearch)

오늘 날짜: 2026-07-05 (규칙3). 아래는 전부 WebSearch 스니펫 기반 — 원문 전체 fetch는 안 함(스니펫이 질문에 충분히 답함). 12개월 이내 자료 위주.

---

## 1. Ollama — 신규 아키텍처 지원 + 자동 GGUF 양자화

- Ollama는 30+ 아키텍처를 지원하며, 메타데이터·토크나이저 추출 후 content-addressable storage용 레이어 생성. Ollama 0.30에서 LFM·Prism 등 신규 아키텍처 + Unsloth가 배포한 파인튜닝 모델까지 GGUF 생태계 호환 확장.
- **양자화**: `ollama create` 커맨드에 `-q/--quantize` 플래그로 FP16/FP32 → 여러 양자화 레벨 변환 가능. Safetensors 기반 모델(x/create 파이프라인)은 MLX로 양자화 수행.
- **자동화 정도**: 양자화 자체는 CLI 명령 1회 실행으로 됨(반자동, 사용자가 명령 실행 필요) — "신규 아키텍처 출시 감지 → 자동으로 여러 레벨 미리 생성해서 배포"하는 **완전 무인 자동화는 확인 안 됨**. 신규 아키텍처 지원 자체는 Ollama 코어에 PR 머지가 선행돼야 함(수동 엔지니어링 필요).
- Source: https://ollama.com/blog/improved-performance-and-model-support-with-gguf, https://docs.ollama.com/import, https://deepwiki.com/ollama/ollama/4.6-quantization

## 2. Unsloth — Dynamic 2.0 GGUF

- Unsloth Dynamic v2.0: 레이어별 맞춤 양자화 스킴(모델마다 다름 — 예: Gemma 3 vs Llama 4 레이어 처리가 다름), MoE 외 전 아키텍처로 확장.
- 신규 모델(DeepSeek-R1, DeepSeek-V3-0324, Gemma 3, Llama 4 Scout, Qwen3.5 등) 출시 후 Unsloth 팀이 자체적으로 커스텀 양자화 레시피를 만들어 HuggingFace에 업로드 — **이것도 Unsloth 팀 인력이 수동으로 신모델마다 튜닝**하는 구조이지, 사용자가 셀프서비스로 "아무 신규 아키텍처나" 자동 변환하는 툴은 아님.
- 산출물은 llama.cpp/Ollama/Open WebUI 등에서 그대로 실행 가능(GGUF 표준 호환).
- Source: https://unsloth.ai/blog/dynamic-v2, https://unsloth.ai/docs/basics/unsloth-dynamic-2.0-ggufs

## 3. Fireworks AI — "day-zero model support"

- 모델랩(예: GLM, NVIDIA Nemotron) 신규 출시 당일 지원을 마케팅 차별점으로 내세움. **라우터가 아니라 자체 인프라에 가중치를 직접 호스팅**하고 서빙 — 모델별 최적화(Anthropic 스타일 API shape, reasoning-trace 핸들링 등) 포함.
- **신규 발견(2026-07-05, Stage3 딥다이브 이후 갱신 확인) — 중요 반증 신호**: **Fireworks Virtual Cloud가 GA(정식출시)** 상태이며 **BYOC(Bring Your Own Cloud)** 및 **하이브리드 모드**(민감 워크로드는 자체 인프라, 나머지는 Fireworks 클라우드)를 지원. 단, **BYOC/온프레미스/private deployment는 "major enterprise customer"에게만 협상형으로 제공** — 셀프서비스 로컬 배포는 아직 아님.
- 즉 C05가 겨냥하는 "개인/소규모 온프레미스 배포자가 셀프호스팅 GGUF로 신규모델 빨리 쓰고 싶다"는 세그먼트와는 여전히 직접 충돌하지 않으나(Fireworks의 BYOC는 엔터프라이즈 전용 협상 계약), **격차가 좁혀지는 방향**임은 확인됨 — Stage3에서 "세그먼트 상이"로 판정한 근거가 시간이 지날수록 약해질 수 있는 추세.
- Source: https://fireworks.ai/blog/glm-5p2, https://fireworks.ai/blog/virtual-cloud, https://northflank.com/blog/7-best-fireworks-ai-alternatives-for-inference

## 4. HuggingFace `gguf-my-repo`

- 사용자가 HF 모델 ID를 입력 → 양자화 방식(옵션: imatrix, split 등) 선택 → 앱이 GGUF 변환 후 신규 레포 생성. **완전 셀프서비스, 무료.**
- **자동화 정도**: "사용자가 매번 수동으로 모델 ID를 입력해 1개씩 실행"하는 방식 — 신규 아키텍처가 나오면 **자동 감지해서 미리 여러 레벨로 변환·배포**하는 기능은 없음. 게다가 **llama.cpp 자체가 해당 아키텍처를 먼저 지원해야만** 변환이 성공함(내부적으로 llama.cpp의 convert 스크립트 사용) — 즉 신규 아키텍처 지원 자체의 병목은 llama.cpp 코어이지 gguf-my-repo가 아님.
- Source: https://huggingface.co/spaces/ggml-org/gguf-my-repo, https://huggingface.co/docs/hub/en/gguf

## 5. llama.cpp 코어 — 신규 아키텍처 지원 속도

- 2026년 기준 커뮤니티가 신규 모델 출시 후 **"며칠(days), 몇 주가 아님"** 단위로 지원을 완성하는 추세 확인. 구체 사례: Google Gemma 4(2026-04-02 출시) — 출시 당일 vision+MoE 지원 준비, 이후 4일간(4/2~4/6) 여러 빌드(b8641~b8678)로 chat template·logit softcapping·tool-call parser·byte token 처리 등 보강.
- 즉 **"신규 아키텍처 지원까지 몇 주씩 걸린다"는 C05의 암묵적 전제(자동화로 이 지연을 단축)가 2026년 현재는 이미 상당 부분 약화된 상태** — 커뮤니티 자원봉사자 대응 속도 자체가 매우 빠름. 이는 Stage3에서 이미 지적된 "discussions#16770 절차 표준화로 진입장벽·차별화 여지 축소" 신호와 일치·강화됨.
- Source: (WebSearch 종합, 개별 원문 미확인 — "며칠" 판단은 검색결과 요약 기반, 원 GitHub 릴리스 로그 직접 대조는 안 함 — ⚠️표시 필요)

---

## 6. 라운드1 보강조사 (2026-07-05, 규칙4 §4-2B FAIL 피드백 대응 — WebFetch/WebSearch 신규 실행)

### 6-1. Fireworks Virtual Cloud BYOC 실제 GA 시점 재확인 (결함1 대응)
- **WebFetch로 원문(https://fireworks.ai/blog/virtual-cloud) 직접 확인**: 게시 바이라인에 **"PUBLISHED 6/16/2025"**로 명시. 본문에도 "As of June 2025, Fireworks processes 5 trillion+ tokens every day..."라는 문구가 있어 게시 시점이 2025-06임을 재확인.
- Fireworks 공식 블로그 목록(https://fireworks.ai/blog, WebFetch 확인, 2026-03~2026-06 게시물만 표시됨)에는 Virtual Cloud 포스트가 더 이상 노출되지 않음 — 오래된 포스트라 최신 목록에서 밀려난 것으로 판단, 날짜 정확성에 참고 근거로 추가.
- WebSearch 결과 중 하나가 "2026-02-12 게시"라는 상충 정보를 냈으나, 이는 검색 요약 오류로 판단(원문 WebFetch 직접 확인이 우선 근거) — 채택하지 않음.
- **정정된 사실**: Fireworks Virtual Cloud(BYOC 포함)의 GA 발표는 **2025-06(정확히는 2025-06-16 블로그 게시)**이며, **오늘(2026-07-05) 기준 12개월 이상 경과 — 규칙3 "오래됨" 태그 대상**. 다만 서비스 자체는 2026-07 시점에도 계속 운영 중인 것으로 확인됨(공식 엔터프라이즈 페이지 https://fireworks.ai/enterprise, https://fireworks.ai/platform/virtual-cloud-infrastructure 에 현재도 게재).
- Sources: https://fireworks.ai/blog/virtual-cloud (WebFetch 직접 확인, 게시일 2025-06-16), https://fireworks.ai/blog (WebFetch, 2026-07-05 접근)

### 6-2. 원 DP(r/LocalLLaMA 442표) 원문 재확인 — 개별 기능 매핑 (결함2 대응)
- 원문 백업 파일 재확인: `raw/edge-llm-quant/reddit/2026-07-03-gguf-new-arch-support-lag.md` (2026-07-03 browsermcp로 확보, URL: https://www.reddit.com/r/LocalLLaMA/comments/1nfktdg/)
- 게시물 원문 인용: "Qwen3-Next hasn't yet been supported in llama.cpp... Without the support of the Qwen team, this amazing model might not be supported for weeks or even months... llama.cpp day one support is an absolute must."
- 댓글 4건(전부 독립 개인 유저 핸들, 벤더 관계자 아님) 요약: (a) GGUF/llama.cpp가 CPU 오프로드 홈유저에게 사실상 표준이라는 공감, (b) 아키텍처 구현 자체가 어렵고 개발자 인력 부족이 병목이라는 인정, (c) 대안 경로(vLLM/transformers)가 Windows/WSL에서 설치·빌드가 극히 고통스럽다는 반복 불만.
- **재확인 결과**: 이 DP가 실제로 요청한 것은 정확히 "llama.cpp가 신규 아키텍처를 최대한 빨리(day-1) 지원해서 로컬에서 쓸 수 있게 해달라"이며, 이는 **코드 레벨 아키텍처 구현 자체**(SPEC §1 전제조건에서 이미 "자동화 불가, 사람이 코드작성"으로 명시)에 대한 요청이지, "머지 이후 다단계 양자화·자동검증·레지스트리 배포·SLA·감사로그"라는 개별 메커니즘에 대한 요청이 아니다. 이 매핑 결과를 §7에 반영.

### 6-3. Enterprise 온프레미스 AI 인프라 가격 앵커 재조사 (결함3 대응)
- **TrueFoundry**: 공개 요금제 페이지(https://www.truefoundry.com/pricing)는 Enterprise 티어를 "영업 문의(Contact Us)" 커스텀 가격으로만 제공 — 공개된 월 구독가 없음. 단, TrueFoundry 자체 블로그(LiteLLM 비교 글)에 **"Gateway 또는 Control+Gateway plane을 자체호스팅할 경우 인프라 비용만 약 $600~$1,000/월"**이라는 구체 수치가 공개돼 있음 — 이는 SaaS 구독료가 아니라 셀프호스팅 인프라 비용이지만, "온프레미스 AI 인프라 도구에 매월 수백~1,000달러대 지출이 실재한다"는 자릿수 검증(order-of-magnitude check)에는 쓸 수 있음.
- **Allganize**: 공개 페이지·리뷰사이트(G2 연계) 전부 "규모 기반 커스텀 가격(Custom Pricing)"만 확인, 구체 숫자 비공개.
- **iternal.ai**: 자체 제품 AirgapAI는 흥미롭게도 **월 구독이 아닌 "기기당 1회성 영구 라이선스(one-time perpetual license per device)"** 모델을 채택 — "API 호출과금·월 구독료 없이 온디바이스로 데이터를 지키면서 5~10배 낮은 TCO"를 마케팅 포인트로 제시. 구체 라이선스 단가는 비공개(영업 문의).
- **종합**: 3곳 모두 정확한 월 구독 숫자를 공개하지 않음(엔터프라이즈 세일즈 관행상 전형적) — 즉 C05 §5의 "$500~2,000/월 리테이너"를 이 3사로 직접 검증(confirm)할 수는 없다. 그러나 (a) TrueFoundry의 자체 공개 인프라비용($600~1,000/월)이 같은 자릿수(수백~1,000달러/월)에 있다는 점에서 §5 가격 구간이 최소한 "터무니없이 높거나 낮지 않다"는 약한 정합성 신호는 확보됨. (b) iternal.ai가 "구독형이 아니라 기기당 1회성 라이선스"를 택했다는 사실은 온프레미스/에어갭 세그먼트에서 구독형 리테이너보다 1회성 라이선스를 선호하는 경쟁 관행이 실재할 수 있음을 시사 — SPEC §5/§8 반증4(규제산업의 사람검증 선호 조달문화)에 추가 참고자료로 반영할 가치가 있음.
- Sources: https://www.truefoundry.com/pricing, https://www.truefoundry.com/blog/litellm-enterprise-pricing-tco-vs-truefoundry, https://www.g2.com/products/truefoundry/pricing, https://www.allganize.ai/, https://iternal.ai/calculators/enterprise-ai-scaling-cost-calculator, https://iternal.ai/llm-pricing-calculator

---

## 7. 라운드4 보강조사 (2026-07-05, 규칙4 §4-2B 라운드4 FAIL 피드백 대응 — WebFetch/WebSearch 신규 실행)

### 7-1. 실측: llama.cpp merge 시각 vs Bartowski 최초 GGUF 업로드 시각 (결함1 대응)

방법: GitHub REST API(`api.github.com/repos/ggml-org/llama.cpp/pulls/{id}`)로 PR의 `merged_at`을, HuggingFace API(`huggingface.co/api/models/{repo}/commits/main`)로 저장소 커밋 이력을 WebFetch로 직접 조회. 둘 다 원자료 타임스탬프(요약·추론 아님).

**사례 1 — Llama 4 Scout (17B-16E-Instruct)**
- PR #12791 "llama : Support llama 4 text-only": created 2025-04-07 07:25:20 UTC, **merged 2025-04-07 21:06:45 UTC**. Source: https://api.github.com/repos/ggml-org/llama.cpp/pulls/12791
- HF `bartowski/meta-llama_Llama-4-Scout-17B-16E-Instruct-old-GGUF` 커밋 이력: initial commit 2025-04-07T18:14:27Z, **최초 GGUF 폴더 업로드 2025-04-07T21:10:45Z**("Upload folder using huggingface_hub"), 이후 개별 양자화 파일(Q3_K_S 등)은 2025-04-07T22:36:57Z부터. Source: https://huggingface.co/api/models/bartowski/meta-llama_Llama-4-Scout-17B-16E-Instruct-old-GGUF/commits/main
- **간격: merge → 최초 업로드 약 4분.**

**사례 2 — Gemma 4 (E4B-it, vision+MoE)**
- PR #21309 "model: support gemma 4 (vision + moe, no audio)": created 2026-04-02 14:47:39 UTC, **merged 2026-04-02 15:10:32 UTC**. Source: https://api.github.com/repos/ggml-org/llama.cpp/pulls/21309
- **[정정, 라운드5/6] HF `bartowski/google_gemma-4-E4B-it-GGUF` 커밋 이력을 `?p=1`(다음 페이지, 더 오래된 커밋)까지 전체 조회한 결과, 진짜 최초 GGUF 업로드는 2026-04-02T16:29:59Z(Q8_0.gguf)임이 확인됨.** 舊 기재("2026-04-03T09:59:14Z, Q5_K_M")는 HF 커밋 API의 기본 페이지(최근 50건, p=0)만 조회해 발생한 조사오류로, 실제로는 이후의 **재업로드(re-upload) 배치**였다. Source: https://huggingface.co/api/models/bartowski/google_gemma-4-E4B-it-GGUF/commits/main?p=1
- **[정정] 간격: merge → 최초 업로드 약 1시간 19분(舊 "약 19시간"은 오류).**

**사례 3 — Qwen3-Next (80B-A3B-Instruct)**
- PR #16095 "Model: Qwen3 Next": created 2025-09-18 19:45:57 UTC, **merged 2025-11-28 11:02:57 UTC**(PR 자체가 정확성 우선·성능튜닝은 추후로 명시). Source: https://api.github.com/repos/ggml-org/llama.cpp/pulls/16095
- **[정정, 라운드5/6] HF `bartowski/Qwen_Qwen3-Next-80B-A3B-Instruct-GGUF` 커밋 이력을 `?p=1`까지 전체 조회한 결과, 진짜 최초 GGUF 업로드는 2025-11-28T23:36:58Z(Q4_K_L.gguf)임이 확인됨.** 舊 기재("2026-01-11T18:33:34Z, Q4_0")는 마찬가지로 기본 페이지만 조회해 발생한 오류로, 실제로는 약 2.5개월 뒤의 **재업로드 배치**였다. repo `createdAt` 2025-09-09T19:41:17Z은 머지 이전 저장소 선점 흔적으로 실제 GGUF 아님(이 부분은 舊 판단 유지). Source: https://huggingface.co/api/models/bartowski/Qwen_Qwen3-Next-80B-A3B-Instruct-GGUF/commits/main?p=1
- **[정정] 간격: merge(2025-11-28 11:02) → 최초 실제 업로드(2025-11-28 23:36) 약 12시간 34분(舊 "약 44일"은 오류).**

**종합(라운드5/6 재정정)**: **3개 샘플 전부**(Llama4 Scout 약4분, Gemma4 약1시간19분, Qwen3-Next 약12시간34분)에서 무료 커뮤니티가 C05의 Enterprise SLA 목표(4~24시간)와 동등하거나 더 빠르게 대응했다 — 舊 "Qwen3-Next만 44일 걸려 우위 여지가 있다"는 결론은 HF API 페이지네이션 누락으로 인한 조사오류였고, 정정 결과 이 세 사례 전부에서 반증(무료 대체재가 이미 충분히 빠름)이 확정된다. 표본이 3개뿐이라(§4-2-4 5개 기준 미달) 모든 아키텍처에 대한 완전한 일반화는 아니나, 확보된 근거로는 C05가 우위를 만들 세그먼트가 식별되지 않는다.

### 7-2. GA 시점 관련 보강 없음
(라운드1에서 이미 완료 — 변경 없음)

## 8. TAM 산출근거 재조사 (결함2 대응, §7-3 SPEC-DRAFT 연동)

- **직접 카운트 미발견**: "온프레미스에서 GGUF/llama.cpp 기반 자체호스팅 LLM을 운영 중인 규제산업(금융/의료/방산) 조직 수"를 직접 집계한 설문·리포트는 WebSearch로 찾지 못함(desk 리서치 한계로 판단 — 이 정확한 조합에 대한 시장조사가 존재하지 않는 것으로 보임).
- **상위 모집단 참고 수치**(각각 desk 상식/WebSearch 스니펫 기반, 1차 원문 재확인은 이번 라운드에서 안 함 — ⚠️표시):
  - 미국 FDIC 보험가입 은행: 약 4,000곳대.
  - 미국 AHA 등록 병원: 약 6,000곳.
  - CMMC Level 2 인증 필요 방위산업기지(DIB) 기업: 약 80,000개사, 인증 완료는 2% 미만(Phase 2는 2026-11-10 시행). Source: WebSearch 종합("Defense Industrial Base includes over 80,000 companies, fewer than 2% are currently CMMC certified", "fewer than 100 C3PAOs serve ~80,000 organizations").
- **좁히기 조건 미검증**: 위 모집단 중 "자체 OSS 기반 온프레미스 LLM 운용 + day-1 아키텍처 니즈 반복 + 리테이너 지불의사"를 동시 만족하는 하위비율을 추정할 데이터 소스 없음. Ollama 자체도 "오픈소스 배포모델 특성상 전통적 고객 프로파일링 데이터(사례연구·기업규모별 분류)가 공개 도메인에 존재하지 않는다"고 조사됨(WebSearch).
- **결론**: candidates.md L426 "수백 곳"은 이번 라운드로도 정밀 근거를 확보하지 못함 — 상위 모집단은 desk로 확인되나 좁히기 비율은 근거 없는 가정으로 유지. SPEC-DRAFT §7-3에 이 결론과 표를 반영, candidates.md 자체 수정은 오케스트레이터 병합 필요.
- Sources: (Ollama 고객 프로파일 부재) WebSearch 종합; (CMMC 카운트) WebSearch 종합, 원문 개별 기사 미특정(복수 컨설팅펌 블로그가 동일 "80,000개사/2% 미만" 수치를 인용 — 1차 소스인 DoD CIO 공식 발표까지는 이번 라운드에서 추적 안 함, ⚠️2차 소스 한정).

---

## 종합 시사점 (스펙 작성 반영용)

1. **"자동 감지 → 자동 다단계 양자화 → 자동 배포"의 완전 무인 파이프라인은 4개 경쟁사/도구 중 어디도 제공하지 않는다** — Ollama(반자동 CLI), Unsloth(팀 수동 큐레이션), gguf-my-repo(사용자 수동 1회성), Fireworks(클라우드 레이어, 로컬 아님). **이 완전자동화 자체가 유일하게 비어있는 각도**이며 C05의 핵심 차별점 후보.
2. 그러나 병목이 "변환 자동화 툴 부재"가 아니라 **"llama.cpp 코어가 해당 아키텍처를 지원해야 변환 자체가 가능"**이라는 구조적 제약이다 — 아키텍처 지원 자체(코드 레벨 구현)는 자동화할 수 없고, 사람이 코드를 작성해야 함(llama.cpp 코어 자체가 며칠 내로 이미 빠르게 대응 중). 따라서 C05가 자동화할 수 있는 범위는 **"llama.cpp가 이미 지원을 추가한 이후, 그 시점부터 여러 양자화 레벨을 자동 생성·검증·배포하는 단계"**로 좁혀야 한다 — "신규 아키텍처 자체를 day-1로 지원"이라는 원래 문구는 과장이며, 정확히는 "llama.cpp 지원 발표 후 N시간 내 양자화 세트 자동생성"이 현실적 스코프.
3. Fireworks Virtual Cloud의 BYOC/하이브리드 GA는 격차가 좁혀지는 반증 신호로 스펙 §8에 반드시 반영.
4. **(라운드5/6 재정정)** "며칠(days)"이라는 §5의 추정은 실측(§7-1, 라운드5에서 페이지네이션 오류 정정) 결과 부정확했다 — 실제로는 4분~12시간34분으로, 3개 사례 전부 C05의 SLA 목표(4~24시간)와 동등하거나 더 빠르다. 舊 "Qwen3-Next 44일"은 조사오류였다. 확보된 표본 내에서는 C05가 가치를 만들 수 있는 세그먼트가 식별되지 않는다(표본 3개, §4-2-4 미달이라 완전 일반화는 아님 — 잔여 갭).
5. **(라운드4 신규)** candidates.md의 바텀업 TAM("수백 곳")은 desk 리서치로 직접 뒷받침할 데이터가 없다 — 상위 모집단(은행/병원/방산업체) 규모는 확인되나 "OSS 자체호스팅 + day-1 니즈 + 리테이너 WTP" 좁히기 비율은 근거 없는 가정으로 남는다.
