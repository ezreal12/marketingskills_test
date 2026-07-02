# Round 7 적대적 검증 결과

- 검증자: 적대적 검증 에이전트 (fresh general-purpose instance — fork 금지 준수)
- 검증일: 2026-06-30 20:20
- 기본값: FAIL. 결함 없음을 입증해야만 PASS.

---

## 판정: FAIL

결함 1개 발견. §4-2 항목 6·7·8 위반 (AEO 후보에 대한 시장 규모·경쟁사 가격·반증 신호 전무). 데스크 리서치로 해소 가능한 갭이므로 FAIL.

---

## R6 수정 사항 확인 (Round 7 특별 집중 사항)

| 항목 | 요구 수정 내용 | 확인 결과 |
|------|--------------|---------|
| R6-1: Zeffy B9 행 | 비영리 SW 시장 $4.59B Mordor Intelligence URL 추가 | ✅ 확인됨. B9 행에 `$4.59B(2025) ([Mordor Intelligence](...))` + Research and Markets 병기. |
| R6-2: Crisp.chat B6 행 | 라이브 챗 시장 Mordor $1.21B / Fortune BI $6.96B URL 추가 | ✅ 확인됨. B6 행에 `$1.21B(2025, 협의) ([Mordor Intelligence](...)) / $6.96B(2025, 광의) ([Fortune Business Insights](...))` 추가됨. |
| R6-3: Kea AI B5 행 | 자사 블로그 "$10B→$49B" 제거 + Market.us/GVR 독립 출처 교체 + 판정 ⚠️ 통일 | ✅ 확인됨. B5 행에 `※자사 블로그 "$10B→$49B" 삭제·교체` 명시, Market.us $915.3M→$12.0B + GVR $2.54B→$35.24B 적용, 판정 `⚠️ 소형 레스토랑 특화만 (B9 출처로 통일)` 통일됨. |

3개 R6 결함 모두 수정 완료.

---

## High/Very High 후보 전수 목록 및 §4-2 항목 6·7·8 커버 여부

10-phase1-longlist.md에서 "High" 또는 "Very High"로 표기된 42개 후보 전수 점검 결과:

| # | 후보 | Fit | 분석 파일 | 항목 6 | 항목 7 | 항목 8 |
|---|------|-----|----------|--------|--------|--------|
| 1 | Browserbase | High | B8 | ✅ | ✅ | ✅ |
| 2 | FastGPT | High | B8 | ✅ | ✅ | ✅ |
| 3 | Composio | High | B8 | ✅ | ✅ | ✅ |
| 4 | Spellbook AI | High | B5 | ✅ | ✅ | ✅ |
| 5 | TTSMaker | Very High | B2 | ✅ | ✅ | ✅ |
| 6 | VanceAI | High | B7 | ✅ | ✅ | ✅ |
| 7 | AIApply | High | B7 | ✅ | ✅ | ✅ |
| 8 | Kea AI | High | B5+B9 | ✅ | ✅ | ✅ |
| 9 | GrowthBook | High | B4 | ✅ | ✅ | ✅ |
| 10 | Relevance AI | High | B6+B9 | ✅ | ✅ | ✅ |
| 11 | Tripo AI | High | B7 | ✅ | ✅ | ✅ |
| 12 | Zeffy (Theme O, High niche) | High niche | B9 | ✅ | ✅ | ✅ |
| 13 | Tiphaus | High | B5 | ✅ | ✅ | ✅ |
| 14 | Hosthub | High | B5 | ✅ | ✅ | ✅ |
| 15 | Kalodata | Very High | B1 | ✅ | ✅ | ✅ |
| 16 | Tavily | Very High | B4 | ✅ | ✅ | ✅ |
| 17 | Fastmoss | Very High | B1 | ✅ | ✅ | ✅ |
| 18 | appwrite | High | B6 | ✅ | ✅ | ✅ |
| 19 | OpenReplay | High | B6 | ✅ | ✅ | ✅ |
| 20 | Rezi AI | High | B3 | ✅ | ✅ | ✅ |
| 21 | Briefly AI | High | B5 | ✅ | ✅ | ✅ |
| 22 | Crisp.chat | High | B6 | ✅ | ✅ | ✅ |
| 23 | GEO | Very High | B1 | ✅ | ✅ | ✅ |
| 24 | AI SEO | High | B1 (J 테마) | ✅ | ✅ | ✅ |
| **25** | **AEO** | **High** | **없음** | **❌** | **❌** | **❌** |
| 26 | Programmatic SEO | High | B8 | ✅ | ✅ | ✅ |
| 27 | AI Presentation Maker | High | B2 | ✅ | ✅ | ✅ |
| 28 | AI resume creator | High | B3 | ✅ | ✅ | ✅ |
| 29 | AI customer service | High | B5 | ✅ | ✅ | ✅ |
| 30 | AI administrative assistant | High | B8 | ✅ | ✅ | ✅ |
| 31 | LoRA tooling | High | B6 | ✅ | ✅ | ✅ |
| 32 | Deepfake detection | High | B6 | ✅ | ✅ | ✅ |
| 33 | Infisical | High | B4 + 테마 R 표 | ✅ | ✅ | ✅ |
| 34 | Projectdiscovery | High | B4 | ✅ | ✅ | ✅ |
| 35 | Tonic AI | High | B9 | ✅ | ✅ | ✅ |
| 36 | AI note taking | High | B7 | ✅ | ✅ | ✅ |
| 37 | Synthetic Data (Theme O) | High | B7 | ✅ | ✅ | ✅ |
| 38 | Topmate | Very High | B5 | ✅ | ✅ | ✅ |
| 39 | AI calendar | High | B7 | ✅ | ✅ | ✅ |
| 40 | AI career coach | High | B4 | ✅ | ✅ | ✅ |
| 41 | AI interview practice | High | B4 | ✅ | ✅ | ✅ |
| 42 | Reworkd ("High (theme)") | High(theme) | — | — | — | — |

