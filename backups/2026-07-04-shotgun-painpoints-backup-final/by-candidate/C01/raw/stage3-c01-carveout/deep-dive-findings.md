# Stage 3 Deep-dive Raw Findings — C01-카브아웃 (서드파티 LLM 추론API 독립 양자화 검증기)

조사일: 2026-07-04 | 도구: WebSearch/WebFetch만

## 1. WTP 데스크검증
- 인접 LLM 관측성 시장 요금 확인(사람들이 "LLM품질/신뢰"에 돈을 낸다는 방증): LangSmith Plus $39/seat/mo, Arize AX Pro $50/mo, Galileo Pro $100/mo, Langfuse Cloud $29/mo, Helicone Pro $79/mo. (출처: firecrawl.dev "Best LLM Observability Tools in 2026", pydantic.dev pricing comparison, 2026-05 검증 표기)
- 그러나 이 관측성 도구들은 전부 "애플리케이션 레벨 트레이싱/드리프트"이지 "참조모델과 실서빙 출력을 독립 비교해 양자화 저하 탐지"를 핵심 상품으로 파는 곳 없음(재확인).
- Giskard/HiddenLayer/Robust Intelligence(AI red-teaming/보안 플랫폼) 확인 — 전부 "적대적 공격/유해출력/프롬프트인젝션" 탐지가 핵심이며 "벤더가 광고와 다른 양자화로 서빙하는지" 검증은 제품 설명에 없음.
- FinOps 진영(AI 비용관리 도구, 2026 State of FinOps 보고서 — finops.org): 기업들이 AI API 지출 거버넌스에 예산권한을 이미 행사 중("governance and policy automation이 2026년 FinOps 1순위"). 하지만 이 도구들은 **비용 추적**이지 **품질/양자화 검증**이 아님 — 정확히 ODI 갭(비용은 감시하는데 품질은 안 함).
- 결론: 간접 WTP 증거(인접 시장에서 유사 신뢰서비스에 지불 중)는 있으나, **이 좁은 각도 자체에 지불한 실사례는 확인 안 됨** — 여전히 가정 단계.

## 2. ODI 언더서비스
- Importance: 높음 — 개발자가 "광고된 모델을 실제로 받는가"는 API 계약의 핵심.
- Satisfaction: 낮음 — OpenRouter도 self-report만 제공(자체 인정, 자사 문서: `provider.quantizations` 필드는 벤더가 스스로 신고하는 값). 독립 검증 도구 부재.
- ODI = 高Importance + 低Satisfaction → 공식상 고득점 영역.

## 3. 유통/PLG
- r/LocalLLaMA 구독자 규모: 766K members (subredditstats.com/gummysearch.com, 2026-06-30 갱신 기준) — 규칙 §4A "≥1만명 커뮤니티" 기준 압도적 충족.
- **주의(신규 발견)**: 정작 이 주제의 HN 포스트("LLM inference is nearly deterministic. We use this to audit providers", news.ycombinator.com/item?id=46156999)는 Algolia API 확인 결과 **1 point, 0 comments**로 사실상 무반응 — 원래 알려진 "792표 reddit" 신호와 대비된다. 즉 관련 커뮤니티가 크다는 것과 "이 특정 프레이밍"이 그 커뮤니티에서 즉각 화제가 됐다는 것은 별개다.
- PLG 가능성: "Verified quantization: FP16 ✅" 같은 배지/리포트를 공개 공유하는 방식으로 자가확산 가능(Calendly류 노출 패턴과 유사) — 단 실제 구현·검증은 Stage2에서.

## 4. 1인개발적합성 — 구조적 모트
- Adam Karvonen의 Token-DiFR/Activation-DiFR 기법(2025-11-28 블로그, arXiv 2511.20621)은 활성화값 분포·발산 통계에 대한 깊은 이해가 필요 — 일반 풀스택 개발자가 아니라 양자화/추론 내부구조 전문가만 "노이즈(하드웨어차이)"와 "실제 양자화 저하"를 구분하는 탐지기를 만들 수 있음.
- 이는 §1의 "좁은 스킬=구조적 모트" 기준에 부합 — LangSmith/Arize 같은 범용 관측성 기업은 이 통계기법을 핵심 역량으로 갖추고 있지 않음(제품설명에 없음, 확인됨).

