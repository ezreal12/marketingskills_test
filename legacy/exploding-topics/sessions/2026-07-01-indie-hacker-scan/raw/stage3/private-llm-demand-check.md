# Private LLM — Stage 3 수요 크로스체크 (WebSearch, §6)

- 조사일: 2026-07-02
- 담당: Stage 3 Deep-dive 서브에이전트(private-llm)
- 방법: WebSearch만 사용(ET 외부). 각 검색 즉시 append 저장.

---

## 1. G2/Capterra 카테고리 리뷰 확인 (2026-07-02)
쿼리: `G2 Capterra "on-device AI" OR "private LLM deployment" category reviews 2026`
결과: **전용 "on-device AI"/"private LLM deployment" G2/Capterra 카테고리를 특정하지 못함** — 검색 결과는 G2가 2026-02-05에 Capterra/GetApp/Software Advice를 인수(~$1.1억)했다는 업계 뉴스, LLM이 B2B 추천 시 G2/Capterra를 인용하는 방식에 관한 메타 연구(Quoleady)만 반환. "리뷰 50-75개 이상이어야 LLM 추천에 유의미하게 노출"이라는 임계값 언급은 있으나 본 니치와 직접 관련 없음.
→ **⚠️ 접근 실패/갭 (Rule 1 대상)**: G2/Capterra에 이 니치를 위한 전용 카테고리가 존재하는지 자체를 확인 못함 — 카테고리 부재 자체가 "이 니치가 아직 전통적 B2B 소프트웨어 카테고리로 성숙하지 않았다"는 신호일 수 있으나, 확정하려면 G2/Capterra 사이트를 직접 카테고리 브라우징해야 함(WebSearch로는 카테고리 목록 탐색 불가).
출처: (WebSearch 메타검색, 2026-07-02, 최신이나 본 니치 직접 데이터 없음)

## 2. 구인공고 — "local LLM"/"on-device AI" 채용 트렌드 (2026-07-02)
쿼리: `"local LLM" OR "on-device AI" job postings hiring 2026`
핵심 발견:
- "Designing and deploying on-prem LLM platforms (Mac or Linux based)... Running and maintaining LLMs behind internal or customer-facing web" — 온프렘 LLM 배포를 명시한 실제 채용 공고 존재 확인.
- "Edge AI Deployment: Optimizing models for mobile devices, IoT sensors, and embedded systems" — 2026년 고수요 스킬로 명시.
- LLM 전문가 연봉 $220K-$280K(2026), 수요 전년比 +135.8%(일반 LLM 직군 전체 수치, on-device 세분 아님).
→ 기업이 온프렘/온디바이스 LLM 배포에 실제 예산을 배정 중이라는 방향성 신호는 확인되나, "local LLM 배포 전담" 채용의 절대 건수는 확인 못함(범용 LLM 채용에 곁들여진 책임으로 등장).
출처: Arc.dev, Indeed, ZipRecruiter, Second Talent (WebSearch, 2026-07, 최신)

## 3. r/LocalLLaMA 커뮤니티 활동 확인 (2026-07-02)
쿼리: `r/LocalLLaMA subreddit members activity 2026`
핵심 발견:
- **회원수 762K명(2026-06-28 기준)** — gummysearch.com 분석. "solution requests"·"pain & anger"가 가장 흔한 게시물 유형, 빈출 주제: ai/llm/local/model/coding, "local llm/하드웨어" 추천·리뷰가 빈번.
- 회원이 Llama를 로컬 실행하는 이유로 명시된 것: **프라이버시, 통제권, 구독료 없음, 무제한 커스터마이징** — 민감 문서/개인정보/독점 코드 처리, API 비용 없이 애플리케이션 구축, 사용량 제한 없는 실험.
- DeepSeek 관련 스레드 2,316 업보트 — 커뮤니티 역사상 오픈소스 모델 관련 최고 참여 게시물 중 하나.
→ **다크퍼널 자발적 논의 강하게 확인** — SKILL §4A "≥10k 커뮤니티 존재" 기준을 크게 상회(762K). 단, 이는 사용자(소비층)의 자발적 논의이지 "지불의사(WTP)" 직접 증거는 아님 — 무료·오픈소스 도구(Ollama/LM Studio) 자체에 대한 애착이 강하다는 신호이기도 해 유료 전환 저항 가능성도 시사.
출처: gummysearch.com/r/LocalLLaMA (2026-06-28, 최신), aitooldiscovery.com (날짜 불명확 — 오래됨 가능성, 회원수 26.65만 언급은 구버전 수치로 추정)