> **Reworkd 처리**: `(theme)` 한정사는 "이 항목이 테마 검증 신호"임을 뜻하며 동일 롤을 담당하는 Tavily(B4 ❌)·Browserbase(B8 ❌)가 독립 분석됨. R6 판정과 동일하게 독립 후보로 분류하지 않고 테마 검증 신호로 유지.

**결론**: 41/42 커버됨. AEO 1개 누락.

---

## §4-2 항목별 점검 결과

### 항목 1 — 목적 달성도

**달성**. 16개 테마(A-R), 42개 Solo-builder fit High 이상 후보, ET Pro 라이브 데이터(2026-06-30) 기반 long-list. 시장 조사 보완(11-phase1-market-research.md) 포함. Phase 1 롱리스트 목적 충족.

### 항목 2 — 근거 최신성

충족. ET 데이터 2026-06-30 라이브 수집. 일부 Mordor/DataIntelo 등 "날짜 미상" 항목은 문서에서 투명하게 표기됨. Creator economy $250B는 "날짜 미상, Phase 2 재검증 필요"로 명시됨. 규칙 3 기준 적합.

### 항목 3 — 표본 적합성

Phase 1 opportunity scan으로서 ET 검색 트렌드 데이터 + 시장 보고서는 수요 대리 지표로 적합. 1차 B2B 구매자 인터뷰 부재는 비가역 갭으로 문서에 명시됨. 적절히 관리됨.

### 항목 4 — 표본 크기

42개 High/Very High 후보에 대해 복수 독립 리서치 기관 교차 인용(GVR, M&M, Mordor, Precedence 등). Phase 1 성격에 부합.

### 항목 5 — 데이터 독립성

시장 규모는 복수 독립 기관 수치 교차 확인. 사이버보안·합성 데이터·AI 에이전트 시장에서 복수 출처 제시. 결함 없음.

### 항목 6 — 시장 규모 ❌ (FAIL 사유)

**결함 R7-1: AEO (Answer Engine Optimization, Theme J, High)**

- 10-phase1-longlist.md에서 "High. AEO checker/schema generator."로 표기된 독립 후보
- AEO의 제품 카테고리는 **구조화 데이터 마크업(JSON-LD/Schema.org), 음성 검색 최적화, 리치 스니펫 최적화 도구**
- 이는 GEO(AI 인용 추적 도구 — Otterly, Profound, Semrush AI Visibility)와 제품 정의가 다르며, Programmatic SEO(B8에서 별도 분석됨)와도 다름
- J 테마 분석(B1)은 GEO/LLM 가시성 도구만 커버. AEO 특화 시장 규모 수치와 독립 출처 URL이 11-phase1-market-research.md 어디에도 존재하지 않음
- **데스크 리서치로 해소 가능**: "schema markup software market", "structured data optimization tools market" 등으로 검색 가능. Grand View Research, Mordor Intelligence 등에 관련 세그먼트 존재. → **FAIL 사유**

