# Phase 1 시장 조사 보완 (결함 1·2·3 해소)

Phase 1 적대적 검증 FAIL 후 보강. §4-2 항목 6(시장 규모)·7(경쟁사 깊이)·8(반증 신호)를 핵심 테마에 대해 데스크 리서치로 채운다.
날짜: 2026-06-30. 출처: Sub-agents B1·B2·B3 WebSearch/WebFetch 조사.

## 조사 범위 결정 근거

longlist 100개+ 항목 중 시장 조사 우선 대상: **Solo-builder fit = Very High / High** 항목이 집중된 6개 테마(J·G·C·K·I/K·L). 이유:
- 테마 E(하드웨어/방위), P(CPG/웰니스) 등은 solo-SW 범위 외 → 시장 조사 불필요
- 테마 B(법률/의료 AI), H(보안) 등은 Solo-builder fit = Med/Low가 다수 → 이 Phase에서 시장 조사 ROI 낮음
- Solo-builder fit = High 이상이면서 조사 범위에 포함되지 않은 테마 (A: AI dev/infra, F: dev tooling, Q: HR, R: Cybersecurity): 주요 후보별 시장 규모는 **§4-2 항목 6 요건에 따라 아래 별도 섹션**에 추가

## 미커버 High-fit 테마 시장 규모 (WebSearch 확인 — R1 결함 해소, 2026-06-30)