## 5. 타이밍 — MRS 7신호 데스크 프록시 (§3, 갭 재평가 핵심)
| 신호 | 근거 | 점수(1-10) |
|---|---|---|
| 검색트렌드 | "LLM API 양자화 검증" 관련 전용 검색볼륨 데이터 확인 안 됨(도구 한계) — 관련 키워드 대부분 일반 LLM API 가격비교에 흡수됨 | 2.5 |
| 펀딩속도 | 이 좁은 각도의 펀딩기업 0개(재확인, Method D와 동일) | 1.5 |
| 경쟁밀도 | 직접 경쟁사 0~2개(학술 단계뿐) | 2.5 |
| 고객성숙도 | r/LocalLLaMA 핵심층은 이미 전문가급(빠른 의사결정 가능)이나 일반 개발자 대상으론 "왜 양자화가 문제인지" 교육 필요 — 혼재 | 5 |
| 인프라성숙도 | 처음부터 구축 필요(참조모델 서빙 인프라, 발산탐지 파이프라인) — 기성 통합 없음 | 3 |
| 미디어관심 | Karvonen 블로그+arXiv 4편+HN(반응 미미)+Kaspersky 블로그+CISPA 연구+PLOS One 논문(2026-02)+Google 개발자포럼 항의글+Medium 다수 — 수는 있으나 50+/yr 전문언론 커버리지는 아님 | 5.5 |
| 규제명확성 | EU AI Act에 "양자화 공시" 특정 요구 없음(확인, 아래 §8 참조) — 프레임워크 부재 | 2 |

가중평균 MRS = 0.15(2.5)+0.15(1.5)+0.15(2.5)+0.20(5)+0.15(3)+0.10(5.5)+0.10(2)
= 0.375+0.225+0.375+1.0+0.45+0.55+0.2 = **3.175 / 10**

§3 desk-proxy 밴드(MRS≥7 강함·4-7 보더라인·<4 약함) 적용 → **MRS ≈ 3.2 = 약함(too early)**.

**갭 재평가 결론**: 사용자가 지시한 "학술관심=임박상용화 반대신호일 수 있다"는 갭이 실제로 확인됨 — 미디어관심 신호는 존재하지만(5.5/10, 낮지 않음) 펀딩속도·경쟁밀도·인프라성숙도가 전부 바닥권(1.5~3)이라 종합 MRS는 낮다. 즉 "학술 관심 자체는 있지만 시장 진입 신호(자본·경쟁자·인프라)는 아직 형성되지 않은 전형적 too-early 프로파일"로 확인됨. Method D 결과("경쟁사 없음")를 "지금 진입하기 좋다"로 해석하면 안 되고, MRS로 보면 오히려 "아직 이르다"는 반대 해석이 성립한다 — 두 신호가 모순되는 것이 아니라 같은 사실(경쟁자 없음)을 Method D는 "리스크 낮음"으로, MRS는 "시장 미성숙"으로 각각 다른 축에서 해석한 것.

## 6. 페인빈도×강도 (§2B)
독립 데이터포인트 재확인(§4-2-4, 서로 다른 맥락/시점):
1. r/LocalLLaMA 792표 스레드(2025-10) — 서드파티 추론 벤더의 몰래 양자화 의혹.
2. Google 개발자포럼 "Serious Breach of Developer Trust and Stability" 스레드(2025-05, gemini-2.5-pro-preview 엔드포인트 무단 리다이렉트).
3. OpenAI GPT-5.5 커뮤니티 불만(2026-02, "Pro 사용자가 GPT-5.2로 몰래 다운그레이드" 확인 사례, KuCoin 뉴스 인용).
4. CISPA 학술연구 — 복잡한 의료질의 정확도가 Gemini 2.5 직접호출 83%→로그프록시 경유 37%로 급락 확인(정량 데이터).
5. PLOS One 논문(2026-02) — 배포된 트랜스포머 서비스 전반의 "행동 드리프트" 확인, 단 원인귀속은 벤더 비공개로 추정 불가.
6. Karvonen 블로그+arXiv 4편(2511.20621/2504.04715/2506.06975/2410.20247) — 학계의 독립적 반복 관심.
7. Kaspersky 블로그(업계 인정: "불량 프록시의 모델 치환"이 인정된 리스크 카테고리로 문서화).

→ 7개 서로 다른 맥락/출처의 독립 DP 확보, §4-2-4의 5개 기준 충족. **단일 강한 스레드가 아니라 다중 확인된 반복 패턴**으로 재분류 — 이는 원래 배경 설명("단일 강한 스레드지만 792표는 강한 신호")보다 실제로는 더 강한 근거임이 확인됨.
→ 매트릭스 위치: 빈도 HIGH(반복적으로 여러 벤더·여러 시점에서 발생) × 강도 HIGH(개발/제품 신뢰 훼손, 정량 정확도 손실 확인) = **Sweet Spot** (구독형 모델에 적합).

