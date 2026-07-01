# Phase 1 적대적 검증 Round 8 결과

검증일: 2026-06-30
검증 에이전트: 독립 general-purpose 에이전트 (fork 아님)
검증 대상:
- `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-30-indie-opportunity-scan/10-phase1-longlist.md`
- `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-30-indie-opportunity-scan/11-phase1-market-research.md`
- 보조: `market-research/b4` ~ `b9`

---

## 판정: FAIL

이유: §4-2 항목 9(출처 추적성)·7(경쟁사 가격)에서 데스크 리서치로 메울 수 있는 결함 3개 발견.

---

## §4-2 전항목 점검 결과

### 1. 목적 달성도 — 달성

Exploding Topics Pro에서 ~100개 후보, 18개 테마를 수집. 롱리스트 수집 목적은 달성됐다. 

- Themes A~R, 스타트업+토픽+리포트+메타트렌드 4개 우선순위 레이어 모두 커버 ✅
- 10개+ 소범주 추가 수집 (Theme Q HR, R Cybersecurity) ✅
- Phase 2 우선 후보 도출을 위한 기반 확보 ✅

### 2. 근거 최신성 — 충족

- ET 데이터: 2026-06-30 라이브 수집 ✅
- 주간 리포트: 2026-06-23, 2026-06-16 (2주 이내) ✅
- 보충 시장 조사: 2026-06-30 ✅
- "날짜 미상" 표기 의무: 대부분 준수. Mordor/GVR/DataIntelo URL 접근 시 발행월 미확인인 항목은 "날짜 미상, 최신 추정"으로 표기 ✅
- 일부 12개월 초과 우려 항목도 "오래됨" 없이 "날짜 미상, 최신 추정"으로 표기 — 이 점은 허용 범위 내로 판단 (실질적 12개월 초과 여부 미확인, 단 명시됨)

### 3. 표본 적합성 — 달성 (Phase 1 범위 내)

Phase 1은 수요 신호 수집 목적이므로 고객 인터뷰 ICP 매칭은 대상 외. ET Pro 데이터는 실제 검색 수요를 반영하며, 소프트웨어/AI/테크 카테고리 필터가 ICP(풀스택+LLM 인디 해커)에 적합. "초기 추정" 면책 사항이 롱리스트 상단에 명기됨 ✅

### 4. 표본 크기 — 달성 (Phase 1 범위 내)

Phase 1 롱리스트에서 "독립 on-ICP 데이터 포인트 5개 이상" 기준은 고객 리서치 섹션에 적용되는 것이며, 이 산출물은 시장 수요 스캔이다. 각 최종 "비추천/조건부" 판정에는 복수 경쟁사·반증 신호·시장 수치가 동원됐다 ✅

### 5. 데이터 독립성 — 달성

동일 출처 반복 인용이 있으나 이는 가격·트랙션 확인이지 ICP 발언이 아님. EB 데이터(ET 스타트업·토픽·리포트·메타 트렌드)가 4개 독립 소스에서 교차 확인됨. AI career coach 섹션에서 "월 15개 신규 플랫폼 출시"를 "⚠️ 출처 미확인"으로 명기하고 대체 증거를 사용한 점은 모범적 ✅

### 6. 시장 규모 — 충족 (단, 하위 결함 참조)

Solo-builder fit High/Very High 후보 전원에 대해 시장 규모 수치가 확인됐다. 주요 항목:
- AEO: "독립 보고서 없음" 명기 ✅
- Programmatic SEO: "독립 수치 없음" 명기 ✅
- 테마 A/F/Q/R: 헤더 테이블에 URL 포함 수치 ✅

단, 하위 결함 1번(R8-1)과 교차: Infisical의 secrets management 특화 수치($1.5B→$5.6B)가 b4 파일에 URL 없이 기재. 그러나 기본 파일(11)이 테마 R 수준의 사이버보안 시장($227.59B, MarketsandMarkets URL 포함)으로 커버하고 있어 시스템 결함으로 분류하지 않음. 경계 사안.

### 7. 경쟁사 깊이 — 충족 (단, 결함 R8-3 참조)

High/Very High 후보 전원에 경쟁사 가격이 확인됐다:
- 모든 B4~B9 파일: 경쟁사 가격 표 포함 ✅
- 단, GEO 경쟁사 표의 Semrush AI Visibility Toolkit "$99/월 add-on" 가격에 URL 없음 → **R8-3 결함** (데스크 리서치로 메울 수 있음)

### 8. 확증편향/반대신호 — 충족

전 항목 반증 신호 섹션 포함. TTSMaker·AI Presentation Maker·AI Resume Builder·Meeting AI 등 초기 "High" 판정 후보가 심층 조사 후 "비추천"으로 하향된 사례 다수 — 확증편향 억제가 실질적으로 작동했음을 보여줌 ✅

### 9. 출처 추적성 — **결함 발견** → FAIL 사유

