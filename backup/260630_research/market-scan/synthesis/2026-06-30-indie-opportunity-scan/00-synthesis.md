# Indie Hacker Opportunity Scan — Exploding Topics Pro

- **세션 시작**: 2026-06-30
- **도구**: Exploding Topics Pro (Semrush App Center), Playwright MCP only, URL 경계 `https://ko.semrush.com/app/exploding-topics/`
- **오늘 날짜**: 2026-06-30 (`date +%F` 확인). 데이터 최신성 기준선.

## 의뢰자(ICP — 이번 리서치에서는 '빌더')

- 1인 인디 해커. 역량: 풀스택 웹 / 안드로이드 / LLM 에이전트 / LLM 파인튜닝·양자화.
- 제품 아이디어 없음. ET를 이용해 "뭘 만들지"를 데이터로 고르는 것이 목적.
- **스코핑(사용자 확인)**: ① 만들 분야 = **가리지 않음, 기회의 질 우선**(형태 무제약) ② 1순위 목표 = **빠른 첫 매출**(작은 시장이라도 경쟁이 얕고 결제 의향 분명한 micro-SaaS 틈새 우선)

## 리서치 전략 (이 ICP/목표에서 ET를 쓰는 법)

황금 교집합 = **(A) ET가 보여주는 "빠르게 오르는 수요" ∩ (B) 1인 빌더가 실제로 만들 수 있는 범위 ∩ (C) 결제 의향이 분명(B2B/도구/구독)**.

따라서 ET 섹션 우선순위:
1. **Trending Startups** — AI/software, 소규모 팀(1–50), 최근 라운드, Growth 정렬 → "자본이 검증한 문제" + "소규모 팀이 만들 수 있는 범위" 신호.
2. **Trends Database** — Technology / Productivity / Marketing / B2B(HR·Cybersecurity) 카테고리, Growth 정렬, non-brands → "지배 브랜드 없는 떠오르는 일반 검색어" = 공백.
3. **Reports Library** — 최신 리포트의 "Tomorrow's Products" + "Early Bird Companies" (분석 포함, 신호/클릭 효율 최고).
4. **Meta Trends** — AI/Technology 내러티브로 "왜 오르는가" 맥락 + 하위 트렌드.

> 의도적으로 **깊게 안 파는 영역**: 화장품/식품 DTC, 물리적 소비재(에어프라이어·후디 등) — 1인 SW 빌더의 실현 범위 밖. (단 SW로 보조 가능한 부분이 보이면 메모.)

## 페이즈 게이트 (CLAUDE.md 규칙 4)

- 각 페이즈 종료 시 **새 general-purpose 적대적 검증 에이전트**(fork 금지) 실행 → 꼬리표 0개 PASS 전까지 다음 페이즈 금지.
- Phase 1: 기회 long-list 수집 (이 파일 + scrapes/)
- Phase 2: 상위 후보 deep-dive + 경쟁/시장규모 + short-list
- Phase 3: 최종 산출물(ET 사용 가이드 + 랭킹된 기회 + 검증 플랜)

---

## 규칙 1 — 미열람/접근실패 체크리스트 (조사 중 즉시 기록)

- (없음 — 채워질 예정)

---

## 규칙 3 — 최신성 메모

- ET 데이터는 라이브. 리포트 최신 = 23 Jun 2026(7일 전). Growth/Volume은 ET 산출값(시점=조회일 2026-06-30).
- 외부 교차검증(경쟁사·시장규모)은 별도 출처 날짜를 함께 표기.

---

## Phase 1 — 기회 Long-list (수집)

> 수집 에이전트가 채움. 각 항목: 이름 · ET URL · Volume · Growth% · (스타트업이면 Funding/Round/Headcount) · 실제로 읽은 설명 요지 · 1인 빌더 적합성 메모.

(수집 진행 중)

---

## Phase 1 — 적대적 검증 라운드 로그

### 라운드 1 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님). 산출물: `10-phase1-longlist.md`.

**결함 5개 (모두 데스크 리서치로 해결 가능):**

| 결함 | §4-2 항목 | 내용 요약 |
|---|---|---|
| 결함 1 | 항목 6 (시장 규모) | Themes A-H, J-N 전체 시장 규모·잠재 고객 수 추정 전무 |
| 결함 2 | 항목 7 (경쟁사 깊이) | 핵심 기회별 경쟁사 가격·트랙션 미확인 |
| 결함 3 | 항목 8 (반증 신호) | 80개+ 항목 대부분 반증 탐색 없이 "Solo-builder fit: High" 부여 |
| 결함 4 | 항목 1 부분 (목적 달성도) | HR·Cybersecurity Trends DB 카테고리 미수집 |
| 결함 5 | 항목 9 부분 (출처 추적성) | `Y` 표기가 `topic detail 열람`·`category table`·`detail 404`를 구분하지 않음 |