## 7. 감점요인
- **인프라/운영 복잡도(landmine)**: 지속적 검증은 "한 번 만들고 끝"이 아니라 (a) 신규 모델/신규 프로바이더가 나올 때마다 참조 구현 갱신, (b) 발산탐지 파라미터를 하드웨어차이(원래 노이즈)와 실제양자화 저하로 구분하는 지속 캘리브레이션, (c) 참조모델 자체 추론비용(COGS)이 필요 — 1인 개발자에게 실질적 상시 운영부담. **적용: -10점**.

## 8. 리스크게이트 (§5)
- **5A 블랙스완**: 5항목 중 완전 충족(auto-reject) 없음. 다만 2번(빅테크/플랫폼 로드맵 겹침)은 **부분 겹침**(§5A 파샬힛 판단) — OpenRouter가 이미 self-report 필드를 제공 중이고 "Auto Exacto"(품질 라우팅) 기능을 2026-03 출시하는 등 품질 관련 투자를 계속 늘리고 있어, 향후 자체 독립검증 기능을 흡수할 가능성이 있음. 그러나 OpenRouter의 로드맵에 "독립 참조모델 비교 검증"이 명시된 바는 없음(문서 확인 결과 self-report 수준에 머묾) — **파샬힛으로 분류, 완전 킬 아님**. 대신 경쟁공백 점수에 캐리오버 반영(아래 스코어 참조).
- 3(EU AI Act 금지목록): 해당 없음.
- 4(마진 0 이하 리스크): 참조모델 추론 비용 상승 시 마진 압박 가능 — 위 감점요인과 중복 반영하지 않고 인프라복잡도 항목에 흡수.
- 5(모델폐기위험): 참조로 쓰는 오픈모델이 폐기돼도 다른 참조모델로 교체 가능 — 낮음.
- **5B API의존성**: 오히려 이 제품은 여러 프로바이더를 동시에 감시하는 구조라 단일 API 의존 리스크는 낮음(도구 자체가 벤더중립적으로 설계 가능).
- **5C 규제분류**: 최소위험 — 오히려 컴플라이언스/벤더리스크 감사 도구로 프레이밍하면 규제 우호적일 수 있음. EU AI Act에 양자화 공시 특정 요구는 없음(확인).
- **5D 방어력(Motte-and-Bailey)**: Bailey(빠른 진입) = r/LocalLLaMA/HN 커뮤니티 신뢰 축적. Motte(굳히기) = 시간축적형 "프로바이더 신뢰도 이력 데이터베이스"(다른 데이터가 없이는 카피 불가) + 통계기법 전문성. 그러나 **OpenRouter 자체 흡수 위험은 실질적이고 문서화됨** — OpenRouter가 이미 "Auto Exacto"로 품질 이슈에 투자 확대 중이므로, OpenRouter가 직접 이 기능을 내재화하면 OpenRouter 생태계 내 시장이 소멸할 위험이 있음(단, OpenRouter 밖의 직접 API/타 애그리게이터 대상 시장은 남음).

## 9. 수요크로스체크 (§6)
- 원 스레드 외 추가 확인: Google 개발자포럼 항의글, OpenAI GPT-5.5/Pro 다운그레이드 보도(KuCoin), CISPA 학술연구, PLOS One 논문, Kaspersky 블로그, DigitalOcean "The Silent Versioning Problem" 튜토리얼, Medium 다수("Your LLM App Is Degrading Right Now. You Just Cannot See It.") — 전부 확인됨. §6 목록의 G2/Capterra/구인공고는:
  - G2: OpenRouter 리뷰 자체에 "제공자별 품질 불일치" 언급 확인(단, 벤치마킹 권장 수준의 일반 조언, 전용 검증도구 요구는 아님).
  - Trustpilot: OpenRouter TrustScore 1.7/5(41개 리뷰, 79% 1성) — 주로 고객지원 응답지연 불만이며 양자화 검증 요구는 주된 불만이 아님(사유 다름, 톤 다운 필요).
  - 구인공고: "AI 리스크/컴플라이언스 전문가" 채용은 급증 확인되나(YoY AI엔지니어 채용 109%↑) "third-party 추론API 양자화 검증" 특정 직무는 확인 안 됨 — 인접 신호로만 카운트.

