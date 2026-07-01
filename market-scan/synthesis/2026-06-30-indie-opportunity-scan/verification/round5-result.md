# Round 5 적대적 검증 결과

검증일: 2026-06-30
검증자: 적대적 검증 에이전트 (general-purpose, fork 금지 준수)
오늘 날짜: `date +%F` → 2026-06-30
기준선: FAIL이 기본값. 결함이 없음을 입증해야 PASS.

---

## 판정

**FAIL**

---

## §4-2 항목별 점검 결과

### 항목 1 — 목적 달성도

페이즈 목적을 하위 목표로 분해한다.

| 하위 목표 | 판정 | 근거 |
|---|---|---|
| ET Pro 전 섹션(Startups·TrendsDB·Reports·MetaTrends) 수집 완료 | 달성 | 5개 카테고리(AI, Software, Technology, Productivity, Marketing, HR, Cybersecurity), 2개 주간 리포트, 2개 Meta Trend 커버 |
| 16개 테마·100개+ 후보 Long-list 완성 | 달성 | Themes A-R, 관련 스타트업, Topic 후보 모두 포함 |
| 1인 빌더 실현 가능성 초기 판정 | 달성 | 각 후보에 Solo-builder fit: High/Med/Low 부여 |
| High/Very High 후보 전체에 시장 조사 수행 | **부분 달성** | B4-B7이 주요 후보를 커버했으나, 적어도 6개 이상의 High 후보가 미커버 상태 (상세 §항목 6·7·8) |
| Desc-read 증거 규칙 준수 | 달성 | 표기 범례(Y startup detail / topic detail / table / report / chip) 명시, 각 후보 Desc-read 여부 기록 |

**전체: 부분 달성** — 목적 대부분 이행됐으나 High-fit 후보 전체 커버리지 주장이 미완.

---

### 항목 2 — 근거 최신성

**부분 달성** — 아래 항목들을 구체적으로 점검했다.

**적절히 처리된 것:**
- ET 데이터: 2026-06-30 수집 (최신) ✅
- 주간 리포트: 2026-06-23, 2026-06-16 (2주 이내) ✅
- MarketsandMarkets 사이버보안: 2025-05 (12개월 이내) ✅
- AI career coach 시장 (GlobeNewswire 2026-04-27): 인라인 URL + 발행 연월 확인 ✅
- "날짜 미상" 표기가 일관되게 적용된 항목: Mordor Intelligence(테마 A/F/Q), DataIntelo LoRA, Grand View/Fortune BI 사이버보안, b6 Relevance AI, b6 LoRA "Fortune 500 67%" 등

**미흡한 항목 (경미):**
- b6 Crisp.chat: "글로벌 고객 지원 소프트웨어 시장 $11B+ (2024, 출처 미상)" — "출처 미상"으로 표기했으나 URL 없음. 별도 FAIL 사유는 아니지만 항목 9에서 재차 지적.
- 테마 A/F/Q의 Mordor Intelligence/Grand View: "날짜 미상, 최신 추정" 태그는 있으나 "12개월 이내 여부 미검증"이라고 자체 명시 — 올바르게 플래그됨 ✅.
- Kea AI 시장 규모 ($10B→$49B by 2029): 출처가 Kea AI 자체 블로그 리포트 — 피평가 회사가 제시한 자체 수치. 독립 출처로 인정하기 어렵다.

---

### 항목 3 — 표본 적합성

**부분 달성** — Phase 1의 데이터 소스는 ET Pro 검색 트렌드(집계 수요 신호) + 데스크 리서치(시장 보고서, 경쟁사 가격). 실제 B2B SaaS 구매자 인터뷰·VOC 데이터는 존재하지 않는다.

이 갭은 11-phase1-market-research.md 갭 요약 §3에서 "WTP 실측 — 데스크 리서치로 불가"로 명시 문서화됨. §4-3에 따라 "1차 조사로만 해결 가능한 비가역 갭"이므로 PASS를 막지 않는다. 단, 아래 조건 하에:

조건 충족: 갭이 명시적으로 문서화됨 ✅

---

### 항목 4 — 표본 크기 (독립 데이터 포인트 ≥5)

