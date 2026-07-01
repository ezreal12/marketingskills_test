# Phase 1 적대적 검증 Round 9 결과

검증일: 2026-06-30
검증 에이전트: 독립 general-purpose 에이전트 (fork 아님)
검증 대상:
- `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-30-indie-opportunity-scan/10-phase1-longlist.md`
- `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-30-indie-opportunity-scan/11-phase1-market-research.md`
- 보조: `market-research/b1-geo-tiktok.md`, `b4-high-fit-candidates.md`

---

## 판정: FAIL

이유: §4-2 항목 9(출처 추적성)에서 데스크 리서치로 메울 수 있는 결함 2개 발견. GEO 경쟁사 표(11-phase1-market-research.md)의 Otterly.ai 및 Profound 행에서 구체적 재무·트랙션 수치가 소스 이름만 명기되고 URL 없이 기재됨.

---

## R8 수정 확인 (3개 전부 확인됨)

| 결함 ID | 확인 위치 | 수정 상태 |
|---------|-----------|-----------|
| R8-1 | 11-phase1-market-research.md, 테마 J GEO "1인 빌더 판정" | ✅ PASS — "LLM Pulse, MVP May 2025 → mid-five-figure MRR <1년, [Indie Hackers, 2025](https://www.indiehackers.com/post/tech/growing-a-geo-tool-to-a-mid-five-figure-mrr-within-a-year-FkhE79ioFu4EpEpJOXsA)" URL 추가 확인 |
| R8-2 | 11-phase1-market-research.md, 테마 J GEO 반증 신호 3번 | ✅ PASS — "창업자 Benjamin Houy가 2025-11-03 서비스 종료" + [Search Engine Land URL](https://searchengineland.com/geo-startup-lorelight-shuts-down-464208) + [창업자 자체 포스트 URL](https://growwithless.com/shutting-down-lorelight/) 3개 모두 추가 확인 |
| R8-3 | 11-phase1-market-research.md, 테마 J GEO 경쟁사 표, Semrush 행 | ✅ PASS — "[semrush.com/pricing/ai/](https://www.semrush.com/pricing/ai/)" URL 추가 확인 |

---

## §4-2 전항목 점검 결과

### 1. 목적 달성도 — 달성 ✅

Exploding Topics Pro 4개 레이어(스타트업·Trends DB·리포트·메타 트렌드) 전부 커버, 18개 테마 100개+ 후보 수집. Phase 2 deep-dive 기반 확보. 목적 달성.

### 2. 근거 최신성 — 충족 ✅

ET 라이브 데이터 2026-06-30, 리포트 2주 이내(2026-06-16, 23), 시장 조사 B1~B9 동일일. "날짜 미상, 최신 추정" 표기 의무는 Mordor/GVR/DataIntelo 잠금 페이지 항목에 대해 준수. 12개월 초과 여부 미검증 항목도 명시됨.

### 3. 표본 적합성 — 달성 ✅

Phase 1은 시장 수요 스캔 목적. ET Pro 소프트웨어·AI·테크 카테고리 필터가 ICP(풀스택+LLM 인디 해커)에 적합. "초기 추정" 면책 사항 롱리스트 상단에 명기됨.

### 4. 표본 크기 — 달성 ✅

Phase 1 시장 스캔에서 "독립 on-ICP DP 5개 이상" 기준은 고객 리서치 기준이며, 이 산출물은 수요 스캔. 각 최종 판정에 복수 경쟁사·반증 신호·시장 수치 동원됨.

### 5. 데이터 독립성 — 달성 ✅

동일 출처 반복 인용은 가격·트랙션 확인 목적이며, ICP 발언 중복 계산 아님. ET 데이터 4개 독립 레이어에서 교차 확인됨.

### 6. 시장 규모 — 충족 ✅

Solo-builder fit High/Very High 후보 전원에 시장 규모 수치 확인:
- 테마 A/F/Q/R: 헤더 테이블 URL 포함
- AEO: "독립 보고서 없음" 명기
- Programmatic SEO: B8 URL 포함
- B5~B9 전 후보: URL 포함 표 제공

### 7. 경쟁사 깊이 — 부분 충족 (결함 R9-1·R9-2 참조)

High/Very High 후보 전원 경쟁사 가격 확인됨. 단, GEO 경쟁사 표에서 Otterly.ai와 Profound의 트랙션·펀딩 수치에 URL 없음(아래 §9에 기술).

### 8. 확증편향/반대신호 — 충족 ✅

전 항목 반증 신호 섹션 포함. 초기 "Very High" 판정 후보(TikTok 분석 → 레드오션, TTS SaaS → 비추천, AI Presentation → 비추천 등)가 심층 조사 후 하향됨. 확증편향 억제 실질 작동 확인.

### 9. 출처 추적성 — **결함 발견** → FAIL 사유

**R9-1: Otterly.ai 트랙션 수치 URL 없음**
- 위치: `11-phase1-market-research.md`, 테마 J GEO 경쟁사 가격 표, Otterly.ai 행
- 문제: "Est. ARR ~$770K, 밸류에이션 $2.3M, Bootstrapped 7명 (GetLatka 2025)" — GetLatka 2025를 출처로 명기했으나 URL 없음
- 교차 확인: `market-research/b1-geo-tiktok.md`에는 Otterly.ai 가격 URL(otterly.ai/pricing)만 존재하며 ARR·밸류에이션 데이터 자체가 없음. 즉 b1에도 URL이 없어 문서 내 어디에도 이 수치에 대한 URL이 없음
- 영향: Otterly.ai $770K ARR이 GEO 인디 진입 타당성(수익화 가능한 소형 플레이어 존재)을 뒷받침하는 수치. 틀릴 경우 인디 진입 가능성 판단에 영향
- 해결: "site:getlatka.com otterly" 또는 Otterly.ai 공개 인터뷰/블로그에서 ARR·밸류에이션 원출처 URL 확보

**R9-2: Profound 펀딩·트랙션 수치 URL 없음**
- 위치: `11-phase1-market-research.md`, 테마 J GEO 경쟁사 가격 표, Profound 행
- 문제: "**$6.8M ARR, 700+ 엔터프라이즈 고객**, $35M Series B (2025.08), 2026.02 유니콘 달성 (GetLatka/TechCrunch 2025-26)" — GetLatka·TechCrunch를 출처로 명기했으나 URL 없음
- 교차 확인: `market-research/b1-geo-tiktok.md`에는 Profound 가격($99/월~$2,000+/월, cloro.dev)만 있고 ARR·Series B·유니콘 달성 데이터는 없음. 문서 내 어디에도 이 수치에 대한 URL 없음
- 영향: Profound의 "$6.8M ARR, $35M Series B, 유니콘 달성"은 GEO 시장에서 "심각한 경쟁 위협" 판정의 핵심 근거. 수치가 틀리거나 과장됐다면 경쟁 강도 평가 자체가 흔들림. 특히 "$35M Series B로 유니콘($1B 밸류) 달성"은 회계적으로 비상식적이어서 수치 오류 가능성 있음 — URL로 원문 확인이 더욱 필요
- 해결: TechCrunch "Profound $35M" 검색, GetLatka Profound 페이지 URL, 또는 Profound 공식 블로그에서 Series B·ARR·고객 수 URL 확보

### 10. 갭 명시 — 충족 ✅

11-phase1-market-research.md 섹션 3·4에 비가역 갭(WTP 실측, 트리거 이벤트, 전환율) 명시. HR·Cybersecurity Type 필터 미적용, ET Trending Products 미수집도 솔직히 기재.

---

## 신규 결함 외 주목 사항 (보조 — 판정에 영향 없음)

**보조 주의사항 (R9-3): 반증 신호 3번 "브랜드 89%" URL 누락**
- 위치: `11-phase1-market-research.md`, 테마 J GEO 반증 신호 3번
- 내용: "브랜드 89%가 AI에서 이미 언급되지만 추적자 14%" — 해당 단락에 URL 없음
- 경감 사유: 동 문서 §4-2-6 시장 규모 섹션에서 동일 출처(cloro.dev URL)를 "14%" 수치와 함께 명기. 즉 89%와 14%의 출처(cloro.dev)가 동 문서 내 다른 섹션에서 추적 가능. R9-1·R9-2와 달리 문서 내 교차 추적이 되므로 별도 FAIL 트리거로 간주하지 않음
- 권장: 반증 신호 3번 단락에 동일 cloro.dev URL을 추가하면 완전한 인라인 추적성 확보

---

## R9 수정 지시

아래 2개 항목을 데스크 리서치로 해소한 후 Round 10 검증을 요청하라.

| 결함 ID | 대상 파일·위치 | 수정 내용 |
|---------|---------------|---------|
| R9-1 | `11-phase1-market-research.md`, 테마 J GEO 경쟁사 표, Otterly.ai 행 | "Est. ARR ~$770K, 밸류에이션 $2.3M, Bootstrapped 7명 (GetLatka 2025)" → GetLatka 또는 공개 인터뷰·블로그에서 URL 확보 후 추가. 확보 불가 시 수치 삭제 또는 "출처 URL 미확인, 수치 참고 불가" 표기 |
| R9-2 | `11-phase1-market-research.md`, 테마 J GEO 경쟁사 표, Profound 행 | "$6.8M ARR, 700+ 엔터프라이즈 고객, $35M Series B (2025.08), 2026.02 유니콘 달성 (GetLatka/TechCrunch 2025-26)" → TechCrunch 기사 URL + GetLatka Profound 페이지 URL 확보 후 추가. 유니콘 주장은 원문 확인 후 오류 시 정정. 확보 불가 시 수치 삭제 또는 "출처 URL 미확인" 표기 |

---

## 전체 품질 평가 (참고 — 판정에 영향 없음)

8라운드 이상의 반복 보강으로 전반적 품질이 높다. §4-2-1~8, 10은 완전히 충족됐다. 잔여 결함은 GEO 섹션 경쟁사 표 한 곳에 집중돼 있으며 구체적으로 Otterly.ai와 Profound 2개 행의 URL 2개 누락이다. 수정 범위가 좁고 웹 검색으로 빠르게 해소 가능하다.
