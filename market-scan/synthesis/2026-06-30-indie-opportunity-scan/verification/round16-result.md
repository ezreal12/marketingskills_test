# Round 16 검증 결과 — 2026-06-30

**에이전트**: 독립 general-purpose 에이전트 (Round 16, fork 아님)
**판정**: FAIL
**F-15 보강 확인**: F-15-1~F-15-7 전원 ✅ 해소 확인
**신규 결함**: 1개 (Minor)

---

## F-15 수정 완료 확인 (Round 15 → Round 16)

| 결함 ID | 내용 | 확인 결과 |
|---------|------|---------|
| F-15-1 (Critical) | Kalodata 가격 $49.99~$349.99/월 + simptok.com URL | ✅ 해소 — Line 71: "$49.99~$349.99/월 ([Simptok.com 대화형 가격표, 2026-06-30](https://simptok.com/...))" b1 백업 수치($49.99/$99.99/$349.99)와 일치 |
| F-15-2 (Significant) | Fastmoss 출처 URL simptok.com으로 교체 | ✅ 해소 — Line 72: "([Simptok.com 대화형 가격표, 2026-06-30](https://simptok.com/...))" fastmoss.com/pricing 잔재 없음 |
| F-15-3 (Significant) | "월 15개 신규 플랫폼 출시" ⚠️ 출처 미확인 태그 | ✅ 해소 — Line 219: "월 15개 신규 플랫폼 출시 ⚠️ 출처 미확인" |
| F-15-4 (Minor) | Cognitive Market Research·Intel Market Research 날짜 미상 표기 | ✅ 해소 — Line 256: "([Cognitive Market Research, 날짜 미상](...))"; Line 260: "([Intel Market Research, 날짜 미상](...))" |
| F-15-5 (Minor) | Notion AI $20/user/월 + URL 추가, $10 잔재 제거 | ✅ 해소 — Line 268: "Notion AI Business $20/user/월 ([eesel.ai, 2025](...)) ※$10 구 add-on은 2025-05 이후 폐지됨"; Line 285도 동일 수치·URL |
| F-15-6 (Minor) | Kickresume URL kickresume.com/en/pricing/ 로 교체 | ✅ 해소 — Line 270: "([Kickresume 공식](https://www.kickresume.com/en/pricing/))" checkthat.ai/brands/aiapply 제거됨 |
| F-15-7 (Minor) | Line 258 Relevance AI 시장 규모 "미확인" → $7.63B/$7.84B | ✅ 해소 — Line 258: "$7.63B(2025) ([Grand View Research](...)) / $7.84B(2025) ([MarketsandMarkets](...)), CAGR 46.3~49.6%"; "독립 $규모 미확인" 표현 없음 |

---

## §4-2 전항목 점검 결과

### 항목 1: 목적 달성도 — ✅ 달성

하위 목표 분해:

| 하위 목표 | 판정 |
|----------|------|
| Longlist 100+개 항목에서 Solo-builder fit Very High/High 후보 필터링 | ✅ 달성 |
| 핵심 6개 테마(J/G/C/K/I-K/L) 전원 §4-2-6·7·8 충족 | ✅ 달성 |
| Phase 2 deep-dive 우선 후보 선정 (B4) | ✅ 달성 |
| 나머지 High-fit 후보 전원(B5~B9, 24개+) §4-2-6·7·8 충족 | ✅ 달성 |
| 1인 빌더 판단 포함 (추천/비추천/조건부) | ✅ 달성 |
| 결제 의향 데스크 검증 (직접 WTP 측정 제외) | ⚠️ 부분 달성 (경쟁사 가격으로 간접 추론, 직접 WTP는 비가역 갭으로 명시됨) |

---

### 항목 2: 근거 최신성 — ❌ FAIL (신규 결함 NF-1)