**부분 달성** — Phase 1은 VOC가 아닌 데스크 리서치. 각 후보는 (1) ET 검색량·성장률, (2) 시장 규모 출처, (3) 경쟁사 가격(다수), (4) 반증 신호(다수)로 복수 독립 출처를 갖추고 있다. B4-B7 커버 후보들은 일반적으로 3-5개 이상의 독립 출처가 있다.

미커버 High 후보들(항목 6·7·8에서 상세 기술)은 독립 데이터 포인트 자체가 없다. 이는 항목 4 미달이기도 하나, 항목 6·7·8의 결함으로 흡수 처리한다.

---

### 항목 5 — 데이터 독립성

**부분 달성** — 대체로 복수의 독립 출처가 사용됐다. 단 하나의 명확한 독립성 문제:

- **Kea AI 시장 규모**: "레스토랑 Voice AI $10B→$49B(2029 전망) — [kea.ai 자체 리포트 2025]" — 조사 대상인 Kea AI 자체가 시장 규모를 제공. 이해충돌. 독립 출처로 대체해야 한다.

---

### 항목 6 — 시장 규모 (High/Very High 전체 커버리지)

**미달** — 아래 High/Very High 후보들의 시장 규모가 미확인 또는 부재하다.

먼저 longlist에서 Solo-builder fit: High 또는 Very High로 표기된 모든 후보를 열거하고 시장 규모 확인 여부를 확인한다.

**커버된 것 (B1-B7 또는 테마 레벨):**

| 후보 | 시장 규모 | 커버 위치 |
|---|---|---|
| Tavily (Very High) | SW 개발 도구 $6.41B (테마 A 레벨) | 11-market-research.md |
| Fastmoss (Very High) | GMV $64.3B, WTP 풀 분석 | B1 (테마 G) |
| Kalodata (Very High) | 동일 | B1 (테마 G) |
| TTSMaker (Very High) | TTS $4.8B~$7.9B | B2 (테마 C) |
| GEO (Very High) | $886M→$7.3B CAGR 34% | B1 (테마 J) |
| Topmate (Very High) | 크리에이터 이코노미 $252.3B | B5 |
| GrowthBook (High) | 피처 플래깅/A/B 테스팅 맥락 — 별도 SW 시장 내 | B4 |
| Infisical (High) | 시크릿 관리 $1.5B→$5.6B | B4 |
| AI career coach (High) | $5.48B→$14.82B | B4/B7 |
| AI interview practice (High) | HR 테크 $42.34B (테마 Q 레벨) | 11-market-research.md |
| Hosthub (High) | STR SW ~$2B CAGR 15-20% | B5 |
| Tiphaus (High) | 팁 관리 SW $3.2B→$8.7B | B5 |
| Kea AI (High) | Voice AI $10B→$49B (자체 출처 ⚠️) | B5 |
| Spellbook AI (High) | 법률 AI $3.11B→$10.82B | B5 |
| AI customer service (High) | 챗봇 $9.6B→$41.2B | B5 |
| Briefly AI (High) | AI 미팅 어시스턴트 $3.5B→$34.28B | B5 |
| appwrite (High) | BaaS $31.4B→$114B | B6 |
| OpenReplay (High) | 세션 리플레이 $1.2B→$3.5B | B6 |
| Relevance AI (High) | ❌ "직접 수치 확인 어려움 ⚠️" | B6 (미확인) |
| LoRA tooling (High) | LLM 파인튜닝 $2.8B→$18.6B | B6 |
| Deepfake detection (High) | $635.7M→$1.84B | B6 |
| Crisp.chat (High) | "라이브챗 $11B+ (출처 미상 ⚠️)" | B6 (미확인) |
| AI calendar (High) | $546.1M→$1,905.9M | B7 |
| AI note taking (High) | $623.5M→$3.48B | B7 |
| VanceAI (High) | AI 이미지 업스케일 $1.5B | B7 |
| AIApply (High) | AI 채용 $704.54M→$1.12B | B7 |
| Tripo AI (High) | 3D 생성 API $2.47B→$7.21B | B7 |
| Synthetic Data (High) | 합성 데이터 $2.1-3.1B→$10B | B7 |
| AI SEO (High) | AI SEO 소프트웨어 $2.8B~$19B | B1 (테마 J) |
| AEO (High) | GEO 우산 아래 포함 | B1 (테마 J) |
| AI Presentation Maker (High) | $1.94B→$4.79B | B2 (테마 K) |
| AI resume creator (High) | $1.4B→$5.8B | B3 (테마 I/K) |
| Rezi AI (High) | 동일 테마 내 경쟁사로 포함 | B3 (테마 I/K) |
| Projectdiscovery (High) | 사이버보안 $227.59B (테마 레벨) | B4 |
| Tonic AI (High) | 합성 데이터 테마 중복 언급 | B7 (간접) |
| Zeffy (High niche) | "US giving $590B/yr, 1.9M nonprofits" | 10-longlist (리포트 인용) |
| Browserbase (High) | SW 개발 도구 $6.41B (테마 A 레벨) | 11-market-research.md |
| FastGPT (High) | 동일 | 11-market-research.md |
| Composio (High) | 동일 | 11-market-research.md |