## 4. "LLM quantization engineer" 채용 확인 (2026-07-02)
쿼리: `"LLM quantization engineer" job posting 2026`
핵심 발견 — **실제 대기업 채용공고 다수 확인**:
- Red Hat — Senior ML Engineer, LLM Compressor and Quantization, $170,770–$281,770
- NVIDIA — Senior ML Engineer, Quantized Inference (post-training quantization/sparsity)
- Qualcomm — Staff ML Engineer, Model Optimization & Quantization, $158,400–$237,600(Snapdragon/엣지 SoC 배포 목적 명시)
- CloudFactory — AI Engineer, LLM Quantization Specialist(인도네시아/베를린 팀)
→ **엔터프라이즈가 양자화 전문 인력에 실제 고액 급여로 투자 중** — 이는 기업 "내부용" 수요(자체 채용으로 해결)이며, 인디 해커가 SaaS/툴로 판매할 수 있는 "외주/툴 구매" 수요와는 결이 다름(⚠️ 채용 신호 ≠ SaaS 구매 신호 — 대기업은 이 문제를 인하우스로 해결하려는 경향 시사, Neural Magic 같은 벤더도 존재하나 엔터프라이즈向).
출처: Built In Boston, NVIDIA Careers, BeBee(Qualcomm), startup.jobs(CloudFactory) (WebSearch, 2026-07, 최신)

## 5. 경쟁 제품 가격/트랙션 — "Private LLM" iOS 앱 실측 (2026-07-02)
쿼리: `"Private LLM" app iOS App Store pricing reviews`
핵심 발견 — **"Private LLM"이라는 이름의 실제 iOS/macOS 앱이 이미 존재·판매 중**:
- 가격: **iPhone $9.99 1회성 구매(구독 아님)**, macOS 버전은 별도 구매, iPad는 iPhone 구매에 포함.
- 완전 온디바이스 실행(데이터 전송 없음), iOS Shortcuts·Siri 연동.
- 약 30개 사전 최적화 모델 라이브러리 제공(Llama 3.2 3B, Phi-4 Mini, Mistral Small Instruct 등).
- 평가: "로컬 LLM 아이폰 앱 중 가장 강력한 유료 옵션"으로 소개(promptquorum.com), 긍정적 사용자 리뷰, v2 무료 업그레이드 개발 중.
- 경쟁 앱 "OneLLM: Private & Online LLM"도 App Store 등재 확인(가격 미확인).
→ **WTP(지불의사) 직접 증거**: 동일 니치·동일 이름의 실제 제품이 이미 존재하고 유료(1회성 $9.99)로 판매되며 긍정적 평가를 받는다는 것은 §1 WTP 차원에 대한 강한 실증. 다만 **1회성 $9.99는 SKILL §4D "distribution failure checklist"의 "$9/mo 가격 함정"과 유사한 저가 함정** — 인디 해커의 솔로 이코노믹스(≥$49-99/mo 구독 권장)에는 못 미침. 다운로드/매출 수치는 Sensor Tower/Appfigures에 공개 데이터 없어 **확인 실패(Rule 1 대상)**.
출처: privatellm.app/en/faq, apps.apple.com/us/app/private-llm-local-ai-chat, promptquorum.com (2026, 최신)

## 6. 경쟁 제품 — 엔터프라이즈 온프렘 도구 가격 확인 (2026-07-02)
쿼리: `AnythingLLM Jan.ai Msty pricing enterprise on-prem private AI`
핵심 발견:
- **AnythingLLM**: 소규모 팀 $25/월(4GB 저장), 대규모 팀 $99/월, **Enterprise(온프레미스 설치+전담 지원)는 커스텀 견적** — 계층형 SaaS 가격 구조 실측 확인. 이는 "로컬 LLM 배포 편의성"에 실제로 월 구독료를 지불하는 시장이 존재함을 보여주는 핵심 증거.
- **Jan.ai**: 오픈소스/프라이버시 우선 데스크톱 앱, **다운로드 550만 건** — 가격 정보 없음(주로 무료로 추정).
- **Msty**: CloudStack LLC 제작, 개인용 무료, 자율 에이전트 기능은 베타로 별도 제품화 진행 중(유료 전환 신호).
→ AnythingLLM의 계층형 가격(무료→$25→$99→Enterprise 커스텀)이 **§7 bottom-up 시장규모의 가격 앵커**로 사용 가능. Jan.ai 550만 다운로드는 이 니치의 실제 사용자 기반 규모를 뒷받침(단, 무료 도구라 WTP 직접 증거는 아님).
출처: anythingllm.com, vellum.ai/blog/best-anythingllm-alternatives, msty.ai (2026-06, 최신)