- 대부분 2025~2026 출처 ✅
- 날짜 미상 소스: Mordor Intelligence·Grand View·DataIntelo 등 — "(날짜 미상, 최신 추정)" 표기됨 ✅
- **NF-1 (신규 결함)**: Line 218 ProjectDiscovery 항목 — "$25M Series A ([TechCrunch, 2023-08-17](https://techcrunch.com/2023/08/17/...))"
  - 2023-08-17은 오늘(2026-06-30) 기준 34개월 전 → 12개월 초과
  - CLAUDE.md 규칙 3: "12개월 초과 → '오래됨' 표시 + 내용이 여전히 유효한지 별도 확인"
  - 주 문서에 "(오래됨)" 태그 없음
  - b4 백업에 "RSAC 2025 Innovation Sandbox 수상", "'Rising in Cyber 2026' 선정" 언급이 있으나 URL 없음 → "내용이 여전히 유효한지 별도 확인" 미실시
  - 후속 투자 라운드 유무(2023-08 이후) 미확인
  - 데스크 리서치(웹 검색)로 해소 가능

---

### 항목 3: 표본 적합성 — ✅ 충족

Phase 1 목적(시장 기회 스캔)에 적합한 데이터 소스 구성:
- 시장 규모: 다수 독립 리서치 기관(Mordor, GVR, MarketsandMarkets 등)
- 경쟁사 가격: 공식 가격 페이지 직접 확인 중심
- 트랙션: 투자 언론(TechCrunch, PR Newswire), 수익 추적(GetLatka, Sacra)

---

### 항목 4: 표본 크기 — ✅ 충족

- 테마당 최소 2개 이상 시장 규모 출처
- 후보당 최소 3개 이상 경쟁사 분석
- Phase 2 후보 6개 + B5~B9 그룹 총 24개+ 후보 전원 커버

---

### 항목 5: 데이터 독립성 — ✅ 충족

- Kalodata·Fastmoss 가격: simptok.com 단일 소스이나, Shoplus는 공식 사이트로 교차 확인됨
- 시장 규모: 기관별 복수 출처 병기
- 경쟁사 가격: 개별 공식 사이트 or 검증된 제3자 출처

---

### 항목 6: 시장 규모 — ✅ 충족

전 후보(30개 이상)에 URL 포함 시장 규모 수치 존재. 편차가 큰 경우 복수 기관 수치 병기 및 "세그먼트 정의 차이" 주의사항 명시. B8의 Browserbase/FastGPT/Composio는 "테마 A 레벨 시장 규모 기존 존재"로 참조 처리 — 주 문서 앞부분 테마 A 시장 규모($6.41B)와 연동됨.

---

### 항목 7: 경쟁사 깊이 — ✅ 충족 (관찰 사항 1건)

- 핵심 6개 테마: 가격 + ARR/투자/사용자 트랙션 확인 ✅
- B4~B9 그룹: 가격 + 투자/트랙션 확인 ✅
- **관찰(미달 아님)**: Line 260 딥페이크 탐지 API 경쟁사(Sightengine/Reality Defender/Hive) — 인라인 URL 없음. 단, b6 백업 파일에 소스 명시됨("Realeyes 딥페이크 탐지 API 비교", "CheckThat Sightengine pricing", "Hive AI Pricing"). 주 문서가 "> 백업: market-research/b6-group2.md"로 추적 경로 제공하므로 §4-2 항목 9(추적성) 충족 범위 내.

---

### 항목 8: 확증편향 / 반대신호 — ✅ 충족

- 각 테마/후보별 반증 신호 2~5개 포함
- 비추천 결론이 다수(24개+) — 확증편향 없음
- 폐업 사례(PlayHT, Lorelight), Google Core Update로 인한 pSEO 타격, ATS 감지 역풍 등 구체적 반증 사례 적극 수집
- 딥페이크 탐지 API: 유일하게 ✅ 추천이나 "Cross-domain 일반화 실패", "AWS Rekognition 내장 가속" 등 반증 신호 명시됨

---

### 항목 9: 출처 추적성 — ✅ 충족 (F-15 전원 해소)

- F-15-1~F-15-7 전원 수정 완료
- 주요 수치 모두 인라인 URL 보유
- 미확인 수치: ⚠️ 태그 및 "출처 미확인" 명시

---

### 항목 10: 갭 명시 — ✅ 충족