**보강 조치 (2026-06-30 진행 중):**
- 결함 4: Sub-agent A (Playwright) → HR + Cybersecurity ET 스크래핑 (`scrapes/51·52-db-*.md`)
- 결함 1·2·3: Sub-agents B1·B2·B3 (WebSearch) → 6개 핵심 테마 시장 규모·경쟁사 가격·반증 조사 (`market-research/b1·b2·b3-*.md`)
- 결함 5: `10-phase1-longlist.md` 직접 편집 — 범례 추가, Y 표기 세분화, Composio 수정, 중복 행 제거

**보강 완료 기록:**
- Sub-agent A (Playwright): HR+Cybersecurity ET 스크랩 완료 (scrapes/51-52-*.md) ✅
- Sub-agents B1·B2·B3 (WebSearch): 6개 핵심 테마 조사 완료 (market-research/b1·b2·b3-*.md) ✅
- 결함 5 편집: 10-phase1-longlist.md Y 표기 세분화·범례 추가 완료 ✅
- 11-phase1-market-research.md 생성: 시장 규모·경쟁사·반증 섹션 추가 완료 ✅

---

### 라운드 2 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a88f2f9ad6ee4100d). 산출물: `10-phase1-longlist.md` + `11-phase1-market-research.md`.

**결함 3개 (데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| R1 | 항목 9 (출처 추적성) | 11-phase1-market-research.md '미커버 High-fit 테마 시장 규모' 수치에 원출처 URL 전무 |
| R2 | 항목 7 (경쟁사 깊이) | Tavily·GrowthBook·Infisical·Projectdiscovery·AI career coach·AI interview practice 경쟁사 가격·트랙션 미확인 |
| R3 | 항목 8 (반증 신호) | R2 대상 후보들 포화도·폐업 사례·플랫폼 내장 위험 조사 없음 |

**보강 조치 (2026-06-30 완료):**
- R1: WebSearch 4회 → Mordor Intelligence / Grand View / Fortune BI URL 추가, 11-phase1-market-research.md 시장 규모 테이블 업데이트 ✅
- R2+R3: Sub-agent B4 (WebSearch) → 6개 후보 전체 경쟁사 가격·트랙션·반증 조사 완료 (`market-research/b4-high-fit-candidates.md`) ✅
- 11-phase1-market-research.md 섹션 2 업데이트: 6개 후보 경쟁사 가격 + 반증 + 1인 빌더 판단 표 추가 ✅
- 갭 명시 섹션 확장: Phase 2 우선 후보 명시, 비가역 갭 문서화, HR/Cyber 필터 갭 명시 ✅

---

### 라운드 3 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, afae39e5aa92729bc). 산출물: `10-phase1-longlist.md` + `11-phase1-market-research.md` + `b4-high-fit-candidates.md`.

**결함 4개 (데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| F-2a | 근거 최신성 (#2) | 테마 R 사이버보안 출처 GlobeNewswire 2023-04-19 — 3년 초과 오래됨, "오래됨" 표시 없이 사용됨 |
| F-2b | 근거 최신성 (#2) | 테마 A/F/Q Mordor·Grand View 보고서 발행 연월 미명시 — 규칙 3 "(출처, YYYY-MM, 최신/오래됨/날짜 미상)" 미충족 |
| F-9a | 출처 추적성 (#9) | 테마 J·G·C·K·I-K·L 시장 규모 수치 — synthesis 파일에 1차 URL 없이 "b1~b3 참조"만 표기 |
| F-9b | 출처 추적성 (#9) | b4 반증 수치 2개 URL 없음: (a) "월 15개 신규 플랫폼 출시", (b) "대면 면접 24%→38%" |

**보강 조치 (2026-06-30 완료):**
- F-2a: MarketsandMarkets 2025 ($227.59B→$351.92B, CAGR 9.1%) + Grand View + Fortune BI 추가. 구 2023 수치 교체 ✅
- F-2b: A/F/Q에 "(날짜 미상, 최신 추정)" 태그 추가, R에 최신 수치 교체 ✅
- F-9a: 테마 J·G·C·K·I-K·L 시장 규모 수치에 1차 URL 인라인 추가 (synthesis 파일 직접) ✅
- F-9b-1: "월 15개 신규 출시" WebSearch 2회 시도 — 원출처 확인 불가. "⚠️ 출처 미확인" 표시 추가, 구체적 경쟁사 목록으로 대체 ✅
- F-9b-2: InterviewQuery 2025 URL 확인 (https://www.interviewquery.com/p/ai-interview-trends-tech-hiring-2025) → b4에 URL 추가 ✅

**라운드 4 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 4 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님). 산출물: `10-phase1-longlist.md` + `11-phase1-market-research.md` + `b4-high-fit-candidates.md`.

**결함 5개 (데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| F-8a | 항목 7·8 (경쟁사 깊이·반증) | long-list의 High/Very High Solo-fit 후보 15개 이상 (Hosthub, Tiphaus, Topmate, AI customer service, LoRA tooling, Deepfake detection, AI calendar, AI note taking, VanceAI, AIApply, Kea AI, Tripo AI, Relevance AI, Spellbook AI, Briefly AI, appwrite, OpenReplay, Crisp.chat 등) 시장 규모·경쟁사 가격·반증 전무 |
| F-7a | 항목 7 (경쟁사 깊이) | GEO 섹션 Otterly.ai + Profound 실제 트랙션(ARR·사용자 수·투자) 미확인 |
| F-7b | 항목 7 (경쟁사 깊이) | TikTok Commerce 섹션 Fastmoss + Shoplus 트랙션 데이터 미확인 |
| F-6a | 항목 6 (시장 규모) | appwrite·OpenReplay·Briefly AI·Crisp.chat 시장 규모 수치 부재 |
| F-9a | 항목 9 (출처 추적성) | b4 AI coaching market 수치 "$5.48B(2024)→$14.82B(2031)" 출처 URL 없음 |

**보강 조치 (2026-06-30 완료):**
- F-8a: Sub-agents B5·B6·B7 (general-purpose) — 19개 후보 시장규모·경쟁사·반증 조사 → `market-research/b5-group1.md`, `b6-group2.md`, `b7-group3-plus-fixes.md` ✅
- F-7a: Otterly ARR ~$770K; Profound $6.8M ARR + 700+ enterprise + $35M Series B → 11-phase1-market-research.md GEO 섹션 인라인 추가 ✅
- F-7b: Fastmoss 3.8M users; Shoplus 800K users → 11-phase1-market-research.md TikTok 섹션 인라인 추가 ✅
- F-6a: B5(Briefly AI $3.5B→$34.28B)·B6(appwrite $31.4B→$114B, OpenReplay $1.2B→$3.5B, Crisp 포화 기재) 커버 ✅
- F-9a: GlobeNewswire 2026-04-27 URL → b4-high-fit-candidates.md AI coaching 시장 규모 항목 업데이트 ✅
- F-8a 통합: 11-phase1-market-research.md "나머지 High-fit 후보 조사 (B5·B6·B7)" 섹션 추가 (19개 후보 요약 표) ✅

**라운드 5 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 5 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, af4802149b2281cf0). 결과 파일: `verification/round5-result.md`.

**결함 9개 (모두 데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| R5-1 (Critical) | 항목 6·7·8 | AI administrative assistant (Theme L, High) — 시장 규모·경쟁사 가격·반증 신호 전부 미조사 |
| R5-2 (Significant) | 항목 7·8 | Browserbase (Theme A, High) — 경쟁사(Browserless.io/Apify/Steel Dev/Cloudflare) 가격·트랙션·반증 신호 전무 |
| R5-3 (Significant) | 항목 7·8 | FastGPT (Theme A, High) — 경쟁사(Dify.ai/Flowise/RAGFlow) 가격·트랙션·반증 신호 전무 |
| R5-4 (Significant) | 항목 7·8 | Composio (Theme A, High) — 경쟁사(Nango/LangChain/Zapier Actions for AI) 가격·트랙션 전무 (404는 면제 사유 불인정) |
| R5-5 (Significant) | 항목 6·7·8 | Programmatic SEO (Theme J, High) — GEO와 별개 카테고리. pSEO 전용 경쟁사(Permar/Letterdrop/SEOmatic) 가격·시장 규모·Google HCU 반증 전무 |
| R5-6 (Minor) | 항목 7 | Zeffy (Theme O, High niche) — 경쟁사(Givebutter/Aplos) 가격 미확인 |
| R5-7 (Minor) | 항목 6 | Relevance AI (Theme F, High) — 시장 규모 수치 확인 안됨 (B6에서 ⚠️ 플래그 후 미수정) |
| R5-8 (Minor) | 항목 9 | Kea AI 시장 규모 출처 독립성 불가 — "$10B→$49B" 출처가 Kea AI 자체 블로그, 독립 제3자 보고서 아님 |
| R5-9 (Minor) | 항목 7·8 | Tonic AI (Theme R, High) — 경쟁사(MOSTLY AI/Syntho/Hazy) 가격·반증 신호 없음 |

**보강 조치 (2026-06-30 진행 중):**
- R5-1·R5-2·R5-3·R5-4·R5-5: Sub-agent B8 (general-purpose) WebSearch 조사
- R5-6·R5-7·R5-8·R5-9: Sub-agent B9 (general-purpose) WebSearch 조사

**보강 조치 (2026-06-30 완료):**
- R5-1: AI Admin Assistant $3.35B→$21.11B (MarketsandMarkets), MS/Google 번들 반증 기록. ⚠️ 수직 특화만 ✅
- R5-2: Browserbase 경쟁사 가격 (Browserless $50, Apify $29, Steel $29, Cloudflare $0.09/hr), Browserbase $67.5M/300M valuation. ❌ ✅
- R5-3: FastGPT 경쟁사 (Dify $59, Flowise/Langflow/RAGFlow OSS 무료), OpenAI Assistants 내장 RAG 반증. ❌ ✅
- R5-4: Composio 자체 $29M Series A / 100K+ devs — 카테고리 리더 본인. ❌ ✅
- R5-5: pSEO 경쟁사 가격 (SEOmatic $149-899, WordLift $59), Google May 2026 Core Update 반증, 고유 데이터 pSEO 수직 ⚠️ ✅
- R5-6: Givebutter 완전 무료 / Aplos $79-189 가격 확인. ❌ ✅
- R5-7: AI 에이전트 시장 $7.63B (Grand View) / $7.84B (MarketsandMarkets) 독립 수치 확보. ⚠️ ✅
- R5-8: Kea AI 시장 규모 — 자사 블로그 교체 → Market.us QSR $915.3M→$12.0B CAGR 29.4% + Grand View Voice AI $2.54B→$35.24B ✅
- R5-9: Tonic AI 경쟁사 (MOSTLY AI $1.8K+/월, 전부 엔터프라이즈 전용), Gretel $320M NVIDIA 인수 반증. ❌ ✅
- 11-phase1-market-research.md "Round 5 결함 해소 보강 (B8·B9)" 섹션 추가 ✅

**라운드 6 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 6 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a3c83f1bb3398fb7b). 결과 파일: `verification/round6-result.md`. Solo-builder fit High/Very High 42개 후보 전수 점검.

**결함 3개 (모두 데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| R6-1 | 항목 6 (시장 규모) | Zeffy — "비영리 기술 시장 (독립 수치 미확인)" 기재됨. 비영리 소프트웨어 시장 $규모+URL 없음 |
| R6-2 | 항목 6·9 (시장 규모+출처 추적성) | Crisp.chat — "라이브 챗 시장 성숙·포화"만 기재, 수치·URL 전무. b6 원본 "$11B+" 출처 미상 |
| R6-3 | 항목 9 (출처 추적성·일관성) | Kea AI 데이터 불일치 — B5 테이블(자사 블로그 $10B→$49B, ❌)과 B9 섹션(Market.us $915M→$12B, ⚠️)이 동일 문서 내 상충 |

**보강 조치 (2026-06-30 완료):**
- R6-3: 11-phase1-market-research.md B5 Kea AI 행 — 자사 블로그 수치 제거, Market.us/GVR 독립 출처로 교체, 판정 ⚠️로 통일 ✅
- R6-1: WebSearch → 비영리 SW 시장 규모 수치+URL 확보, B9 Zeffy 항목 업데이트 ✅
- R6-2: WebSearch → 라이브 챗 SW 시장 규모 수치+URL 확보, B6 Crisp.chat 항목 업데이트 ✅

**라운드 7 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 7 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a87b182c25b5bdb21). Solo-builder fit High/Very High 42개 후보 전수 점검. 41/42 커버됨.

**결함 1개 (데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| R7-1 | 항목 6·7·8 | AEO (Answer Engine Optimization, Theme J, High) — GEO와 별개 후보인데 시장 규모·경쟁사 가격·반증 신호 전무 |

**보강 조치 (2026-06-30 완료):**
- R7-1: WebSearch 직접 수행 → AEO 도구 전용 시장 규모 보고서 없음(신흥 카테고리, SEO SW $84.94B 상위 시장으로 대체 문서화), RankMath Pro $59/년·Yoast €118/년·Schema App 비공개·AEO Engine 무료 가격 확인, Google 무료 도구·Yoast/RankMath 무료 플러그인 반증 기록
- 11-phase1-market-research.md "Round 7 결함 해소 (R7-1 AEO)" 섹션 추가 ✅

**라운드 8 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 8 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a8c742289b8312e59). Solo-builder fit High/Very High 후보 전수 재점검. 결함 3개, 모두 11-phase1-market-research.md 테마 J GEO 섹션에 집중.

**결함 3개 (데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| R8-1 | 항목 9 (출처 추적성) | "LLM Pulse, mid-five-figure MRR <1년" — 인디 성공 사례 핵심 근거인데 URL 없음 |
| R8-2 | 항목 9 (출처 추적성) | "GEO 스타트업 Lorelight 폐업" — 반증 신호 주장인데 확인 URL 없음 |
| R8-3 | 항목 9 (출처 추적성) | Semrush AI Visibility Toolkit "$99/월 add-on" 가격 — URL 없음 |

**보강 조치 (2026-06-30 완료):**
- R8-1: Indie Hackers 포스트 URL 확인 (`indiehackers.com/post/tech/growing-a-geo-tool-to-a-mid-five-figure...`) + 날짜(MVP May 2025) 추가 ✅
- R8-2: Search Engine Land 기사 URL 확인 (`searchengineland.com/geo-startup-lorelight-shuts-down-464208`, Nov 2025) + 창업자 포스트 URL 추가, 폐업 사유 상세 기재 ✅
- R8-3: Semrush 공식 가격 페이지 URL 확인 (`semrush.com/pricing/ai/`) + 번들 가격 $199~$399 업데이트 ✅

**라운드 9 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 9 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a7f8982b7d3e5c34d). R8 수정 3개 전부 확인 ✅. 신규 결함 2개.

**결함 2개 (데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| R9-1 | 항목 9 | Otterly.ai ARR ~$770K — "(GetLatka 2025)" 출처 표기됐으나 URL 없음 |
| R9-2 | 항목 9 | Profound "$6.8M ARR, 유니콘 달성" — GetLatka/TechCrunch 출처 표기됐으나 URL 없음. "$35M Series B로 유니콘 달성"은 수치 자체도 의심스러움 |

**보강 조치 (2026-06-30 완료):**
- R9-1: GetLatka Otterly.ai 페이지 URL 확인 → `getlatka.com/companies/otterly.ai` 추가 ✅
- R9-2: Profound Series B — Fortune 2025-08-12 URL + PR Newswire URL 추가. 실제 확인 데이터: $35M B (Sequoia 리드, 총 $58.5M), 500+ orgs, 2,000+ marketers. "$6.8M ARR" → "⚠️ 출처 미확인" 표시, "유니콘 달성" → "⚠️ 미확인" 표시 ✅

**라운드 10 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 10 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a71f37a82281ab14d). R9 수정 2개 전부 확인 ✅. 신규 결함 6개 — 모두 b2/b3 백업에 URL 이미 존재했으나 합성 파일로 미전파.

**결함 6개 (데스크 리서치로 해결 가능):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| D10-1 | 항목 9 | 테마 K AI Presentation "월 4,700만 건·기업 채택률 60%+" — URL 없음 |
| D10-2 | 항목 9 | 테마 K Gamma "$100M ARR·70M 유저·$2.1B 밸류" — URL 없음 |
| D10-3 | 항목 9 | 테마 C TTS PlayHT "2025년 12월 폐업" — URL 없음 |
| D10-4 | 항목 9 | 테마 C TTS Chatterbox "65% vs 25%" — URL 없음 |
| D10-5 | 항목 9 | 테마 I/K Resume "49% 고용주 거부·Fortune 500 50%+" — URL 없음 |
| D10-6 | 항목 9 | 테마 G TikTok Fastmoss 3.8M·Shoplus 800K — URL 없음 |

**보강 조치 (2026-06-30 완료):**
- D10-1: blockchain.news 2026 URL 추가 (`blockchain.news/news/ai-presentation-tools-2b-market-2026-rankings`) ✅
- D10-2: TechCrunch 2025-11 URL 추가 (`techcrunch.com/2025/11/10/...`) ✅
- D10-3: gaga.art URL 추가 (b2에서 전파) ✅
- D10-4: findskill.ai 2026 URL 추가 (b2에서 전파) ✅
- D10-5: nonairesumes.com + jobscan.co URL 추가 (b3에서 전파) ✅
- D10-6: fastmoss.com/pricing (공식) + shoplus.net/about-us (공식) URL 추가 ✅

**라운드 11 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 11 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a18869c9f4e0aa65c). D10 6개 전부 확인 ✅. 신규 결함 5개 — 모두 백업 파일(b2/b5/b7/b9)에 URL 존재했으나 합성 파일 미전파.

**결함 5개 (모두 URL 미전파):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| D11-1 | 항목 9 | 테마 C TTS ElevenLabs "$330M ARR, $3.3B 밸류" — URL 없음 (b2에 saastr.com 존재) |
| D11-2 | 항목 9 | B5 Spellbook AI "Microsoft Word Legal Agent 2026.04 내장" — URL 없음 (b5에 legaltechnology.com 존재) |
| D11-3 | 항목 9 | B7 Gretel AI + B9 Tonic AI "NVIDIA $320M 인수(2025)" — URL 없음 (b7/b9에 TechCrunch/SiliconANGLE 존재) |
| D11-4 | 항목 9 | B7 Tripo AI "6.5M 사용자, $200M 투자" — URL 없음 (b7에 newmarketpitch.com 존재) |
| D11-5 | 항목 9 | B9 Tonic AI 시장 규모 "$447M~$765M" — 기관명만, URL 없음 (b9에 fortunebusinessinsights.com + precedenceresearch.com 존재) |

**보강 조치 (2026-06-30 완료):**
- D11-1: SaaStr URL 추가 (TTS 경쟁사 표 ElevenLabs 행) ✅
- D11-2: legaltechnology.com + complexdiscovery.com URL 추가 (Spellbook AI B5 반증) ✅
- D11-3: TechCrunch + SiliconANGLE URL 2개 — B7 Gretel 행 + B9 Tonic 행 양쪽 추가 ✅
- D11-4: newmarketpitch.com URL 추가 (Tripo AI B7 반증) ✅
- D11-5: Fortune BI + Precedence Research URL 추가 (Tonic AI 시장 규모) ✅

**라운드 12 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 12 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, afd4082c33bb3009b). D11 5개 전부 확인 ✅. 신규 결함 5개 — b4 백업 자체에도 URL이 없는 새 유형(투자/M&A 주장) + b5 Stan Store ARR URL 없음.

**결함 5개 (§4-2 항목 9 출처 추적성):**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| D12-1 | 항목 9 | B4 Tavily 행 — "2026.02 Nebius에 $275M 인수" — URL/⚠️ 없음 (b4 백업에도 URL 없음) |
| D12-2 | 항목 9 | B4 GrowthBook 행 — "$22.6M Series A (2025.06)" — URL/⚠️ 없음 (b4 백업에도 URL 없음) |
| D12-3 | 항목 9 | B4 Infisical 행 — "$16M Series A (2025.06)" — URL/⚠️ 없음 (b4 백업에도 URL 없음) |
| D12-4 | 항목 9 | B4 Projectdiscovery 행 — "$25M Series A (2023)" — URL/⚠️ 없음 (b4 백업에도 URL 없음) |
| D12-5 | 항목 9 | B5 Topmate 표 Stan Store 행 — "$35M ARR" — URL 불명 |

**보강 조치 (2026-06-30 완료):**
- D12-1: Bloomberg 2026-02-10 URL 추가 — 11-phase1-market-research.md line 215 + b4 Tavily 표 셀 ✅
- D12-2: Signalbase 2025-06-17 URL 추가 — 11-phase1-market-research.md line 216 + b4 GrowthBook 표 셀 ✅
- D12-3: Infisical 공식 블로그 2025-06 URL 추가 — 11-phase1-market-research.md line 217 + b4 Infisical 표 셀 ✅
- D12-4: TechCrunch 2023-08-17 URL 추가 — 11-phase1-market-research.md line 218 + b4 ProjectDiscovery 표 셀 ✅
- D12-5: Sacra 2025 URL 추가 — 11-phase1-market-research.md line 246 + b5 Stan Store 표 셀 ✅

**라운드 13 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 13 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a46ef0a50a6a1d961). D12 5개 전원 확인 ✅. 신규 결함 4개.

**결함 4개:**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| D13-1 | 항목 9 | Profound ARR `$6.8M ⚠️ 출처 미확인` — b7에 GetLatka URL 있었으나 미전파 |
| D13-2 | 항목 9 | Profound `유니콘 달성 ⚠️ 미확인` — b7에 Series C $96M(Lightspeed, 2026.02) + Sacra URL 있었으나 미전파 |
| D13-3 | 항목 9 | Shoplus 가격 `$45.30~$91.50/월` — b7 확인값 `$49~$99/월` + shoplus.net/pricing URL 미전파. 자기모순 |
| D13-4 | 항목 9 | B5~B9 요약표 경쟁사 가격 URL 미전파 + 수치 불일치(Hostaway/Linktree/Kajabi/Intercom/Kickresume/Tripo AI) |

**보강 조치 (2026-06-30 완료):**
- D13-1: GetLatka URL 추가, ⚠️ 출처 미확인 제거 ✅
- D13-2: Series C $96M + Sacra URL 추가, ⚠️ 미확인 제거 ✅
- D13-3: 가격 `$49~$99/월` 수정 + shoplus.net/pricing URL 추가 ✅
- D13-4: Hostaway/Linktree/Kajabi/Intercom/Kickresume/Tripo AI 6개 항목 — 백업 확인값으로 수정 + 출처 URL 추가 ✅

**라운드 14 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 14 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a0f57d8f1423dbf35). D13 전원 확인 ✅. 신규 결함 23개(P1~P4 그룹).

**결함 주요 내용:**

| 그룹 | 내용 요약 |
|---|---|
| P1 (수치 불일치 + URL 누락) | Presto $299 → 기업 맞춤 견적 (오류), Lodgify $79→$16~59, Meshy URL, Google 제로클릭 URL |
| P2 (b8/b9 URL 미전파 12개) | MS Copilot/Motion/Notion AI/Google Workspace; Browserless/Apify/Steel; Zapier/Composio; Givebutter/Aplos; MOSTLY AI |
| P3 (b4~b7 URL 미전파 + Kalodata/Beds24) | Kalodata 가격 수정($49.99→$45.90~$83.20) + URL; Beds24 URL; Otterly/Yoodli/FinalRound/Kickfin/Otter/Fireflies URL |
| P4 (b1~b3 미열람 7개) | ElevenLabs/OpenAI TTS/Murf AI 가격 URL; Gamma/Beautiful.ai/Tome 가격 URL; Rezi/Resume.io 직접 확인→URL; Otter/Fireflies/Fathom URL |

**보강 조치 (2026-06-30 완료):**
- P1: 4개 수정 완료 ✅
- P2: 5개 라인 일괄 URL 추가 완료 ✅
- P3: Kalodata/Beds24/Otterly/Yoodli/FinalRound/Kickfin/Otter/Fireflies/Rezi(line 270) 수정 완료 ✅
- P4: ElevenLabs/OpenAI TTS/Murf AI 가격 URL; Gamma/Beautiful.ai/Tome 가격 URL; Rezi/Resume.io 직접확인→URL; Otter/Fireflies/Fathom URL 추가 완료 ✅

**라운드 15 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 15 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a286810f4e46f3450). D14 전원 확인 ✅. 신규 결함 7개.

**결함 7개:**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| F-15-1 (Critical) | 항목 9 | Kalodata 가격 `$45.90~$83.20+/월` — D14 보강 시 tipsonblogging.com 기준으로 수정했으나 b1 실제 출처는 simptok.com($49.99~$349.99/월). 수정 자체가 오염됨 |
| F-15-2 (Significant) | 항목 9 | Fastmoss Line 72 — `fastmoss.com/pricing` URL 귀속 오류. b1에서 JS 동적 로드 실패로 실제 데이터는 simptok.com에서 취득 |
| F-15-3 (Significant) | 항목 9 | Line 219 "월 15개 신규 플랫폼 출시" — b4 백업에 "⚠️ 출처 미확인" 명시됐으나 주 문서에 미전파 |
| F-15-4 (Minor) | 항목 2 | Lines 257, 260 — Cognitive Market Research/Intel Market Research 날짜 미상 표기 누락 |
| F-15-5 (Minor) | 항목 9 | Line 268 Notion AI `$10/월` — b8에서 `$20/user/월`(Business), $10는 2025-05 폐지된 구 add-on |
| F-15-6 (Minor) | 항목 9 | Line 270 Kickresume URL — `checkthat.ai/brands/aiapply`(AIApply 브랜드 페이지)를 Kickresume 출처로 귀속. URL 불일치 |
| F-15-7 (Minor) | 항목 9 | Lines 258 vs 296 내부 모순 — Line 258 "독립 $규모 미확인" vs Line 296 AI 에이전트 시장 $7.63B~$7.84B 확인됨 |

**보강 조치 D-15 (2026-06-30 완료):**
- F-15-1: Kalodata 가격 → `$49.99~$349.99/월` + simptok.com URL ✅
- F-15-2: Fastmoss URL → simptok.com + ※JS 실패 메모 ✅
- F-15-3: "월 15개 신규 플랫폼 출시" → `⚠️ 출처 미확인` 추가 ✅
- F-15-4: Cognitive Market Research/Intel Market Research → `날짜 미상` 추가 ✅
- F-15-5: Notion AI `$10/월` → `$20/user/월` + eesel.ai URL + ※$10 폐지 메모 ✅
- F-15-6: Kickresume URL → `kickresume.com/en/pricing/` 공식 페이지 ✅
- F-15-7: Line 258 Relevance AI 시장규모 → Grand View/MarketsandMarkets 확인값($7.63B~$7.84B) 교체 ✅

**라운드 16 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 16 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, adb1bc9e9f4335760). F-15 7개 전원 해소 확인 ✅. 신규 결함 1개.