**시장 규모 미확인 또는 미달:**
- **AI administrative assistant (L, High)**: 어떤 파일에도 시장 규모 없음
- **Relevance AI (F, High)**: B6에서 "직접 수치 확인 어려움 ⚠️"로 명시. 데스크 리서치 가능하나 미이행
- **Crisp.chat (I, High)**: "출처 미상 $11B+" — URL 없는 수치
- **Programmatic SEO (J, High)**: GEO와 별개 카테고리인데 pSEO 전용 시장 규모 미확인
- **Projectdiscovery (R, High)**: EASM 세부 시장 규모 없음 (사이버보안 전체 $227B만 존재)

---

### 항목 7 — 경쟁사 깊이 (High/Very High 전체 커버리지)

**미달** — High/Very High 후보 중 경쟁사 가격·트랙션이 누락된 항목이 다수다.

**B4-B7에 포함된 25개 후보**: 모두 경쟁사 가격·트랙션 포함 ✅

**B1-B3 테마 레벨로 커버된 후보**: 테마 J(GEO/AI-SEO), G(TikTok), C(TTS), K(AI Presentation), I/K(Resume/Meeting) — 테마 내 경쟁사 가격 포함 ✅

**경쟁사 가격·트랙션이 누락된 High 후보:**

1. **Browserbase (A, High)** — 테마 A에 시장 규모만 있음. 경쟁사(Browserless.io, Apify, Steel Dev, Stagehand)의 가격·트랙션 미조사.
2. **FastGPT (A, High)** — 테마 A에 시장 규모만. 경쟁사(Dify.ai, Flowise, RAGFlow, AnythingLLM) 가격·트랙션 미조사.
3. **Composio (A, High)** — 디테일 페이지 404 + 테마 레벨만. 경쟁사(LlamaIndex integrations, LangChain tools, Nango) 가격·트랙션 미조사.
4. **AI administrative assistant (L, High)** — 전혀 조사 없음.
5. **Programmatic SEO (J, High)** — GEO 도구와 다른 카테고리인데 pSEO 전용 경쟁사(Permar, Letterdrop, Webflow pSEO templates) 미조사.
6. **Zeffy (O, High niche)** — 경쟁사 이름(Givebutter, Aplos)만 언급; 가격·트랙션 없음.
7. **Tonic AI (R, High)** — B7의 Gretel AI 합성 데이터 섹션과 개념 중복 표기했으나, Tonic AI 특유의 경쟁사(MOSTLY AI, Syntho, Hazy) 가격과 트랙션이 독립적으로 조사되지 않음.

---

### 항목 8 — 확증편향 / 반대신호 (High/Very High 전체)

**미달** — B4-B7 커버 후보 및 B1-B3 테마 커버 후보는 반증 신호 섹션을 갖추고 있다. 그러나 아래 High 후보들의 반증 신호가 전혀 조사되지 않았다.

