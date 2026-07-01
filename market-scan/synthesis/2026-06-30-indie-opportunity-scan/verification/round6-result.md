# Round 6 적대적 검증 결과

- 검증자: 적대적 검증 에이전트 (general-purpose, fresh instance — fork 금지 준수)
- 검증일: 2026-06-30
- 기본값: FAIL. 결함 없음을 입증해야만 PASS.

---

## 판정: FAIL

결함 3개 발견. 2개는 §4-2 항목 6(시장 규모) 위반, 1개는 §4-2 항목 9(출처 추적성) 위반. 모두 데스크 리서치·문서 수정으로 해소 가능한 갭이므로 FAIL.

---

## 검토 선결 작업 — Round 5 반영 9개 항목 확인

라운드 5에서 요구된 9개 항목의 11-phase1-market-research.md 반영 여부:

| 항목 | B파일 | 반영 여부 |
|------|-------|----------|
| AI Admin Assistant | B8 | ✅ 반영됨 (B8 섹션, ⚠️ 조건부) |
| Browserbase | B8 | ✅ 반영됨 (B8 섹션, ❌ 비추천) |
| FastGPT | B8 | ✅ 반영됨 (B8 섹션, ❌ 비추천) |
| Composio | B8 | ✅ 반영됨 (B8 섹션, ❌ 비추천) |
| pSEO | B8 | ✅ 반영됨 (B8 섹션, ⚠️ 조건부) |
| Zeffy 경쟁사 가격 | B9 | ✅ 가격 반영됨 (Givebutter, Aplos). 단 시장 규모 미확인 — 별도 결함 |
| Relevance AI 시장 규모 | B9 | ✅ 반영됨 ($7.63B GVR, $7.84B M&M) |
| Kea AI 독립 출처 교체 | B9 | ⚠️ B9에서 교체 제안됐으나 B5 원본 테이블이 여전히 구 데이터를 게재 중 — 별도 결함 |
| Tonic AI | B9 | ✅ 반영됨 (❌ 비추천, $450~765M) |

---

## §4-2 항목별 점검 결과

### 항목 1 — 목적 달성도

**달성**: 16개 테마, 42개 Solo-builder fit High 이상 후보 수집. Exploding Topics Pro 데이터 기반 long-list 구성 목적 달성.

### 항목 2 — 근거 최신성

대체로 충족. ET 데이터는 2026-06-30 라이브 수집. Mordor/DataIntelo 등 일부 출처는 "날짜 미상"으로 표기됨 — 문서에서 투명하게 인정됨. 규칙 3 기준 적합.

### 항목 3 — 표본 적합성

Phase 1 opportunity scan의 성격상 표본 = ET 검색 트렌드 데이터 + 시장 보고서 + 경쟁사 데이터. B2B/SaaS 구매자 1차 인터뷰 없음 — 이는 §3 1차 조사로만 해결 가능한 비가역 갭으로 문서에 명시됨(갭 요약 §3). 적절히 관리됨.

### 항목 4 — 표본 크기

시장 규모는 복수의 독립 리서치 기관(GVR, M&M, Mordor, Precedence 등) 수치를 교차 인용. 각 후보별 경쟁사 3개 이상 확인. 이 Phase의 성격에 부합.

### 항목 5 — 데이터 독립성

복수 기관 수치 교차 확인. 사이버보안, 합성 데이터, AI 에이전트 시장 등에서 복수 출처 제시. 결함 없음.

### 항목 6 — 시장 규모 ❌ (FAIL 사유 1·2)

Solo-builder fit High 이상 후보 42개 전수 확인 결과, 2개에서 독립 출처 URL이 없는 시장 규모 결함 발견:

**결함 R6-1: Zeffy (Theme O, High niche)**
- 11-phase1-market-research.md B9 섹션: "비영리 기술 시장 (독립 수치 미확인, 규모 소형 세그먼트로 추정)" — $규모 수치 및 URL 모두 없음
- longlist에 제공된 "US giving $590B/yr", "1.9M nonprofits"는 총 자선 기부 규모이지 비영리 소프트웨어/기술 시장 $규모가 아님
- 고객 수(1.9M nonprofits)는 확인됐으나 §4-2 항목 6이 요구하는 시장 $규모(software segment)는 미확인
- 데스크 리서치로 채울 수 있는 갭: Grand View Research, IBISWorld, MarketsandMarkets 등에 비영리 소프트웨어 시장 보고서 존재
- → **FAIL 사유**

**결함 R6-2: Crisp.chat (Theme I, High)**
- b6-group2.md 원본: "정확한 독립 $규모 수치 미확인 (⚠️ 날짜 미상). 글로벌 고객 지원 소프트웨어 시장 $11B+ (2024, 출처 미상)"
- 11-phase1-market-research.md B6 섹션 (합성): "라이브 챗 시장 성숙·포화" — 수치도 URL도 없음
- "$11B+" 수치는 출처 미상(URL 없음) → §4-2 항목 9 출처 추적성도 위반
- B5에서 다루는 "AI customer service" 챗봇 시장 ($9.6B GVR)이 인접 시장이지만 Crisp.chat 행에서 이 수치를 참조하지 않으며, 라이브 챗 ≠ 챗봇 시장으로 직접 대체 불가
- 데스크 리서치로 채울 수 있는 갭: 라이브 챗 시장 규모는 공개 리서치 기관에서 확인 가능 (예: Grand View Research Live Chat Software Market)
- → **FAIL 사유**