### 항목 7 — 경쟁사 깊이 ❌ (FAIL 사유, AEO)

AEO 특화 경쟁사 가격 미확인:
- Schema App(가격 미확인), JSON-LD generators(다수 무료), Yoast Premium($129/년, schema 기능 포함), RankMath Pro(schema 기능 포함), WordLift($59/월 — B8 pSEO 맥락에서 등장했으나 AEO 맥락으로 명시 인용되지 않음)
- GEO 경쟁사(Otterly $29~489, Semrush $99)는 AEO 도구 가격대를 대표하지 않음
- 데스크 리서치로 해소 가능 → **FAIL 사유 (AEO와 동일 항목)**

### 항목 8 — 확증편향 / 반대신호 ❌ (FAIL 사유, AEO)

AEO 특화 반증 신호 미문서화:
- 구글이 Rich Results Test(무료), 구조화 데이터 마크업 도우미(무료), Search Console 리치 결과 보고서(무료)를 제공 — AEO 도구의 핵심 기능을 무료로 대체 가능
- Yoast/RankMath 무료 플러그인이 WordPress 기반 웹사이트 대부분의 schema markup을 무료 처리 → 독립 유료 AEO 도구에 대한 WTP가 낮을 수 있음
- 데스크 리서치로 해소 가능 → **FAIL 사유 (AEO와 동일 항목)**

### 항목 9 — 출처 추적성

시장 규모 수치 대부분에 인라인 URL 존재. R6-3 수정 완료로 Kea AI 데이터 불일치 해소됨. Creator economy $250B는 "날짜 미상, Phase 2 재검증 필요"로 명시됨. 결함 없음.

### 항목 10 — 갭 명시

비가역 갭(WTP 실측, B2B 트리거 이벤트, 실제 전환율) 및 추가 갭(HR/Cyber Type 필터, ET Trending Products)이 갭 요약 §3·§4에 솔직히 명시됨. 결함 없음.

---

## 결함 목록 (FAIL)

| 번호 | 후보 | 위반 항목 | 결함 내용 | 해소 방법 |
|------|------|----------|----------|----------|
| R7-1 | AEO (Answer Engine Optimization, Theme J, High) | §4-2 항목 6 (시장 규모), 항목 7 (경쟁사 가격), 항목 8 (반증 신호) | AEO는 "High" Solo-builder fit 후보로 독립 등록됐으나 AEO 고유 제품 카테고리(구조화 데이터 마크업/음성 검색 최적화 도구)에 대한 §4-2 항목 6·7·8이 전무. J 테마 분석은 GEO(AI 인용 추적)만 커버하며 AEO 도구(Schema App, JSON-LD generators, Yoast schema) 가격과 반증 신호(Google 무료 도구)가 없음. pSEO가 별도 B8 섹션을 받은 것과 달리 AEO는 누락됨. | 11-phase1-market-research.md에 AEO 전용 섹션 추가 또는 J 테마 섹션에 AEO 서브섹션 추가: (a) "schema optimization tools market" 또는 "structured data software market" WebSearch → 독립 $규모 + URL, (b) Schema App·WordLift·Yoast Premium·RankMath Pro 가격 확인, (c) Google Rich Results Test 무료 / Yoast/RankMath 무료 schema 기능을 반증 신호로 문서화 |

---

## §4-3 판정 근거

§4-2 항목 6·7·8이 동일 후보(AEO)에서 동시에 누락됐으며 모두 데스크 리서치로 해소 가능한 갭임. §4-3 기준에 따라 **FAIL**.

"조건부 PASS"는 존재하지 않음. AEO 3개 항목 해소 후 Round 8 적대적 검증을 재실행해야 PASS 판정 가능.

---

*검증 완료: 2026-06-30 20:20. 판정: FAIL. 결함 1개(R7-1 — AEO §4-2 항목 6·7·8 전무).*