**결함 1개:**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| NF-1 | 규칙 3 (최신성) | Line 218 Projectdiscovery `$25M Series A ([TechCrunch, 2023-08-17])` — 34개월 전 출처임에도 "(오래됨)" 태그 없음. 후속 투자 유무 미조사 |

**보강 조치 D-16 (2026-06-30 완료):**
- NF-1: TechCrunch 2023-08 인용에 `오래됨 34개월` 태그 추가 + 웹검색으로 후속 라운드 유무 확인(Tracxn/Crunchbase — Series A 이후 후속 없음) + ※2026-06 기준 후속 라운드 미확인 메모 추가 ✅

**라운드 17 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 17 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, a19fcd32e6634cb58). NF-1 해소 확인 ✅. 신규 결함 3개(NF-2 필수, NF-3·NF-4 권장).

**결함 3개:**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| NF-2 (필수) | 항목 7 | Line 44 Semrush One 가격 `$199~$399/월` — b1은 $549가 상한선. $399 티어는 b1에 존재하지 않음 |
| NF-3 (권장) | 항목 9 | Line 45 Profound Series C $96M(2026.02) 인용에 `[Sacra, 2025]` — 실제 발생 연도 2026이므로 `[Sacra, 2026]`으로 수정 |
| NF-4 (권장) | 항목 9 | Line 268 `Otter $8/월` — b3·b7 백업 및 Line 182에서 `$8.33/월`. 통일 필요 |