## 10. 바텀업 TAM
- 참조 가격대: 인접 LLM관측성 도구 Pro티어 $50-100/mo, 엔터프라이즈 벤더리스크 도구는 통상 더 높음(수백~수천/mo).
- ICP 추정: OpenRouter 등 애그리게이터를 상용 이용하는 개발팀·스타트업 규모 — OpenRouter 자체가 "수천 개 앱, 수백만 개발자 트래픽" 규모로 알려져 있으나(정확한 유료화 가능 팀 수는 데스크로 특정 불가, ⚠️가정), 보수적으로 5,000~20,000개 팀이 잠재 유료고객이라 가정.
- 바텀업 계산: 5,000~20,000팀 × $49~99/mo × 12 = 연 $2.9M~$23.8M — SaaS 전체 시장 규모로는 작지만, 솔로빌더 SOM(전체의 1~3%)으로는 연 $30K~$700K 수준 — "1인 개발자 지속가능 사업" 범위에 들어맞되 "대규모 벤처" 규모는 아님.
- **⚠️ 가정**: 유료전환 가능 팀 수는 화이트리스트 출처(Statista/Crunchbase 등)로 직접 확인 안 됨 — OpenRouter 자체 트래픽 통계 비공개. Top-down 대조 15% 이내 검증 불가(데이터 부재) — 이 갭은 1차 조사(잠재고객 서베이) 없이는 해소 불가로 명시.

## 11. §8 과금모델/boring vertical
- 과금모델: 하이브리드(기본 구독 $49-99/mo 지속 모니터링 대시보드 + 모니터링 대상 프로바이더/모델 수에 따른 사용량 과금) — 2025 하이브리드 과금 트렌드(§8, ~21% 업리프트)에 부합.
- TTV: 설정(참조모델 연결, API 프록시 설정)에 1시간 이상 소요 예상 → Trial 모델이 Freemium보다 적합. 단, PLG 유도를 위해 "공개 프로바이더 신뢰도 리포트"(무료, 스팟체크 1회성)를 리드마그넷으로 병행 가능.
- Boring vertical 관점: "벤더 신뢰/QA 감사"는 전형적인 지루한 운영 카테고리(§8 91% 유지 vs 78-85% 참조) — 워크플로우 깊이가 쌓이면(이력 데이터베이스) 리텐션에 유리.

## 출처 전체 목록
- https://www.confident-ai.com/knowledge-base/compare/10-llm-observability-tools-to-evaluate-and-monitor-ai-2026
- https://www.firecrawl.dev/blog/best-llm-observability-tools
- https://pydantic.dev/articles/ai-observability-pricing-comparison
- https://adamkarvonen.github.io/machine_learning/2025/11/28/difr.html
- https://arxiv.org/html/2511.20621 (DiFR)
- https://arxiv.org/html/2504.04715 (Auditing Model Substitution)
- https://arxiv.org/pdf/2506.06975 (Rank-Based Uniformity Test)
- https://arxiv.org/pdf/2410.20247 (Model Equality Testing)
- https://arxiv.org/html/2511.02620v3 (Verifying LLM Inference to Detect Model Weight Exfiltration)
- https://news.ycombinator.com/item?id=46156999 (HN — Algolia API 확인, 1 point/0 comments)
- https://openrouter.ai/docs/guides/routing/provider-selection
- https://openrouter.ai/blog/announcements/auto-exacto/
- https://precedenceresearch.com/ai-inference-as-a-service-market (AI Inference-as-a-Service $23.4B 2026 → $197.5B 2035)
- https://gummysearch.com/r/LocalLLaMA/ , https://subredditstats.com/r/LocalLLaMA (766K members, 2026-06-30 기준)
- https://me-en.kaspersky.com/blog/llm-agregators-ai-api-proxy-risk-mitigation/25905/ (CISPA 83%→37% 정확도 연구 인용)
- https://www.g2.com/products/openrouter/reviews , https://www.trustpilot.com/review/openrouter.ai (TrustScore 1.7/5, 41 리뷰, 2026-05 기준)
- https://www.giskard.ai/ , https://www.giskard.ai/products/llm-evaluation
- https://data.finops.org/ (State of FinOps 2026)
- https://artificialintelligenceact.eu/article/50/ (EU AI Act 투명성 조항 — 양자화 특정 요구 없음 확인)
- https://nanonets.com/blog/chatgpt-and-gemini-getting-dumber/ , https://www.digitalocean.com/community/tutorials/model-silent-versioning-problem , https://www.kucoin.com/news/flash/openai-users-report-gpt-5-5-performance-drop-model-downgraded-silently , https://medium.com/@anilAmbharii/your-llm-app-is-degrading-right-now-you-just-cannot-see-it-2f64410a61cc

## 접근 실패 체크리스트 (규칙1)
- [ ] r/LocalLLaMA 원본 792표 스레드 원문 — WebSearch로 직접 스레드 URL 확보 실패(2회 검색 0건, Reddit 인덱싱 약점) — **재조사 필요(규칙2, browsermcp/Playwright 금지 지시로 이번 세션에서는 미실행)** — 2026-07-04
- [x] HN item 46156999 — WebFetch 429 실패했으나 Algolia API로 우회 성공(1 point/0 comments 확인) — 2026-07-04