1. **Browserbase (A, High)**: 반증 신호 없음. (예: headless browser market 포화도, Playwright MCP의 무료 대체 가능성, Cloudflare Workers Browser Rendering API의 경쟁 등)
2. **FastGPT (A, High)**: 반증 신호 없음. (예: OpenAI Assistants API가 RAG를 기본 제공 — 독립 RAG 빌더 필요성 감소)
3. **Composio (A, High)**: 반증 신호 없음.
4. **AI administrative assistant (L, High)**: 반증 신호 없음.
5. **Programmatic SEO (J, High)**: pSEO 특화 반증 신호 없음. (예: Google HCU(Helpful Content Update)가 대규모 자동생성 페이지를 디인덱싱한 사례)
6. **Zeffy (O, High niche)**: 반증 신호 없음. (예: 결제 인프라 복잡도, 기존 비영리 CRM의 번들 기부 기능)
7. **Tonic AI (R, High)**: Gretel AI 섹션(B7)에서 합성 데이터 반증 신호가 있으나, Tonic AI의 구체적 포지션(dev/test 데이터 특화, PII 마스킹)에 특화된 반증 신호 없음.

---

### 항목 9 — 출처 추적성

**부분 달성** — 대부분의 시장 규모·경쟁사 가격에 인라인 URL이 있다. 아래 예외:

- **Crisp.chat 시장 규모**: "$11B+ (2024, 출처 미상)" — URL 없음. 수치가 맞는지 검증 불가.
- **Kea AI 시장 규모**: 자체 출처(kea.ai 블로그) — 독립 검증 필요.
- **AI administrative assistant**: 아예 조사 없으므로 출처 자체가 없음.
- **Semrush AI Visibility Toolkit 가격** (테마 J): "$99/월 add-on (번들 $199~$549/월)"로 기재됐으나 인라인 URL 없음.

나머지 B4-B7의 시장 규모·경쟁사 가격은 인라인 URL과 함께 기재됨 ✅.

---

### 항목 10 — 갭 명시

**달성** — 11-phase1-market-research.md §3(갭 요약)에 아래가 명시됨:
- WTP 실측 (1차 조사 필요)
- B2B 트리거 이벤트 (1차 조사 필요)
- 실제 전환율 (비공개)
- HR·Cybersecurity Type 필터 미적용 갭
- ET Trending Products 미수집 갭

이는 §4-3에 따라 "1차 조사로만 해결 가능한 비가역 갭"으로 문서화됐으므로 PASS를 막지 않는다.

단, 미커버 High 후보들에 대한 갭(항목 6·7·8)은 "데스크 리서치로 해결 가능한데 미이행"에 해당하므로 갭 명시와 별개로 FAIL 사유가 된다.

---

## FAIL 사유 요약 — 실행 가능한 결함 목록

아래 결함들은 모두 **데스크 리서치(WebSearch)로 해결 가능**하나 이행되지 않았다.

### 결함 R5-1 (Critical): AI administrative assistant — 완전 미조사
- **어느 파일에도 커버 없음**: 시장 규모 없음, 경쟁사 가격 없음, 반증 신호 없음
- 후보 등재 위치: 10-phase1-longlist.md Theme L, Solo-builder fit: High
- **수정 필요**: WebSearch로 "AI admin assistant market size", "AI scheduling agent pricing" 조사; MS Copilot, Motion, Reclaim 등 가격 비교; Google/MS 플랫폼 내장화 등 반증 신호 수집

### 결함 R5-2 (Significant): Browserbase — 경쟁사 가격·반증 신호 누락
- 시장 규모는 테마 A 레벨($6.41B)로 존재하나, 경쟁사(Browserless.io, Apify, Steel Dev Browser, Stagehand, Playwright MCP 무료) 가격·트랙션·반증 신호 전무
- **수정 필요**: 경쟁사 가격 조사 + "headless browser as a service market saturation", "Cloudflare Browser Rendering" 등 반증 신호 조사

### 결함 R5-3 (Significant): FastGPT — 경쟁사 가격·반증 신호 누락
- 시장 규모는 테마 A 레벨로 존재; 경쟁사(Dify.ai, Flowise, RAGFlow, AnythingLLM) 가격·트랙션·반증 신호 없음
- **수정 필요**: 경쟁사 가격 조사 + "OpenAI Assistants API built-in RAG", "Vercel AI SDK built-in RAG" 등 반증 신호 조사