## 7. Hacker News 자발적 논의 확인 (2026-07-02)
쿼리: `Hacker News "local LLM" OR "private LLM" deployment discussion 2026`
핵심 발견:
- **"Running local models is good now"(Vicki Boykis) — HN 1,171 포인트로 해당일 최고 순위 게시물.** 2026년 로컬 LLM이 "실용적 임계점"을 넘었다고 서술 — 이유: 더 나은 모델(Gemma 4, Qwen 3), 더 나은 툴링(Ollama v0.30.8, MLX 2배속), 소비자 하드웨어의 양자화 대응력 향상.
- **프라이버시=컴플라이언스 명분 명시적 확인**: "규제 데이터(의료기록·법률문서·금융데이터)를 다루면 클라우드 API로 보낼 수 없는 경우가 많아, 로컬 모델이 유일한 컴플라이언스 옵션" — 이는 5D 방어가능성(엔터프라이즈 컴플라이언스가 모트가 될 수 있다는 가설)을 직접 뒷받침하는 자발적 논의.
- **OpenAI 2026-01 ToS 변경(대화 데이터로 모델 학습에 사용 허용) 관련 스레드 210포인트/131댓글** — 클라우드 AI 프라이버시 불신이 로컬 LLM 전환의 실제 트리거(Struggling Moment) 사례로 확인.
- **인프라 규모**: 합동 조사 결과 **전 세계 130개국에 걸쳐 Ollama 호스트 175,000개**가 공개적으로 접근 가능한 상태로 존재("unmanaged AI compute layer") — 로컬 LLM 배포가 이미 대규모로 실사용 중임을 보여주는 정량적 증거(단, 보안 리스크이기도 함).
→ **다크퍼널(HN) 자발적 논의 매우 강하게 확인** — SKILL §7 Dark Funnel 신호 충족. 독립 데이터포인트: (1)Boykis 블로그+HN 스레드, (2)OpenAI ToS 탈퇴 스레드, (3)175K Ollama 호스트 조사 — 서로 다른 맥락 3건, §4-2 규칙4 "독립 DP 5개 이상" 기준에는 아직 미달(다른 자료 3-4와 합산 필요).
출처: news.ycombinator.com/item?id=48555993, byteiota.com, thehackernews.com(Ollama 175K 호스트 조사) (2026, 최신)

## 8. 블랙스완 리스크 확인 — 의존 오픈소스 모델 단종/라이선스 리스크 (2026-07-02)
쿼리: `Llama license Meta open source model deprecation risk 2026`
핵심 발견 — **⚠️ 예상과 다른 중요 리스크 신호(확증편향 방지 차원에서 강조)**:
- Llama 3 커뮤니티 라이선스에 **MAU 7억 초과 시 무료 라이선스 자동 만료 + 경쟁사 제한 + "Llama로 다른 모델 학습 금지"** 조항 존재 — OSI(Open Source Initiative)는 "Llama 라이선스는 여전히 오픈소스가 아니다"라고 명시.
- **Meta가 2025년 말 Llama 후속작을 지연시키고 폐쇄형(closed-source) AI로 전략 전환 중이라는 보도 확인**(digitimes, 2025-12) — Llama 4 시장 반응 저조 + DeepSeek의 아키텍처 활용 우려가 배경으로 언급됨.
- **2026-04, Meta Superintelligence Labs가 "Muse Spark"를 Llama의 후속(대체)으로 출시** — Llama 3.1 70B는 이미 다운로드 플로우에서 제거되고 Llama 3.3 70B로 대체됨(모델 단종 실사례).
→ **§5A 블랙스완 게이트 #5("의존 AI 모델 단종 리스크") 자동거절까지는 아니나, 사전 가정("오픈소스 생태계라 리스크 낮음")과 반대되는 실제 반증 신호 확인** — Meta/Llama 자체는 단일 의존점이 아니며 생태계에 Qwen(알리바바)·Mistral·Gemma(Google)·DeepSeek 등 대안이 다수 존재해 완전한 블랙스완은 아니나, "오픈소스라 안전하다"는 낙관은 과도함. 특정 모델(Llama)에 종속된 제품 설계는 지양해야 함(멀티모델 추상화 계층 필요 — §5B와 동일한 완화책).
출처: opensource.org/blog/metas-llama-license-is-still-not-open-source, wcr.legal/llama-3-license-700m-mau-limit, digitimes.com/news/a20251211PD206 (2025-12~2026-04, 최신이나 2025-12 기사는 준-오래됨 경계)