**보강 조치 D-17 (2026-06-30 완료):**
- NF-2: Semrush One 가격 `$199~$399/월` → `$199~$549/월 (Starter $199, Pro+ $299, Advanced $549)` ✅
- NF-3: `[Sacra, 2025]` → `[Sacra, 2026]` (Profound Series C 인용) ✅
- NF-4: `Otter $8/월` → `$8.33/월` (2곳 전체 replace_all) ✅

**라운드 18 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 18 — 2026-06-30

**판정: FAIL**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, ad8434fdaebd6b623). NF-2·NF-3 해소 확인 ✅. NF-4 부분 수정 — 잔재 발견.

**결함 1개:**

| 결함 코드 | §4-2 항목 | 내용 요약 |
|---|---|---|
| NF-4b (필수) | 항목 9 | Line 207 테마 L 요약 표 `Otter $8` 잔재 — replace_all 시 이 행 누락. b3 확인값 $8.33/월로 수정 필요 |

**보강 조치 D-18 (2026-06-30 완료):**
- NF-4b: Line 207 `Otter $8` → `Otter $8.33/월` ✅
- 전체 grep으로 추가 잔재 없음 확인 ✅

**라운드 19 예정:** 보강 완료 후 새 general-purpose 적대적 검증 에이전트 재실행.

---

### 라운드 19 — 2026-06-30

**판정: PASS ✅ (꼬리표 0개)**

검증 에이전트: 새 general-purpose 에이전트 (fork 아님, ad627db093de58d8c). NF-4b 해소 확인 ✅. 신규 결함 없음.

§4-2 전 항목 통과. 비가역 갭 4개(WTP 실측, B2B 트리거, 전환율, 크리에이터 이코노미 원출처) 명시적 문서화 확인. 조건부 PASS 없음.

**Phase 1 게이트 해제. Phase 2 진입 가능.**