### 결함 R5-4 (Significant): Composio — 경쟁사 가격·반증 신호 누락
- 디테일 페이지 404가 있었으나 이것이 경쟁사 조사를 면제하지 않음
- 경쟁사(Nango, LlamaIndex integrations, LangChain hub, Zapier Actions for AI) 가격·트랙션 전무
- **수정 필요**: WebSearch로 "MCP tool integration platform pricing", "Composio alternatives" 조사

### 결함 R5-5 (Significant): Programmatic SEO — 별도 카테고리 미조사
- GEO/AEO와 별개 카테고리인데 GEO 테마에 포함된 것으로 처리됨
- pSEO 전용 경쟁사(Permar, Letterdrop, SEOmatic, Webflow pSEO) 가격·트랙션 없음; pSEO 반증 신호(Google HCU 디인덱싱 사례) 없음; pSEO 전용 시장 규모 없음
- **수정 필요**: "programmatic SEO tools pricing comparison", "programmatic SEO Google penalty 2024-2025" 조사

### 결함 R5-6 (Minor): Zeffy — 경쟁사 가격 미확인
- Givebutter와 Aplos가 이름만 언급됨; 각사 가격 및 트랙션 없음
- **수정 필요**: givebutter.com/pricing, aplos.com/pricing 확인

### 결함 R5-7 (Minor): Relevance AI — 시장 규모 미확인
- B6에서 명시적으로 "AI 에이전트 플랫폼 시장: 직접 수치 확인 어려움 ⚠️"로 플래그됐으나 수정 조사 미이행
- **수정 필요**: "AI agent platform market size 2025" WebSearch 재시도; Gartner/IDC/Grand View 보고서 존재 여부 확인

### 결함 R5-8 (Minor): Kea AI 시장 규모 — 자체 출처 독립성 문제
- "$10B→$49B by 2029" 수치의 출처가 kea.ai 자체 블로그 리포트
- **수정 필요**: 독립 제3자 Voice AI 레스토랑 시장 조사 보고서로 대체

### 결함 R5-9 (Minor): Tonic AI — 독립 분석 부재
- 합성 데이터 테마 중복으로 처리됐으나 Tonic AI 특유의 dev/test data niche(경쟁사: MOSTLY AI, Syntho, Hazy; 반증: Google Gemini 합성 데이터 내장 여부 등)가 조사되지 않음
- **수정 필요**: "Tonic AI competitors pricing", "test data generation alternatives" 조사

---

## F-8a 재발 여부

검증 지시에 명시된 기준: "누락된 High-fit 후보가 하나라도 있으면 F-8a 재발이며 즉시 FAIL."

**F-8a 재발 확인**: 위 결함 R5-1 ~ R5-5에서 5개의 High 후보(AI administrative assistant, Browserbase, FastGPT, Composio, Programmatic SEO)가 B4/B5/B6/B7 테이블에 없으며, 시장 규모·경쟁사 가격·반증 신호 중 하나 이상이 미이행 상태다.

---

## 비가역 갭 (PASS를 막지 않음, 명시 조건 충족)

- WTP 실측 (B2B 마케터의 실제 지불 의향): 1차 조사 필요, 문서화됨 ✅
- B2B 구매 트리거 이벤트: 1차 조사 필요, 문서화됨 ✅
- 경쟁사 무료→유료 전환율: 비공개, 문서화됨 ✅

---

## 수정 우선순위

1. **결함 R5-1** (최우선): AI administrative assistant — 완전 신규 조사 필요
2. **결함 R5-2, R5-3, R5-4** (높음): Browserbase, FastGPT, Composio — 경쟁사 가격·반증 신호 조사
3. **결함 R5-5** (높음): Programmatic SEO — GEO와 별개로 pSEO 전용 조사
4. **결함 R5-6, R5-7, R5-8, R5-9** (낮음): Zeffy 경쟁사 가격, Relevance AI 시장 규모, Kea AI 출처 교체, Tonic AI 독립 분석

모든 수정은 WebSearch + WebFetch로 해결 가능한 데스크 리서치다. 1차 조사(인터뷰·설문) 불필요.

---

*검증 완료: 2026-06-30. 산출물: round5-result.md, round5-progress.md*