### 항목 7 — 경쟁사 깊이

Solo-builder fit High 이상 42개 후보 전수 확인. 가격(또는 무료 여부) 확인됨:
- Zeffy: Givebutter 무료(팁 모델), Aplos $79~$229 ✅
- Crisp.chat: Tawk.to 무료, Tidio $29~79, Crisp €45, Intercom $29+ ✅
- 기타 후보: B4~B9에서 확인됨
전반적으로 충족.

### 항목 8 — 확증편향 / 반대신호

Solo-builder fit High 이상 후보 대부분에서 반증 신호 명시. Zeffy, Crisp.chat도 반증 신호 존재(Givebutter 무료 선점, Tawk.to 무료, 시장 포화). 결함 없음.

### 항목 9 — 출처 추적성 ❌ (FAIL 사유 3)

**결함 R6-3: Kea AI 데이터 불일치 (§4-2 항목 9)**

11-phase1-market-research.md 내에 Kea AI에 대해 상충하는 두 개의 항목이 존재:

| 위치 | 시장 규모 출처 | 판정 |
|------|--------------|------|
| B5 섹션 (행 237~298) | kea.ai 자체 블로그 "$10B→$49B" | ❌ 비추천 |
| B9 섹션 (행 293~297) | Market.us $915M→$12B / GVR $2.54B→$35.24B (독립 출처) | ⚠️ 소형 레스토랑 특화만 |

- B9에서 자사 블로그 출처를 "삭제" 표시하고 독립 출처로 교체를 제안했으나, B5 테이블 자체는 수정되지 않음
- 동일 합성 문서에서 같은 후보에 대해: (a) 무효 출처와 유효 출처가 공존, (b) 비추천과 조건부 두 가지 판정이 공존
- 문서를 읽는 사람이 어느 판정이 최종인지 불명확 — §4-2 항목 9 출처 추적성 위반
- 해소 방법: B5 테이블의 Kea AI 행을 B9 수치로 대체 업데이트하고 B5의 구 데이터를 제거 (또는 B5에 "→ B9로 교체됨" 주석 추가)
- 데스크 리서치가 아닌 문서 편집으로 해소 가능한 갭 → **FAIL 사유**

### 항목 10 — 갭 명시

11-phase1-market-research.md 갭 요약 섹션에서 3개 비가역 갭(WTP 실측, B2B 트리거 이벤트, 실제 전환율) 및 2개 추가 갭(HR/Cyber Type 필터, ET Trending Products)이 솔직히 명시됨. 결함 없음.

---

## 이전 라운드 반영 확인 (특별 집중 사항)

Kea AI 독립 출처 교체가 B9에서 제안됐으나 B5 원본이 업데이트되지 않아 결함으로 남음 (R6-3).

나머지 8개 항목은 모두 11-phase1-market-research.md에 반영됨.

---

## 결함 목록 (FAIL)

| 번호 | 후보 | 위반 항목 | 결함 내용 | 해소 방법 |
|------|------|----------|----------|----------|
| R6-1 | Zeffy (Theme O, High niche) | §4-2 항목 6: 시장 규모 | 비영리 소프트웨어 시장 $ 규모 수치 없음, URL 없음. "독립 수치 미확인"으로 명시됨 | 비영리 소프트웨어 시장 규모 독립 출처(GVR, IBISWorld 등) WebSearch 후 수치+URL 추가 |
| R6-2 | Crisp.chat (Theme I, High) | §4-2 항목 6: 시장 규모 + 항목 9: 출처 추적성 | 라이브 챗 시장 $규모 수치 없음, URL 없음. b6 원본에 "$11B+(출처 미상)"으로만 기재 | 라이브 챗 소프트웨어 시장 독립 출처(Grand View Research 등) WebSearch 후 수치+URL 추가 |
| R6-3 | Kea AI (Theme C+R 복합) | §4-2 항목 9: 출처 추적성 | B5 테이블이 구 자사 블로그 출처($10B→$49B, ❌ 비추천)를 여전히 게재. B9에서 교체됐으나 B5 미수정으로 동일 문서 내 판정 충돌 | 11-phase1-market-research.md B5 섹션 Kea AI 행을 B9 독립 수치로 대체하거나 "→ B9 섹션으로 교체됨" 명시 |

---

## 메모 — Solo-builder fit High/Very High 전수 점검 결과

42개 후보 전수 확인:
- Very High (6개): TTSMaker, Kalodata, Tavily, Fastmoss, GEO, Topmate → 모두 커버됨
- High (36개): 전수 확인, R6-1(Zeffy)·R6-2(Crisp.chat) 2개 결함 발견, 나머지 34개 커버됨

Reworkd (Theme L "High (theme)" 표기)는 "(theme)" 한정사가 붙어 있어 테마 검증 신호로 분류됨. Browserbase·Tavily 동일 niche 커버로 간주.

---

*검증 완료: 2026-06-30. 판정: FAIL. 결함 3개(R6-1, R6-2, R6-3).*