§3. "1차 조사로만 해결 가능한 비가역 갭"에 다음이 명시됨:
- WTP 실측 (GEO 툴 B2B 구매 의향)
- B2B 트리거 이벤트
- 경쟁사 무료→유료 전환율

§4. "기타 명시 갭":
- HR·Cybersecurity 비브랜드 재스크랩 필요성
- ET Trending Products 섹션 미수집 이유

---

## 신규 결함 상세

### NF-1 (Minor) — ProjectDiscovery 2023 출처 "오래됨" 표기 누락 (§4-2 항목 2, Rule 3)

**위치**: Line 218 (B4 요약 테이블 Projectdiscovery 행)

**현재 표기**:
```
$25M Series A ([TechCrunch, 2023-08-17](https://techcrunch.com/2023/08/17/projectdiscovery-raises-25m-to-launch-a-cloud-version-of-its-threat-scanning-platform/))
```

**문제**:
- 2023-08-17은 검증 기준일(2026-06-30) 기준 34개월 전 → 12개월 초과
- CLAUDE.md 규칙 3 명시: "12개월 초과 → '오래됨' 표시 + 내용이 여전히 유효한지 별도 확인"
- 주 문서에 "(오래됨)" 태그가 없음
- b4 백업에 "RSAC 2025 Innovation Sandbox 수상", "'Rising in Cyber 2026' 선정" 언급이 있으나 이를 뒷받침하는 URL이 없어 "내용이 여전히 유효한지 별도 확인" 요건 미충족
- 2023-08 이후 ProjectDiscovery의 후속 투자 라운드 유무 미조사

**왜 "데스크 리서치로 메울 수 있는데 안 메운 결함"인가**:
- 웹 검색("ProjectDiscovery funding 2024 2025 Series B")으로 후속 투자 유무를 즉시 확인 가능
- "오래됨" 태그 자체는 텍스트 편집으로 즉시 추가 가능

**수정 방법**:
1. `([TechCrunch, 2023-08-17](URL))` → `([TechCrunch, 2023-08-17, 오래됨](URL))` 로 태그 추가
2. 웹 검색으로 2023-08 이후 ProjectDiscovery 투자·현황 확인; 신규 라운드 있으면 최신 출처로 교체 또는 병기
3. "RSAC 2025 Innovation Sandbox 수상" 및 "'Rising in Cyber 2026' 선정" 항목의 출처 URL 확인 및 추가 (b4 백업에는 있으나 URL 미포함)

**비고**: ProjectDiscovery 결론(❌ 비추천)은 2023 투자 금액이 아닌 "EASM 시장 엔터프라이즈 전용 구조 + ProjectDiscovery 자체 SaaS 전환 완료"에 근거하므로, 결론 자체는 흔들리지 않음. 그러나 Rule 3 위반이 FAIL 사유로 충분함.

---

## 판정: FAIL

**FAIL 사유**: §4-2 항목 2(근거 최신성) — NF-1: ProjectDiscovery $25M Series A TechCrunch 2023-08-17 출처에 "오래됨" 태그 없음. CLAUDE.md 규칙 3 위반. 데스크 리서치로 해소 가능.

### 수정 조치

| 우선순위 | 결함 ID | 조치 |
|---------|---------|------|
| P1 | NF-1 | Line 218 TechCrunch 2023-08-17 인용에 "(오래됨, 34개월)" 태그 추가. 웹 검색으로 후속 투자 유무 확인 후 최신 정보 반영 또는 "내용 유효성 확인: [여부]" 주석 추가 |

---

## 감사 추적

| 라운드 | 판정 | 해소 결함 | 잔존 결함 | 비고 |
|--------|------|----------|----------|------|
| R14 | FAIL | — | 23개 | A~D 그룹 |
| R15 | FAIL | 16개 (A-1~A-12, B-1~B-4, C-10, D-1~D-7) | 7개 (F-15-1~F-15-7) | |
| R16 (본 라운드) | FAIL | 7개 (F-15-1~F-15-7) | 1개 (NF-1) | 신규 발견: ProjectDiscovery 2023 출처 "오래됨" 미표기 |