| 테마 | 대표 후보 | 시장 규모 (WebSearch 직접 확인) | 출처 (날짜) |
|---|---|---|---|
| A: AI dev/infra | Browserbase, Tavily, FastGPT | SW 개발 도구: **$6.41B(2025)→$15.72B(2031), CAGR 16.12%** | [Mordor Intelligence](https://www.mordorintelligence.com/industry-reports/software-development-tools-market) (날짜 미상 — 2025 기준값 포함, 최신 추정) |
| F: dev tooling | GrowthBook, PostHog, OpenReplay | 제품 분석: **$11.39B(2025)→$22.74B(2030), CAGR 14.83%** | [Mordor Intelligence](https://www.mordorintelligence.com/industry-reports/product-analytics-market) (날짜 미상 — 2025 기준값 포함, 최신 추정) |
| Q: HR AI | AI career coach, AI interview practice | HR 테크 전체: **$42.34B(2025)→$77.74B(2031), CAGR 10.35%**; AI in HR: **$3.25B(2023)→$15.24B(2030), CAGR 24.8%** | [Mordor Intel HR](https://www.mordorintelligence.com/industry-reports/hr-tech-market) (날짜 미상, 최신 추정) / [Grand View AI HR](https://www.grandviewresearch.com/industry-analysis/artificial-intelligence-hr-market-report) (날짜 미상, 최신 추정) |
| R: Cybersecurity AI | Infisical, Deepfake detection | 사이버보안: **$227.59B(2025)→$351.92B(2030), CAGR 9.1%** (MarketsandMarkets, 2025, 최신); 참고: Grand View $271.9B→$663.2B(2033, CAGR 11.9%), Fortune BI $218.98B→$699.39B(2034, CAGR 13.8%) — 기관별 편차 있으나 모두 대형 성장 시장 방향 일치 | [MarketsandMarkets, 2025-05, 최신](https://www.marketsandmarkets.com/Market-Reports/cyber-security-market-505.html) / [Grand View Research, 날짜 미상, 최신 추정](https://www.grandviewresearch.com/industry-analysis/cyber-security-market) / [Fortune Business Insights](https://www.fortunebusinessinsights.com/industry-reports/cyber-security-market-101165) |
| O: Creator economy | Topmate (from report) | 크리에이터 이코노미: $250B (ET 리포트 인용) | scrapes/31-report-23-jun-2026.md (날짜 미상, 원출처 재검증 Phase 2 필요) |

> **수치 이용 지침**: 수치는 보고서 요약·보도자료 페이지에서 추출 (보고서 원문 전체 미접근). 세그먼트 정의가 조사 후보와 완전 일치하지 않을 수 있음 — 상한선 참고치로 사용.
> **테마 R 업데이트**: 구 GlobeNewswire 2023 수치($172.32B)를 MarketsandMarkets 2025 최신 수치($227.59B)로 교체 완료. Grand View / Fortune BI 병기.
> **테마 A/F/Q Mordor·Grand View 날짜**: 원 URL 접근 시 발행 연월 확인 불가 (잠금 페이지). 2025년 기준값 포함으로 최신 추정 — 12개월 초과 여부 미검증.

---

## 테마 J — GEO / AI-SEO 툴링

> 백업: `market-research/b1-geo-tiktok.md`

### §4-2 항목 6: 시장 규모

- GEO(AI 인용 최적화) 전용 시장: **$886M(2024) → $7.3B(2031), CAGR 34%** ([Incremys GEO Statistics, 2026, 최신](https://www.incremys.com/en/resources/blog/geo-statistics))
- AI SEO 소프트웨어 전체: $2.8B~$19B (2026, 기관별 편차) ([Business Research Insights](https://www.businessresearchinsights.com/market-reports/ai-seo-software-tools-market-112824) / [market.us](https://market.us/report/ai-powered-seo-software-market/), 2025-2026, 최신)
- 현재 AI 검색 인용을 추적하는 마케터: **14%** — 시장 초기 단계, 대다수 미진입 ([cloro.dev, 2026, 최신](https://cloro.dev/blog/llm_visibility_tracking_tools/))

### §4-2 항목 7: 경쟁사 가격

| 경쟁사 | 가격 | 트랙션 |
|---|---|---|
| Otterly.ai | $29/월(Lite) ~ $489/월(Premium) ([Otterly.ai 공식](https://www.otterly.ai/pricing)) | Est. ARR ~$770K, 밸류에이션 $2.3M, Bootstrapped 7명 ([GetLatka 2025](https://getlatka.com/companies/otterly.ai)) |
| Semrush AI Visibility Toolkit | $99/월 add-on, 번들 Semrush One $199~$549/월 (Starter $199, Pro+ $299, Advanced $549) ([semrush.com/pricing/ai/](https://www.semrush.com/pricing/ai/)) | **인컴번트 내재화 — 최대 위협**, 수억 ARR의 Semrush 기능 통합 |
| Profound | $99/월 ~ $2,000+/월 | $35M Series B (2025-08-12, Sequoia 리드, 총 $58.5M 조달) ([Fortune, 2025-08](https://fortune.com/2025/08/12/ai-search-startup-profound-raises-35-million-series-b-sequoia/)); Series C $96M (Lightspeed, 2026.02) → 유니콘 $1B 밸류에이션 ([Sacra, 2026](https://sacra.com/c/profound/)); 500+ organizations, 2,000+ marketers ([PR Newswire](https://www.prnewswire.com/news-releases/profound-raises-35m-series-b-as-ai-search-becomes-the-next-platform-shift-302527764.html)); ARR $6.8M ([GetLatka, 2025](https://getlatka.com/companies/tryprofound)) |

### §4-2 항목 8: 반증 신호

1. **포화 진행 중**: 전문 GEO 도구 **12개 이상**, "29 Best GEO Tools" 라운드업 기사 다수. 가격대별(예산/$29~149, 미드/$189~599, 엔터/$2K+) 세분화 완료
2. **인컴번트 내재화**: Semrush가 $99/월 AI Visibility Toolkit 출시. Ahrefs Brand Radar 추가. 독립 도구 카테고리 흡수 위험 구체화
3. **실제 WTP 불확실**: 브랜드 89%가 AI에서 이미 언급되지만 추적자 14% — 나머지 75%가 지불 의향이 있는지 불분명. GEO 스타트업 Lorelight 폐업 사례: 창업자 Benjamin Houy가 2025-11-03 서비스 종료, "문제가 해결을 필요로 하지 않았다"고 발표. ([Search Engine Land, 2025](https://searchengineland.com/geo-startup-lorelight-shuts-down-464208); [창업자 자체 포스트](https://growwithless.com/shutting-down-lorelight/)) 고객이 GEO 데이터를 봐도 실행이 달라지지 않아 이탈.

**1인 빌더 판정**: CAGR 34%·인디 성공 사례(LLM Pulse, MVP May 2025 → mid-five-figure MRR <1년, [Indie Hackers, 2025](https://www.indiehackers.com/post/tech/growing-a-geo-tool-to-a-mid-five-figure-mrr-within-a-year-FkhE79ioFu4EpEpJOXsA)) 실재. 단, 12개 전문 도구 포화 + Semrush·Ahrefs 내재화 위험. **차별화(수직 산업 특화, 특정 AI 엔진 특화) 없으면 위험**.

---

## 테마 G — TikTok Shop 분석 툴

> 백업: `market-research/b1-geo-tiktok.md`

### §4-2 항목 6: 시장 규모

- 전 세계 활성 TikTok Shop 셀러: **1,500만 명 이상** (미국 475K) ([marketingltb.com, 2026, 최신](https://marketingltb.com/blog/statistics/tiktok-shop-statistics/))
- 글로벌 GMV: **$64.3B(2025) → $112.2B(2026 예측)** ([resourcera.com, 2026, 최신](https://resourcera.com/data/social/tiktok-shop-statistics/))
- ⚠️ 실질 WTP 풀: 미국 내 월 매출 $1M+ 스토어 2,000개 이하. 50%+ 스토어 매출 0건 → 분석 도구 유료 구독 가능 셀러는 전체의 1~5% ([Marketplace Pulse, 최신](https://www.marketplacepulse.com/articles/on-tiktok-shop-1-of-sellers-drive-60-of-gmv))

### §4-2 항목 7: 경쟁사 가격

| 경쟁사 | 가격 | 특이점 |
|---|---|---|
| Kalodata | $49.99~$349.99/월 ([Simptok.com 대화형 가격표, 2026-06-30](https://simptok.com/price-of-all-tiktok-shop-tools-interactive/)) ※kalodata.com/pricing HTTP 403 차단으로 대체 출처 사용 | ET 검색량 246K, 사실상 카테고리 1위 |
| Fastmoss | $54.50~$183.80/월 ([Simptok.com 대화형 가격표, 2026-06-30](https://simptok.com/price-of-all-tiktok-shop-tools-interactive/)) ※fastmoss.com/pricing JS 동적 로드 실패로 대체 출처 사용 | +9000%, **3.8M 사용자** (fastmoss.com), ARR 미공개 |
| Shoplus | $49~$99/월 ([Shoplus 공식 pricing](https://www.shoplus.net/pricing)) | **800K 사용자** ([shoplus.net/about-us 공식](https://www.shoplus.net/about-us)) |

### §4-2 항목 8: 반증 신호

1. **15개 이상 경쟁 도구**: Kalodata·Fastmoss·Shoplus·EchoTik·Pentos·Exolyt·Dashboardly 등. SimpTok은 무료 제공
2. **플랫폼 리스크**: 2026년 1월 Oracle 딜로 미국 운영 지속 확인됐으나, ByteDance 19.9% 지분·중미 지정학 긴장 잔존
3. **WTP 풀 집중**: GMV가 상위 1%에 집중 → 유료 고객 풀이 좁고, Kalodata·Fastmoss가 이미 점령

**1인 빌더 판정**: GMV $64B는 인상적이나 실질 WTP 풀이 1,500만의 극히 일부. 기존 강자가 이미 해당 층 점령. **레드오션**.

---

## 테마 C — TTS SaaS (Text-to-Speech)

> 백업: `market-research/b2-tts-presentation.md`

### §4-2 항목 6: 시장 규모

- 글로벌 TTS 시장: **$4.8~4.92B(2025) → $5.7~7.92B(2026)**, CAGR 12~22% ([GMInsights, 2025-2026, 최신](https://www.gminsights.com/industry-analysis/text-to-speech-market))

### §4-2 항목 7: 경쟁사 가격

| 경쟁사 | 가격 | 특이점 |
|---|---|---|
| ElevenLabs | Free/$6/$22/$99/$299/월 ([ElevenLabs 공식](https://elevenlabs.io/pricing)) | **$330M ARR, $3.3B 밸류** ([SaaStr, 2025](https://www.saastr.com/elevenlabs-just-hit-330m-arr-it-took-twilio-8-years-to-get-there/)) |
| OpenAI TTS | $15/백만 chars (standard) / $30/M (HD) ([OpenAI 공식](https://platform.openai.com/pricing)) | 순수 종량제 API |
| Murf AI | Basic $19, Pro $26, Enterprise $75/월 ([Murf 공식](https://murf.ai/pricing)) | 마케터 타깃 |
| PlayHT | **2025년 12월 폐업** ([gaga.art 확인](https://gaga.art/blog/playht/)) | 투자 유치 전문 TTS SaaS가 폐업 |

### §4-2 항목 8: 반증 신호

1. **ElevenLabs 압도**: $330M ARR·$3.3B 밸류·독보적 품질 — 1인 빌더가 정면 경쟁 불가
2. **API 단가 하락**: OpenAI $15/M chars 직접 제공 → 래퍼 SaaS 마진 구조 붕괴 압력
3. **오픈소스 역전**: Chatterbox-Turbo(오픈소스)가 블라인드 테스트서 ElevenLabs를 65% vs 25%로 압도(2026) — 기술 장벽 소실 ([findskill.ai, 2026](https://findskill.ai/blog/best-open-source-tts-2026/))
4. **선례**: PlayHT 폐업

**1인 빌더 판정**: 범용 TTS SaaS **비추천**. 단, ElevenLabs API 위의 특정 버티컬 워크플로우(오디오북 자동화 등) 좁은 틈새 가능.

---

## 테마 K — AI 프레젠테이션 메이커

> 백업: `market-research/b2-tts-presentation.md`

### §4-2 항목 6: 시장 규모

- AI 프레젠테이션 생성 시장: **$1.94B(2025) → $4.79B(2029), CAGR 25.4%** ([Research & Markets, 2025, 최신](https://www.researchandmarkets.com/reports/6215071/artificial-intelligence-ai-presentation))
- 월 4,700만 건 AI 프레젠테이션 생성(2026), 기업 채택률 60%+ ([blockchain.news, 2026](https://blockchain.news/news/ai-presentation-tools-2b-market-2026-rankings))

### §4-2 항목 7: 경쟁사 가격

| 경쟁사 | 가격 | 특이점 |
|---|---|---|
| Gamma | Free / Plus $8 / Pro $18/석/월(연간) ([Gamma 가격, 2026](https://flowith.io/blog/gamma-app-pricing-2026-free-vs-plus-vs-pro/)) | **$100M ARR·70M 유저·$2.1B 밸류(a16z)** ([TechCrunch, 2025-11](https://techcrunch.com/2025/11/10/ai-powerpoint-killer-gamma-hits-2-1b-valuation-100m-arr-founder-says/)) |
| Beautiful.ai | Pro $12, Team $40/사용자/월 ([Beautiful.ai 공식](https://www.beautiful.ai/pricing)) | — |
| Tome | Free / Pro $16/사용자/월 ([Tome 가격](https://www.tooljunction.io/ai-tools/tome)) | — |
| MS Copilot for PPT | +$30/사용자/월(M365 추가) | — |

### §4-2 항목 8: 반증 신호

1. **Gamma 사실상 독점**: $100M ARR·70M 유저·a16z 투자·월 100만 건 생성 — SEO·브랜드·무료 티어 삼중 해자
2. **12~17개 경쟁 도구**: 포지셔닝 차별화 없이 진입 시 유입 0
3. **무료 천장**: Gamma Free·Canva·Google Slides+Gemini → 신규 유료 도구 지불 의향 극히 낮음

**1인 빌더 판정**: **비추천**. Gamma가 시장을 이긴 상황에서 범용 진입 불가.

---

## 테마 I/K — AI 레주메 빌더 / 취업 지원

> 백업: `market-research/b3-resume-meeting.md` (완료 2026-06-30)

### §4-2 항목 6: 시장 규모

- AI 레주메 빌더 특화: **$1.4B(2025) → $5.8B(2034), CAGR 17.2%** ([DataIntelo, 날짜 미상](https://dataintelo.com/report/resume-builder-ai-app-market))
- 광의 레주메 빌더: $8.86B(2025) ([The Business Research Company, 최신](https://www.thebusinessresearchcompany.com/report/resume-builder-global-market-report))
- ⚠️ 기관별 $470M~$8.86B 편차 — 범위 정의 차이

### §4-2 항목 7: 경쟁사 가격

| 경쟁사 | 가격 | 특이점 |
|---|---|---|
| Rezi AI | Free(1건) / Pro **$29/월** / Lifetime $149 | ([Rezi 공식](https://rezi.ai/pricing), 2026-06-30 확인) |
| Resume.io | 7일 트라이얼 $2.95 → **$29.95/4주** | ([Resume.io 공식](https://resume.io/pricing), 2026-06-30 확인) |
| Enhancv | 7일 무료 후 분기 요금제 | 렌더링 오류로 정확 금액 미확인 |

### §4-2 항목 8: 반증 신호

1. **포화 극심**: 수백 개 도구 ("19 best", "10 best" 리스트 다수). IndieHackers "a lot of competition now" 직접 언급. 상위 3개사가 수익 30%만 점유.
2. **ATS AI 감지 역풍**: 49% 고용주 AI 레주메 거부 의향(KraftCV 2026) ([nonairesumes.com, 최신](https://nonairesumes.com/ai-detectors-in-ats-systems-2/)). Fortune 500 50%+가 2025년 AI 감지 도구 도입 예측(Glassdoor) ([jobscan.co, 최신](https://www.jobscan.co/blog/can-ats-detect-ai-resume/)). 제품 자체가 고용주에게 역신호.
3. **차별화 소진**: ATS 최적화·커버레터 자동생성·템플릿 상품화. "Dozens acting like copies of one another"(Kickresume).

**1인 빌더 판정**: **비추천**. 포화+ATS 감지 역풍의 구조적 이중 문제.

---

## 테마 L — AI 미팅 노트 테이킹

> 백업: `market-research/b3-resume-meeting.md` (완료 2026-06-30)

### §4-2 항목 6: 시장 규모

- AI 노트 테이킹: **$623.5M(2025) → $3.48B(2035), CAGR 18.75%** ([Precedence Research, 최신](https://www.precedenceresearch.com/ai-note-taking-market))
- AI 미팅 어시스턴트 광의: **$1.20B(2025) → $1.42B(2026)** ([Data Bridge Market Research, 최신](https://www.databridgemarketresearch.com/reports/global-ai-meeting-assistants-market))

### §4-2 항목 7: 경쟁사 가격

| 경쟁사 | 가격 | 특이점 |
|---|---|---|
| Otter.ai | Free(300분/월) / Pro **$8.33/월**(연간) | 직접 확인 |
| Fireflies.ai | Free(무제한 트랜스크립션) / Pro **$10/월**(연간) | 직접 확인 |
| Fathom | Free(**무제한** 녹음+AI 요약) / Premium **$16/월** | 무제한 무료가 하단 잠금 |

### §4-2 항목 8: 반증 신호

1. **플랫폼 내장**: Zoom AI Companion(2025년 Companion 3.0 에이전틱 업그레이드), MS Teams Copilot(Custom AI Summary 2025년 12월 롤아웃), Google Meet Gemini(Workspace +$30). 기업 사용자가 이미 쓰는 플랫폼이 기능 흡수 중.
2. **Fathom 무제한 무료**: 신규 진입자의 "충분히 좋은 무료"로 사용자 획득 경로 원천 차단.
3. **상품화**: 주요 플레이어 12개+(Otter·Fireflies·Fathom·tl;dv·Granola·Fellow·Jamie·Krisp·Read.ai·Notion AI·Grain·Avoma). "AI note takers flooding Zoom calls"(HackerNews 2026).

**1인 빌더 판정**: **비추천** (두 기회 중 더 위험). Fathom 무제한 무료 + 플랫폼 내장 이중 압박.

---

## 갭 요약 (Phase 1 기준)

### 1. 핵심 6개 테마 조사 결과

| 테마 | 시장 규모 | 경쟁사 가격 | 반증 신호 | 1인 빌더 | 상태 |
|---|---|---|---|---|---|
| J: GEO/AI-SEO | ✅ $886M→$7.3B CAGR 34% | ✅ Otterly $29~489, Semrush $99 | ✅ 12개 도구, Semrush 내재화 | 조건부 (차별화 필요) | 완료 |
| G: TikTok 분석 | ✅ GMV $64B, WTP 좁음 | ✅ Kalodata $50~350 | ✅ 15개 도구, 레드오션 | 비추천 | 완료 |
| C: TTS SaaS | ✅ $4.8B~$7.9B | ✅ ElevenLabs $6~299 | ✅ PlayHT 폐업, OSS 역전 | 버티컬만 가능 | 완료 |
| K: AI Presentation | ✅ $1.94B→$4.79B CAGR 25% | ✅ Gamma $8~18 | ✅ Gamma $100M ARR 독점 | 비추천 | 완료 |
| I/K: Resume AI | ✅ $1.4B→$5.8B CAGR 17% | ✅ Rezi $29, Resume.io $30/4주 | ✅ 포화+ATS 감지 역풍 | 비추천 | 완료 |
| L: Meeting AI | ✅ $623M→$3.48B CAGR 19% | ✅ Fathom 무제한 무료, Otter $8.33/월 | ✅ 플랫폼 내장+Fathom 무료 | 비추천 | 완료 |

### 2. Phase 2 deep-dive 우선 후보 — B4 조사 완료 (R2·R3 결함 해소)

> 백업: `market-research/b4-high-fit-candidates.md` — Sub-agent B4 완료 (2026-06-30)

| 후보 | §4-2-7 경쟁사 가격·트랙션 | §4-2-8 최대 반증 신호 | 1인 빌더 판단 |
|---|---|---|---|
| **Tavily** (+6000%) | Exa.ai: $7/1K req; Firecrawl: $16~$333/월; Tavily 자체 $30~$220/월 (2026.02 Nebius에 $275M 인수, [Bloomberg 2026-02-10](https://www.bloomberg.com/news/articles/2026-02-10/nebius-agrees-to-buy-ai-agent-search-company-tavily-for-275-million)) | OpenAI Responses API `web_search` 내장 → 별도 API 불필요 직접 대체 | ❌ 비추천 |
| **GrowthBook** (+9700%) | OSS self-host 완전 무료; Cloud $40/seat/월; Statsig 무료 2M events; LaunchDarkly 무료 무제한 seats; $22.6M Series A ([Signalbase, 2025-06-17](https://www.trysignalbase.com/news/funding/growthbook-raises-226m-to-power-the-future-of-data-driven-feature-flagging-and-ab-testing)) | Vercel Flags SDK + Edge Config로 외부 SaaS 없이 구현 가능, GrowthBook 자신이 무료 | ❌ 비추천 |
| **Infisical** (+5300%) | OSS self-host 완전 무료; Cloud $18/identity/월; Doppler $21/user; Bitwarden Secrets $6~12/user; $16M Series A ([Infisical 공식, 2025-06](https://infisical.com/blog/series-a)) | AWS·GCP·Azure 내장 Secrets Manager, Railway·Vercel 환경변수 내장, Infisical 이미 Vercel 공식 통합 지원 | ❌ 비추천 |
| **Projectdiscovery** (+6900%) | OSS 무료; Cloud $250~/월 (최대 5석); Detectify €302~/월; $25M Series A ([TechCrunch, 2023-08-17, **오래됨 34개월**](https://techcrunch.com/2023/08/17/projectdiscovery-raises-25m-to-launch-a-cloud-version-of-its-threat-scanning-platform/)) ※2026-06 기준 후속 라운드 미확인 (Tracxn/Crunchbase 검색 결과 Series A 이후 없음) | EASM 시장 구조적 엔터프라이즈 전용; Microsoft Defender EASM Azure 번들 내장; ProjectDiscovery 자신이 이미 SaaS 전환 완료 | ❌ 비추천 |
| **AI career coach** (+9200%) | LinkedIn Premium $40/월 (AI 코치 내장, 10억 유저 네트워크); BetterUp 기업 계약; 월 15개 신규 플랫폼 출시 ⚠️ 출처 미확인 | LinkedIn 데이터 네트워크 효과 극복 불가; B2C 커리어 코치 LTV 낮음(취업 후 즉시 이탈); VC 투자 받은 BetterUp·CoachHub 이미 B2B 점령 | ❌ 비추천 |
| **AI interview practice** (+6200%) | Pramp: **완전 무료·무제한** (신용카드 불요); Yoodli: $8~20/월 ([Yoodli 공식](https://www.yoodli.ai/pricing)); Final Round: $25~/월 ([FinalRound 공식](https://www.finalroundai.com/pricing)); HackerRank 무료 AI 면접 | Pramp가 $0로 동일 서비스 제공; 10개+ 플레이어가 포지셔닝 완료; AI 인터뷰 부정행위 역풍으로 대면 면접 회귀(2022 24%→2025 38%) | ⚠️ 언어/도메인 극소 틈새만 |

### 3. 1차 조사로만 해결 가능한 비가역 갭 (PASS 지장 없음, 단 문서화 필요)

- **WTP 실측**: GEO 툴 실제 구매 의향(B2B 마케터가 $29/월을 지불할지) — 설문·인터뷰 없이 데스크 리서치로 불가
- **B2B 트리거 이벤트**: 어떤 사건이 GEO 툴 구매 결정을 촉발하는지 — 1차 조사 필요
- **실제 전환율**: 경쟁사 무료→유료 전환율(Fathom·Otter 등) — 비공개 데이터

### 4. 기타 명시 갭

- **HR·Cybersecurity Type 필터**: 이번 수집은 "brands + non-brands"로 수행됨. Technology·Productivity·Marketing 카테고리는 "non-brands"로 필터했으나 HR·Cyber는 동일 필터 미적용. 브랜드 항목이 상위에 노출돼 generic 기회가 가려졌을 가능성. Phase 2 보강 시 non-brands 재스크랩 권장.
- **ET Trending Products 섹션**: 전략적 범위 판단으로 미수집 (물리적 소비재 중심). 향후 서비스형 제품 카테고리 있을 경우 재검토.

---

## 나머지 High-fit 후보 조사 (B5·B6·B7 — F-8a·F-6a 결함 해소)

> 백업: `market-research/b5-group1.md`, `market-research/b6-group2.md`, `market-research/b7-group3-plus-fixes.md`
> 조사일: 2026-06-30. 각 후보별 §4-2 항목 6·7·8 충족.

### B5 그룹 — 7개 후보

| 후보 | 시장 규모 (URL) | 경쟁사 가격 핵심 | 최대 반증 신호 | 1인 빌더 판단 |
|---|---|---|---|---|
| **Hosthub** (+8800%, STR 채널매니저) | STR 관리 SW ~$2B(2025), CAGR 15-20% ([datainsightsmarket.com, 2026-06](https://www.datainsightsmarket.com/reports/short-term-rental-management-software-524103)) | Hostaway $20~40/listing/월 ([Staystra, 2026](https://staystra.com/best-str-channel-manager-2026-hostaway-guesty-lodgify-ownerrez-beds24/)), Guesty 커스텀, Lodgify $16~59/listing/월 ([Staystra, 2026](https://staystra.com/best-str-channel-manager-2026-hostaway-guesty-lodgify-ownerrez-beds24/)), Beds24 €9.90+ ([Beds24 공식](https://www.beds24.com/pricing.html)) | 10개+ 채널매니저 포화, 55% STR 운영자가 경쟁 심화 우려, OTA API 연동 기술 장벽 (신용 카드 등록·검증 포함) | ❌ 비추천 |
| **Tiphaus** ($4.7M Venture, 1-10명, 팁 자동화) | 팁 관리 SW $3.2B(2025)→$8.7B(2034), CAGR 11.7% ([dataintelo.com](https://dataintelo.com/report/tip-management-software-market)) | Kickfin (구독+거래당 1~2%, [kickfin.com/blog 비교](https://kickfin.com/blog/kickfin-vs-tiphaus/)), Toast Tips Manager 무료 ([Toast POS 공식](https://pos.toasttab.com/products/toast-tips-manager), Toast POS 고객 대상) | Toast POS가 팁 매니저를 무료로 번들 제공 — 직접 대체. POS 연동 복잡도로 B2B 영업 사이클 길다 | ❌ 비추천 |
| **Topmate** (Very High, 크리에이터 storefront) | 크리에이터 이코노미 $252.3B(2025)→$1,345.5B(2033), CAGR 23.3% ([researchnester.com](https://www.researchnester.com/reports/creator-economy-market/5691)) | Linktree (무료~$24/월, [Influencers.club, 2025](https://influencers.club/blog/state-of-the-link-in-bio-market/)), Stan Store ($35M ARR, [Sacra, 2025](https://sacra.com/c/stan/)), Kajabi $55~$319/월 ([Kajabi 공식](https://www.kajabi.com/blog/kajabi-vs-stan-store)) | Linktree 전체 시장 80% 독점, Stan Store이 link-in-bio + store 통합, Meta가 인스타그램 내 수익화 기능 확장 중 | ❌ 비추천 |
| **Kea AI** (Bootstrapped, 11-50명, 레스토랑 Voice AI) | QSR AI Market $915.3M(2024)→$12.0B(2034), CAGR 29.4% ([Market.us, 2025](https://market.us/report/ai-in-quick-service-restaurants-market/)); AI Voice Agent 전체 $2.54B(2025)→$35.24B(2033), CAGR 39% ([Grand View Research](https://www.grandviewresearch.com/industry-analysis/ai-voice-agents-market)) ※자사 블로그 "$10B→$49B" 삭제·교체 | Presto Automation (기업 맞춤 견적), SoundHound (커스텀), Kea AI $450/월 | McDonald's·IBM $300M투자 Voice AI 전국 철수(2024) — 오류·신뢰 문제. Presto 70%+ 거래에 인간 개입 필요. 소형 독립 레스토랑 특화 버티컬은 가능성 있음 | ⚠️ 소형 레스토랑 특화만 (B9 출처로 통일) |
| **Spellbook AI** ($120.9M Debt, 101-250명, 법률 Word 어드인) | 법률 AI SW $3.11B(2025)→$10.82B(2030), CAGR 28.3% ([MarketsandMarkets, 2025](https://www.marketsandmarkets.com/Market-Reports/legal-ai-software-market-88725278.html)) | Harvey AI (기업 계약), Clio $129+/월, Spellbook 자체 $69+/월 | **Microsoft Word Legal Agent 2026.04 내장**(M365 번들, $30/월) ([legaltechnology.com, 2026-04-30](https://legaltechnology.com/2026/04/30/microsoft-releases-new-legal-agent-for-word/); [complexdiscovery.com](https://complexdiscovery.com/microsoft-puts-legal-agent-inside-word-sharpening-contract-review-competition/)). Harvey AI $8B 자금력. 법률 규제(PII·특권) 장벽이 1인 빌더에게 치명적 | ❌ 비추천 |
| **AI customer service** (+99X+, 챗봇·가상 어시스턴트) | 챗봇 시장 $9.6B(2025)→$41.2B(2033), CAGR 19.6% ([Grand View Research](https://www.grandviewresearch.com/industry-analysis/chatbot-market)) | Intercom Fin $39~139/월+$0.99/resolution ([fin.ai, 2026](https://fin.ai/learn/ai-customer-service-agent-pricing-comparison)), Tidio $29~79/월 | 수평 범용 챗봇 ❌ 포화. 단 수직 SMB(치과·부동산·배관·HVAC) 예약+FAQ+팔로업 에이전트 ⚠️ 가능. 도메인 인맥 보유 시만 빠른 첫 매출 가능 | ⚠️ 수직 특화만 |
| **Briefly AI** (+1600%, 미팅 트랜스크립션·요약) | AI 미팅 어시스턴트 $3.5B(2025)→$34.28B(2035), CAGR 25.62% ([Market Research Future](https://www.marketresearchfuture.com/reports/ai-meeting-assistants-market-12218)) | Fathom 무료 무제한, Otter $8.33/월 ([Otter.ai 공식](https://otter.ai/pricing)), Fireflies $10/월 ([Fireflies 공식](https://fireflies.ai/pricing)) | **Zoom AI Companion + Teams Copilot 무료 내장**. Fathom 개인 무제한 무료. 테마 L(Meeting AI)의 동일 반증 신호 적용 | ❌ 비추천 |

### B6 그룹 — 6개 후보

| 후보 | 시장 규모 (URL) | 경쟁사 가격 핵심 | 최대 반증 신호 | 1인 빌더 판단 |
|---|---|---|---|---|
| **appwrite** (+1400%, OSS BaaS) | BaaS $31.4B(2025)→$114B(2035), CAGR 13.78% ([Market Research Future](https://www.marketresearchfuture.com/reports/backend-as-a-service-market-24725)) | Supabase Pro $25/월, PocketBase OSS 완전 무료, Firebase 사용량 기반 | Supabase SQL+pgvector 기술 우위, PocketBase OSS 자가 호스팅 무료, appwrite 자체도 OSS(무료). Managed BaaS 각도는 이미 선점됨 | ⚠️ 수직 특화만 |
| **OpenReplay** (+3100%, OSS 세션 리플레이) | 세션 리플레이 $1.2B(2024)→$3.5B(2033), CAGR 12.5% ([Cognitive Market Research, 날짜 미상](https://www.cognitivemarketresearch.com/session-replay-software-market-report)) | PostHog 무료(5K sessions/월), Hotjar $39+/월, OpenReplay Dedicated $199/월 | PostHog가 세션 리플레이+분석+피처 플래그를 무료 통합. OpenReplay 자체 Docker 자가 호스팅 무료. GDPR/HIPAA 특화 없으면 WTP 확보 어렵다 | ⚠️ 규제 특화만 |
| **Relevance AI** (+8600%, $37M Series B, No-code 에이전트) | AI 에이전트 시장 $7.63B(2025) ([Grand View Research](https://www.grandviewresearch.com/industry-analysis/ai-agents-market)) / $7.84B(2025) ([MarketsandMarkets](https://www.marketsandmarkets.com/Market-Reports/ai-agents-market-356042053.html)), CAGR 46.3~49.6% | Pro $19/월, Team $234/월; n8n OSS 무료, Make $9/월, Zapier $20+/월 | Relevance AI 자체가 $37M + 51-100명으로 이미 선점. n8n·Make·Zapier 성숙 에코시스템. 범용 에이전트 빌더 ❌. 수직 완성 에이전트 판매 형태만 ⚠️ | ⚠️ 수직 에이전트만 |
| **LoRA tooling** (+99X+, LLM 파인튜닝) | LLM 파인튜닝 서비스 $2.8B(2025)→$18.6B(2034), CAGR 23.4% ([DataIntelo](https://dataintelo.com/report/llm-fine-tuning-services-market)) | Together AI $0.48/1M 토큰, Fireworks AI $0.50/1M, OpenAI 파인튜닝 비싸고 가중치 미반환 | Unsloth·Axolotl·PEFT 완전 무료 OSS로 개인도 LoRA 파인튜닝 가능. Together AI·Fireworks 이미 저가 managed API. RAG가 파인튜닝 대안으로 먼저 권장됨 | ⚠️ 도메인 특화 파인튜닝 서비스만 |
| **Deepfake detection API** (+5200%, 탐지 API) | 딥페이크 탐지 $635.7M(2025)→$1.84B(2034), CAGR 14.2% ([Intel Market Research, 날짜 미상](https://www.intelmarketresearch.com/ai-deepfake-detection-market-47139)) | Sightengine $29+/월, Reality Defender 무료 tier(91% 정확도), Hive $0.025/영상 | Cross-domain 일반화 실패 위험(생성 기술 발전 추적 비용). AWS Rekognition 내장 가속. 그러나 KYC·미디어·금융 B2B WTP 명확, 상업 98% vs OSS 84.7% 정확도 격차 | ✅ KYC/미디어 B2B 추천 |
| **Crisp.chat** (+1500%, 멀티채널 챗봇) | 라이브 챗 SW $1.21B(2025, 협의) ([Mordor Intelligence](https://www.mordorintelligence.com/industry-reports/live-chat-software-market)) / $6.96B(2025, 광의) ([Fortune Business Insights](https://www.fortunebusinessinsights.com/live-chat-software-market-111374)) | Tawk.to 완전 무료, Tidio $29~79/월, Crisp €45/월, Intercom $29+/석 | **Tawk.to 완전 무료+에이전트 무제한**, Tidio Shopify·WordPress 틈새 선점, 22개+ Crisp 대안 목록 존재. 카테고리 성장이지 신규 진입 기회가 아님 | ❌ 비추천 |

### B7 그룹 — 6개 후보

| 후보 | 시장 규모 (URL) | 경쟁사 가격 핵심 | 최대 반증 신호 | 1인 빌더 판단 |
|---|---|---|---|---|
| **AI calendar** (+2400%, 2.4K volume) | AI 일정예약 SW $546.1M(2025)→$1,905.9M(2034), CAGR 14.7% ([Fortune Business Insights](https://www.fortunebusinessinsights.com/appointment-scheduling-software-market-108614)) | Reclaim AI $8~21/월, Motion $19~34/월, Google Calendar AI 무료(Workspace) | 검색량 2.4K 소규모. Google·Microsoft가 Calendar+AI를 무료 Workspace 번들로 내장. Reclaim·Motion이 이미 시장 점령 | ❌ 비추천 |
| **AI note taking** (+6100%, 49.5K volume) | AI 노트테이킹 $623.5M(2025)→$3.48B(2035), CAGR 18.75% ([Precedence Research](https://www.precedenceresearch.com/ai-note-taking-market)) | Fathom 무료 ([Fathom 공식](https://fathom.ai/pricing)), Otter $8.33/월 ([Otter.ai 공식](https://otter.ai/pricing)), Fireflies $10/월 ([Fireflies 공식](https://fireflies.ai/pricing)), Notion AI Business $20/user/월 ([eesel.ai, 2025](https://www.eesel.ai/blog/notion-pricing)) ※$10 구 add-on은 2025-05 이후 폐지됨 | 테마 L(Meeting AI)와 동일 반증. Fathom·Zoom/Teams 무료 내장. 범용 공간 포화. 수직 틈새만 ⚠️ | ⚠️ 수직 틈새만 |
| **VanceAI** (Bootstrapped 101-250명, AI 사진 도구) | AI 이미지 업스케일 $1.5B(2025), CAGR 25% ([Data Insights Market](https://www.datainsightsmarket.com/reports/ai-image-upscaler-1386774)) | Luminar AI $99/년, Topaz Photo AI $199 일시불, Adobe Photoshop AI 무료(포함) | VanceAI 자체가 Bootstrapped 101-250명 회사 — 직접 경쟁 대상이 이미 규모. Adobe·Canva가 AI 이미지 개선을 무료 번들로 제공, WTP 잠식 | ❌ 비추천 |
| **AIApply** (+99X+, 74K, AI 자동 지원서) | AI 채용 지원 $704.54M(2025)→$1,119.79M(2032), CAGR 6.8% ([Maximize Market Research](https://www.maximizemarketresearch.com/market-report/global-ai-recruitment-market/63261/)) | Rezi $29/월 ([Rezi 공식](https://rezi.ai/pricing)), Kickresume $10/월(연간) ([Kickresume 공식](https://www.kickresume.com/en/pricing/)), Teal 무료 | AI 스팸 지원서로 고용주 필터 강화, 고용주 38% AI 지원서 감지 즉시 거부(Resume AI 반증과 동일), $180/월 실질 비용으로 LTV 낮다 | ⚠️ 특정 언어·직종 틈새만 |
| **Tripo AI** (+8500%, 165K, Bootstrapped 11-50명, 3D 생성) | 3D 생성 API $2.47B(2025)→$7.21B(2029) ([3D AI Studio, 2025](https://www.3daistudio.com/blog/best-3d-model-generation-apis-2026)) | Tripo AI 자체 무료/Pro $19.90/월 ([Sloyd, 2026](https://www.sloyd.ai/blog/3d-ai-price-comparison)), Meshy $20+/월 ([Meshy 공식](https://www.meshy.ai/pricing)) | **트렌드 주체가 Tripo AI 자체(6.5M 사용자, $50M Series A 2026.03, $200M Series A+ 2026.06)** ([New Market Pitch, 2026](https://newmarketpitch.com/blogs/news/tripo-ai-series-a-analysis)). ET 성장률이 해당 회사의 성장 — 카테고리 공백이 아님 | ❌ 비추천 |
| **Gretel AI / Synthetic Data** (+8800%, $67.6M Series B) | 합성 데이터 $2.1-3.1B(2025)→$10B(2033), CAGR 25-34% ([Grand View](https://www.grandviewresearch.com/industry-analysis/synthetic-data-generation-market), [MarketsandMarkets](https://www.marketsandmarkets.com/Market-Reports/synthetic-data-market-124955828.html)) | Gretel AI (기업 계약), Syntho (커스텀), mostly 엔터프라이즈 | **Gretel AI가 NVIDIA에 $320M 인수 완료(2025-03)** ([TechCrunch, 2025-03-19](https://techcrunch.com/2025/03/19/nvidia-reportedly-acquires-synthetic-data-startup-gretel/); [SiliconANGLE, 2025-03-19](https://siliconangle.com/2025/03/19/nvidia-reportedly-acquires-gretel-320m-strengthen-ai-training-tools/)). 엔터프라이즈 전용 시장, 1인 빌더 영업·인증 장벽 | ❌ 비추천 |

---

## Round 5 결함 해소 보강 (B8·B9 — R5-1~R5-9)

> 백업: `market-research/b8-r5-critical.md`, `market-research/b9-r5-minor.md`
> 조사일: 2026-06-30.

### B8 그룹 — 5개 후보 (R5-1~R5-5 Critical/Significant)

| 후보 | 시장 규모 (URL) | 경쟁사 가격 핵심 | 최대 반증 신호 | 1인 빌더 판단 |
|---|---|---|---|---|
| **AI Administrative Assistant** (Theme L, High) | AI 어시스턴트 시장 $3.35B(2025)→$21.11B(2030), CAGR 44.5% ([MarketsandMarkets](https://www.marketsandmarkets.com/PressReleases/ai-assistant.asp)) | MS Copilot $21/user/월 ([Microsoft 공식](https://www.microsoft.com/en-us/microsoft-365-copilot/pricing-new)), Motion Pro $19/월 ([get-alfred.ai, 2025](https://get-alfred.ai/blog/motion-pricing)), Notion AI Business $20/user/월 ([eesel.ai, 2025](https://www.eesel.ai/blog/notion-pricing)), Google Gemini for Workspace $14/user/월 번들 ([eesel.ai, 2025](https://www.eesel.ai/blog/gemini-workspace-pricing)) | Microsoft·Google이 AI 어시스턴트를 기존 구독에 통합 — standalone 범용 제품 공간 극히 좁음. 크로스앱(이메일+캘린더+문서 단일 플로우) 수직 특화만 ⚠️ | ⚠️ 수직 특화만 |
| **Browserbase** (Theme A, High — Headless Browser API) | SW 개발 도구 시장 테마 A 레벨 수치 기존 존재. Browserbase 자체 $67.5M 총 조달($40M Series B, Jun 2025), 기업가치 $300M, 1,000+ 기업 고객 ([SiliconAngle, 2025-06](https://siliconangle.com/2025/06/17/browserbase-reels-40m-browser-automation-tools/)) | Browserless Starter $50/월 ([Browserless](https://www.browserless.io/pricing)), Apify Starter $29/월 ([Apify](https://apify.com/pricing)), Steel $29/월 ([Steel](https://steel.dev/), OSS 자가 호스팅 무료), Cloudflare $0.09/hr (2025-08 과금 시작, [Cloudflare 공식](https://developers.cloudflare.com/browser-rendering/platform/pricing/)) | Playwright MCP OSS 무료 공개로 하단 commoditized. Cloudflare 초저가로 인프라 경쟁 심화. 자본 전쟁 — 1인 빌더 진입 불가 | ❌ 비추천 |
| **FastGPT** (Theme A, High — OSS RAG 챗봇 빌더) | 테마 A 레벨 시장 규모 기존 존재. Flowise 43K GitHub stars, Langflow 123K GitHub stars ([Top 10 RAG Frameworks 2026](https://florinelchis.medium.com/top-10-rag-frameworks-on-github-by-stars-january-2026-e6edff1e0d91)) | Dify Pro $59/월 ([Dify Pricing](https://dify.ai/pricing)), Flowise OSS 무료, Langflow OSS 무료, RAGFlow OSS 무료 | **OpenAI Assistants API File Search — 네이티브 RAG 내장**([$0.10/GB/day](https://developers.openai.com/api/docs/assistants/tools/file-search)). OSS 공간 Langflow 123K·Flowise 43K stars — 신규 진입 공간 없음 | ❌ 비추천 |
| **Composio** (Theme A, High — AI 에이전트 통합 허브) | 테마 A 레벨 시장 규모 기존 존재. Composio $29M Series A (Lightspeed, Jul 2025), 100K+ 개발자, 25K+ GitHub stars, 7-figure ARR ([PR Newswire, 2025-07](https://www.prnewswire.com/news-releases/composio-raises-29m-to-solve-ais-learning-problem-building-skills-that-actually-improve-over-time-302510684.html)) | Nango Starter $50/월 ([Nango](https://nango.dev/pricing/)), Zapier Pro $29.99/월 ([Zapier](https://zapier.com/pricing)), Activepieces OSS 무료, Composio 자체 $29/월 ([CheckThat.ai, 2025](https://checkthat.ai/brands/composio)) | Composio 자체가 카테고리 리더이자 조사 대상 — ET 성장률이 해당 회사의 성장. Anthropic MCP 공식 서버 OSS 무료로 유료 통합 허브 WTP 잠식 | ❌ 비추천 |
| **Programmatic SEO tools** (Theme J, High — GEO와 별개) | SEO 소프트웨어 전체 $84.94B(2025) ([Precedence Research](https://www.precedenceresearch.com/seo-software-market)). pSEO 단독 독립 수치 공개 보고서 없음 | SEOmatic $149~$899/월 ([SEOmatic](https://seomatic.ai/pricing)), Letterdrop ~$199/월, WordLift $59/월 ([WordLift](https://wordlift.io/pricing/)) | **Google May 2026 Core Update — 템플릿 채우기 pSEO 페이지 72시간 내 deindex, -40%~-90% 트래픽 손실** ([1clickreport.com](https://www.1clickreport.com/blog/google-may-2026-core-update-programmatic-seo-dead)). 단, **고유 데이터(재고·위치·스펙) 기반 pSEO는 여전히 유효** — 이 수직 특화 도구 WTP 존재 | ⚠️ 고유 데이터 pSEO 특화만 |

### B9 그룹 — 4개 후보 (R5-6~R5-9 Minor)

| 후보 | 시장 규모 (URL) | 경쟁사 가격 핵심 | 최대 반증 신호 | 1인 빌더 판단 |
|---|---|---|---|---|
| **Zeffy** (Theme O, High niche — 비영리 결제) | 비영리 SW 시장 $4.59B(2025) ([Mordor Intelligence](https://www.mordorintelligence.com/industry-reports/non-profit-software-market), [Research and Markets](https://www.researchandmarkets.com/reports/5764176/non-profit-software-market-share-analysis)); Global Growth Insights $4.74B(2025) ([날짜 미상, 최신 추정](https://www.globalgrowthinsights.com/market-reports/nonprofit-software-market-101429)) | Givebutter 플랫폼 수수료 0% (팁 활성화 시 완전 무료, [Givebutter 공식](https://givebutter.com/pricing)), Aplos $79~$229/월 ([Aplos 공식](https://www.aplos.com/pricing)) | Givebutter가 무료 모델로 시장 선점. Aplos는 비영리 회계 수직 점령. 신규 진입 공간 없음 | ❌ 비추천 |
| **Relevance AI** (Theme F, High — No-code 에이전트 플랫폼) | AI 에이전트 시장 $7.63B(2025) ([Grand View Research](https://www.grandviewresearch.com/industry-analysis/ai-agents-market)) / $7.84B(2025) ([MarketsandMarkets](https://www.marketsandmarkets.com/Market-Reports/ai-agents-market-356042053.html)), CAGR 46.3~49.6% | Relevance AI Pro $19/월, Team $234/월; n8n OSS 무료, Make $9/월 | Relevance AI 자체 $37M + 51-100명으로 선점. 수평 플랫폼 포화. **수직 완성 에이전트 판매** 형태만 ⚠️ | ⚠️ 수직 에이전트만 (기존 판단 유지 + 시장 규모 확인됨) |
| **Kea AI** (Voice AI 레스토랑 — 독립 출처 교체) | ~~Kea AI 자체 블로그 "$10B→$49B" 삭제~~ → 독립 출처 교체: QSR AI Market $915.3M(2024)→$12.0B(2034), CAGR 29.4% ([Market.us, 2025](https://market.us/report/ai-in-quick-service-restaurants-market/)); AI Voice Agent 전체 $2.54B(2025)→$35.24B(2033), CAGR 39% ([Grand View Research](https://www.grandviewresearch.com/industry-analysis/ai-voice-agents-market)) | Presto Automation (기업 맞춤 견적), SoundHound 커스텀, Kea AI $450/월 | McDonald's·IBM $300M투자 Voice AI 전국 철수(2024). Presto 70%+ 거래에 인간 개입 필요. 독립 레스토랑 특화 소형 버티컬 ⚠️ 가능 | ⚠️ 소형 레스토랑 특화만 (시장 규모 독립 출처 교체됨) |
| **Tonic AI** (Theme R, High — 합성 데이터·데이터 마스킹) | 합성 데이터 $447M~$765M(2025) ([Fortune BI](https://www.fortunebusinessinsights.com/synthetic-data-generation-market-108433); [Precedence Research](https://www.precedenceresearch.com/synthetic-data-generation-market), 현 규모 작음) | MOSTLY AI: Free→Team $1,860+/월→Enterprise $3,100+/월 ([TrustRadius, 2025](https://www.trustradius.com/products/mostly-ai/pricing)); Syntho·Hazy·Tonic AI 모두 비공개 가격+영업팀 문의 엔터프라이즈 전용 | **NVIDIA가 Gretel AI $320M 인수(2025-03)** ([TechCrunch](https://techcrunch.com/2025/03/19/nvidia-reportedly-acquires-synthetic-data-startup-gretel/)) — 빅테크 직접 진입. 전 경쟁사 엔터프라이즈 전용 영업 구조 — SMB 진입 경로 없음 | ❌ 비추천 |

---

## Round 7 결함 해소 (R7-1 — AEO)

> 조사일: 2026-06-30. WebSearch 직접 수행.

### AEO (Answer Engine Optimization, Theme J, High — schema generator/checker)

**시장 규모**: AEO 도구 전용 독립 시장 규모 보고서 없음 (신흥 카테고리). 상위 시장: SEO 소프트웨어 $84.94B(2025) ([Precedence Research](https://www.precedenceresearch.com/seo-software-market)). AEO/구조화 데이터는 SEO SW의 급성장 하위 세그먼트 — 별도 $규모 수치 데스크 리서치로 확인 불가. 2025년 기준 Google 제로클릭 검색 비율 69%(2024: 56%)로 AEO 수요 증가 추세 ([Search Engine Land, 2026](https://searchengineland.com/google-zero-click-searches-2026-study-479717)).

**경쟁사 가격**:
- **RankMath Pro**: $59/년 (개인·무제한 사이트) → Business $24.99/월 → Agency $54.99/월 ([rankmath.com/pricing](https://rankmath.com/pricing/))
- **Yoast Premium**: €118.80/년(~$128 USD) — AI 글쓰기·Schema·Local·News·Video SEO 포함 ([Yoast 2025](https://www.bigcloudy.com/blog/rank-math-vs-yoast-seo/))
- **Schema App**: 비공개 엔터프라이즈 커스텀 견적 (영업팀 문의 필요, [schemaapp.com/pricing](https://www.schemaapp.com/pricing/))
- **AEO Engine**: 무료 도구 세트 (FAQ·HowTo·Organization·Product JSON-LD 생성, [aeoengine.ai](https://aeoengine.ai/aeo-tools))
- **JSON-LD 생성기 다수**: 무료 공개 도구 다수 존재

**반증 신호**:
- **Google Rich Results Test·Schema Markup Generator**: 완전 무료 — 핵심 기능(schema 검증·생성) 대체
- **HubSpot 내장 schema 모듈**: 코드 없이 form 필드로 구조화 데이터 추가, 무료
- **Yoast·RankMath 무료 플러그인**: WordPress 사이트 대부분의 schema markup을 무료 처리 — WordPress 시장 WTP 하향 압력
- **AEO Engine 무료**: JSON-LD 자동 생성 기능을 무료 SaaS로 제공 — 기본 AEO 도구 commoditized

**1인 빌더 판단**: ⚠️ 조건부 — 기본 JSON-LD 생성·검증은 무료 도구로 충분히 커버됨. 단, 대규모 사이트 automated schema management(엔터프라이즈), AI 검색 인용 추적 통합(GEO+AEO 결합), 수직 특화(e-commerce·Local business 자동화) 에는 WTP 존재. Schema App의 비공개 가격 = 엔터프라이즈 전용 → SMB 공간 비어 있음. GEO 도구와 결합한 수직 특화 AEO SaaS는 검토 가치 있음.