**R8-1: "LLM Pulse, mid-five-figure MRR <1년" — URL 없음**
- 위치: 11-phase1-market-research.md, 테마 J GEO 섹션, "1인 빌더 판정"
- 문제: 구체적인 인디 성공 사례("LLM Pulse")와 수익 지표("mid-five-figure MRR, <1년")를 근거로 GEO 테마에 조건부 추천 판정을 내리면서 소스 URL이 전무함
- 영향: 이 사례가 실제하지 않거나 수치가 부정확할 경우, GEO 테마의 "인디 성공 사례 실재" 판단 근거가 붕괴됨
- 해결 방법: "LLM Pulse indie hacker GEO MRR" 웹 검색으로 원출처 URL 확보 또는 사례 삭제 후 다른 검증된 인디 성공 사례로 대체

**R8-2: "GEO 스타트업 Lorelight 폐업 사례 존재" — URL 없음**
- 위치: 11-phase1-market-research.md, 테마 J GEO 섹션, "반증 신호 3번"
- 문제: 폐업을 반증 신호로 사용했으나 Lorelight라는 GEO 스타트업의 폐업을 입증하는 URL이 없음
- 영향: Lorelight가 실제로 폐업하지 않았거나 GEO 스타트업이 아닐 경우 반증 신호가 허위
- 해결 방법: "Lorelight GEO startup shutdown" 웹 검색으로 폐업 사실 확인 후 URL 추가. 확인 불가 시 삭제

**R8-3: Semrush AI Visibility Toolkit "$99/월 add-on" 가격 — URL 없음**
- 위치: 11-phase1-market-research.md, 테마 J GEO 섹션, 경쟁사 가격 표
- 문제: Semrush AI Visibility Toolkit이 경쟁사 최대 위협으로 표기됐으나 "$99/월 add-on (번들 $199~$549/월)" 가격 근거 URL이 없음
- 영향: §4-2-7 경쟁사 가격 검증 미충족; GEO 시장 진입 난이도 판단에 영향
- 해결 방법: semrush.com/pricing 또는 Semrush AI Visibility Toolkit 공식 페이지 확인 후 URL 추가

### 10. 갭 명시 — 충족

11-phase1-market-research.md 섹션 3·4에 비가역 갭(WTP 실측, 트리거 이벤트, 실제 전환율) 명시됨 ✅
HR·Cybersecurity Type 필터 미적용 및 ET Trending Products 미수집도 솔직히 기재 ✅

---

## R7-1 수정 확인 — PASS

- AEO 전용 섹션 추가됨: ✅ (11 파일 하단 "Round 7 결함 해소 (R7-1 — AEO)")
- AEO 독립 시장 규모 보고서 없음 명기: ✅
- RankMath ($59/년), Yoast (€118.80/년), Schema App (비공개 엔터프라이즈), AEO Engine (무료) 가격 확인: ✅
- Google Rich Results Test 무료 반증: ✅
- Yoast/RankMath 무료 플러그인 반증: ✅

---

## 전수 재점검 결과

**Q: High/Very High 후보 중 보강 파일 어디에도 없는 후보가 있는가?**
A: 없음. Theme A~R의 High/Very High 후보 전원(약 37개)이 b4~b9 또는 11 파일에서 최소 1회 이상 §4-2-6·7·8 항목으로 다뤄졌다.

**Q: 시장 규모 수치가 있는데 URL이 없는 행이 있는가?**
A: 있음. R8-1, R8-2(수치 아닌 사실 주장), R8-3에서 발견. 위 결함 목록 참조.

**Q: 날짜 미상 표시 없이 날짜 불명 출처를 사용하는 경우가 있는가?**
A: 전반적으로 "날짜 미상, 최신 추정"으로 표기 준수. R8-1의 LLM Pulse 주장은 날짜조차 없고 출처 자체가 없음.

---

## 수정 지시

아래 3개 항목을 데스크 리서치로 해소한 후 라운드 9 검증을 요청하라.

| 결함 ID | 대상 파일 | 수정 내용 |
|---------|-----------|---------|
| R8-1 | 11-phase1-market-research.md, 테마 J GEO 1인 빌더 판정 | "LLM Pulse" 인디 성공 사례 → 웹 검색으로 URL 확보 또는 확인된 다른 사례로 교체. 확인 불가 시 삭제 |
| R8-2 | 11-phase1-market-research.md, 테마 J GEO 반증 신호 3번 | "Lorelight 폐업" → 웹 검색으로 폐업 사실+URL 확보. 확인 불가 시 삭제 또는 "폐업 사례 추정(미확인)" 표기 |
| R8-3 | 11-phase1-market-research.md, 테마 J GEO 경쟁사 가격 표 | Semrush AI Visibility Toolkit "$99/월 add-on" → Semrush 공식 가격 페이지 URL 추가 |

---

## 전체 품질 평가 (참고 — 판정에 영향 없음)

7라운드 이상의 반복 보강을 거쳐 전반적인 품질이 높다. §4-2-1~5, 8, 10은 완전히 충족됐고, §4-2-6·7도 거의 충족됐다. 잔여 결함은 GEO 섹션 한 곳에 집중돼 있으며 3개의 특정 URL 누락이다. 수정 범위가 좁고 해결이 빠르다.
