# NDT 경쟁사 분석 종합 요약
**생성일**: 2026-06-28  
**분석 범위**: 4개 경쟁사 (FloodlightSoft, weld-done.io, NDT Vault, Loggitt)  
**리서치 방법**: WebSearch + WebFetch (각 에이전트 독립 실행, 병렬)

---

## 0. 타깃 시장 규모 (Phase 1 §8-1 인용)

| 수치 | 출처 | 날짜 | 신뢰도 |
|---|---|---|---|
| 미국 NDT 종사자 67,300–89,800명 | BLS O*NET (onetonline.org/link/summary/17-3029.01) | 2024 | 최신 |
| 독립 계약자 추산 ~6,730–8,980명 (~10%) | txndt.com 기반 추산 | 2020 (오래됨) | 낮음 — 현 비율 불명 |
| NDT 소프트웨어 시장 CAGR 11.71% | Mordor Intelligence | 2025 | 최신 |
| 전체 NDT 검사 시장 $14.99B–$22.86B | MarketsandMarkets / Mordor | 2025 | 최신 |

**경쟁사 분석 맥락**: 잠재 TAM은 미국 독립 계약자 6,700–9,000명. 이 중 일부만 소프트웨어 구매 의향이 있더라도 $10–$49/월 × 1,000명 = $120K–$588K ARR 규모의 니치 시장.

---

## 1. 경쟁 지형 개요

NDT 현장 보고서 자동화 시장에는 크게 두 개의 하위 시장이 존재한다:

**A. B2B 팀용 플랫폼 (팀 단위 구독, $250+/월)**
- FloodlightSoft가 유일한 검증된 업체
- 견적-파견-현장-보고-청구까지 전 워크플로를 커버하는 ERP형 제품
- 최소 5명 이상 인원·연간 계약 구조로 독립 기술자 구조적 배제

**B. 모바일 앱 (무료 또는 저가, 개인용)**
- NDT Vault (Edison Botor, 사이드 프로젝트), Loggitt (SMG NDT, 장비회사 부업)
- 둘 다 iOS 전용, 무료, AI 없음, ATEX 없음, 리뷰 0건
- 가장 유사한 제품이지만 실질적 트랙션 없음

**C. 스타트업 (pre-revenue, AI 표방)**
- weld-done.io — App Store 미등록, "Book a Demo"만 있음, 파일럿 1곳
- 아직 배포 단계 아님 — 솔로 기술자 셀프서브 불가

**핵심 발견**: 1인 NDT 독립 기술자가 $0–$49/월에 구독할 수 있는, 검증된 크로스플랫폼 AI 제품은 2026-06-28 기준 **존재하지 않음**.

---

## 2. 경쟁사 비교 테이블

| 항목 | FloodlightSoft | weld-done.io | NDT Vault | Loggitt | **우리 제품 목표** |
|---|---|---|---|---|---|
| **설립** | 2018 | ~2024 | 2026 | 2025 | 개발 중 |
| **플랫폼** | iOS + Android + Web | 미공개 (앱 없음) | iOS 전용 | iOS 전용 | iOS + Android |
| **가격** | $250–$1,500/월 (연간) | 비공개 (Demo 전용) | 무료 | 무료 | $10–$49/월 |
| **솔로 플랜** | ❌ 없음 | ❌ 없음 | ✅ (무료) | ✅ (무료) | ✅ 핵심 타깃 |
| **AI 기능** | ❌ 없음 (확인됨) | ✅ 표방 (클라우드 추정) | ❌ 없음 | ❌ 없음 | ✅ **온디바이스** |
| **오프라인** | ✅ (확인됨) | ✅ 표방 (실제 불명) | ✅ (확인됨) | ⚠️ 불명확 | ✅ 설계 원칙 |
| **ATEX** | ❌ 언급 없음 | ❌ 언급 없음 | ❌ 언급 없음 | ❌ 언급 없음 | ✅ **유일** |
| **NDT 방법 수** | 6종 (UT/RT/MT/PT/VT/ET) | 미공개 | 6종 (MT/PT/PA/UT×2/VT) | 미공개 | 6종+ |
| **App Store 존재** | ✅ iOS+Android (0 리뷰) | ❌ 없음 | ✅ iOS (0 리뷰) | ✅ iOS (0 리뷰) | 출시 예정 |
| **외부 리뷰 수** | 0 (7년, 100+ 고객) | 0 | 0 | 0 | — |
| **고객 수** | 100+ (자체 주장) | 1 파일럿 | 미상 | 미상 | — |
| **펀딩** | 부트스트랩 | Antler 프리시드 (미확인) | 없음 | 내부 (SMG NDT) | — |
| **팀 규모** | ~10–20명 [추정] | 2–3명 | 1명 (사이드) | <10명 | 1인 |
| **US 타깃** | ✅ 미국 NC 소재 | ✅ SF 소재 | ✅ (추정) | ❌ UK 중심 | ✅ |
| **커뮤니티 존재감** | 극소 (174 LinkedIn) | 극소 (292 LinkedIn) | 없음 | 없음 | — |

---

## 3. 포지셔닝 맵

### 세그먼트 × 가격

```
              솔로/개인 (1인 기술자)
                      │
            NDT Vault │ Loggitt     ← 무료, iOS 전용, AI 없음, ATEX 없음
                      │
           [우리 제품] │              ← $10–$49/월, 크로스플랫폼, AI, ATEX
                      │
             weld-done.io (AI 표방, 팀 NDT shop, 비공개 가격)
                      │
              FloodlightSoft         ← $3,000+/년, 팀 5명+, AI 없음
                      │
              팀/기업 (B2B)
```

### 오프라인 AI × ATEX

```
                    ATEX 능력
              있음 ←──────────→ 없음
  온디바이스  │ [우리 제품]      NDT Vault
  AI         │                  Loggitt
  ──────────  │                  FloodlightSoft
  클라우드   │                  weld-done.io
  AI / 없음  │                  (클라우드 추정)
```

**결론**: "솔로 + 저가 + 온디바이스 AI + ATEX" 사분면에서 **경쟁자 없음**.

---

## 4. 경쟁사별 핵심 인텔리전스

### FloodlightSoft — 가장 확립된 업체, 다른 세그먼트

- **설립**: 2018, 부트스트랩, Cary NC
- **CEO**: Nasrin Azari (Mobile Reach 출신)
- **결정적 약점**: 최소 $3,000/년 (연간 계약) — 1인 기술자 구조적 배제
- **AI 부재 확인**: 24편의 NDE 4.0 팟캐스트 운영하지만 **자사 제품에 AI 기능 없음** (2026-06-28 사이트 전체 키워드 검색 확인)
- **고객사 전원 미검증**: Vale·National Inspection Services 등 9개 로고 월 고객사 중 독립 제3자 증거(보도자료·케이스스터디·외부 리뷰) 있는 곳 = **0개** (WebSearch 독립 확인, 2026-06-28). "100+ 고객" 주장도 외부 검증 불가. 7년 운영·0 외부 리뷰와 일관성 있는 패턴.
- **공존 가능성**: 솔로 기술자가 성장해 5인 팀이 되면 FloodlightSoft로 "졸업" 가능 — 적이기보다 파트너 가능

### weld-done.io — 기술 경쟁자 (배포 전)

- **팀**: Wilhelm Perdahl (CEO, 2024년 NDT 방사선 레벨2 직접 취득), Michael O'Brien (CCO)
- **HQ**: 샌프란시스코 (법인은 스웨덴)
- **결정적 약점**: **App Store 없음** = 셀프서브 불가. "Book a Demo"만 존재
- **타깃 불일치**: "NDT shops" 메시징 — 1인 기술자 명시 타깃 아님
- **ATEX 전무**: 폭발 위험 구역 언급 없음. AI 챗봇 오프라인 작동 여부 불명
- **Antler 펀딩**: Crunchbase·Antler 포트폴리오에서 확인 불가 — 미확인 상태
- **위협 조건**: App Store 출시 시 즉시 추적 필요

### NDT Vault — 가장 유사, 사이드 프로젝트

- **개발자**: Edison Botor — Bureau Veritas 출신 NDT 기술자, 현재 Tradovate 파생상품 트레이더
- **특징**: 2.5MB 경량, 다크 UI, 사진 자동 워터마킹, 6 NDT 방법, 오프라인 우선
- **iOS 전용 한계**: Android 사용자 + 혼합 팀 완전 배제
- **"무료" 역학**: 우리 $10–$49/월을 정당화할 차별 요소 필요 (ATEX, AI, 사업 지속성)
- **위협 수준**: 현재 낮음. 개발자 풀타임 전환 시 재평가 필요

### Loggitt (SMG NDT) — 장비회사 고객 유지 도구

- **모회사**: SMG NDT Ltd (영국, 설립 2015, Shane Gladman CEO, 마이크로 법인)
- **전략적 본질**: SaaS 제품 아님. NDT 장비 판매의 부록 앱 (보정 추적 기능 = 장비 판매 연계)
- **7개월 무업데이트**: v1.0 → v1.1 (2025-11-02) 이후 업데이트 없음
- **2026년 6월 기준**: BINDT NDT Apps, OneStopNDT Best NDT Software 2026 모두 미등재
- **가장 큰 리스크**: 대형 장비사(Olympus, Baker Hughes 등)가 이 모델 복제 시 무료 앱 범람 가능성

---

## 5. 전략적 핵심 발견 (5개)

### 발견 1: ATEX = 유일한 기술 해자, 모든 경쟁사 공백
모든 경쟁사(FloodlightSoft, weld-done.io, NDT Vault, Loggitt)가 ATEX 폭발 위험 구역 작동을 언급하지 않는다. NDT 작업 중 ATEX·밀폐공간 비율은 **저자 추산 30–38%** (O&G가 NDT 시장의 27%를 차지한다는 MarketsandMarkets 수치 기반 추산; 정밀 비율은 시설별 상이하며 데스크 리서치 소진 — 1차 조사 필요). ATEX 언급 부재 자체는 모든 경쟁사 사이트 직접 확인된 사실이며 경쟁 공백이다.

### 발견 2: 솔로 기술자 세그먼트 구조적 공백
- FloodlightSoft = $3,000/년 최소 → 구조적 배제
- weld-done.io = App Store 없음 → 셀프서브 불가
- NDT Vault/Loggitt = iOS 전용, AI 없음 → 기능 부족
- **결론**: 1인 NDT 기술자가 $10–$49/월에 구독 가능한 크로스플랫폼 AI 앱은 현재 없음.

### 발견 3: 시장 전체 App Store 리뷰 = 0
FloodlightSoft (7년, 100+ 고객), weld-done.io (리스팅 없음), NDT Vault (~2개월), Loggitt (7개월) — 모두 외부 리뷰 0. 시장 전체가 low brand awareness 상태. **초기 리뷰 30개로 카테고리 내 압도적 사회적 증명 가능**.

### 발견 4: "무료" 경쟁자들은 사업 지속성 리스크
- NDT Vault 개발자 = 풀타임 파생상품 트레이더
- Loggitt = 장비회사 부록 앱
- 둘 다 소프트웨어로 수익 창출 인센티브 없음
- "전문 팀이 운영하는 지속 가능한 제품" 메시징이 유효한 차별 포인트

### 발견 5: weld-done.io AI는 클라우드 기반 — ATEX 불가 추정
AI 챗봇 표방하지만 App Store 미등록 + "Book a Demo" 전용 + ATEX 언급 전무. AI 오프라인 작동 불명확. 우리의 온디바이스 LLM은 weld-done.io가 기술적으로 복제 어려운 차별점.

---

## 6. 시장 기회 요약

| 기회 | 근거 | 긴급도 |
|---|---|---|
| ATEX 구역 독점 포지셔닝 | 4개 경쟁사 모두 언급 없음 | 높음 — 즉시 메시징 확정 |
| App Store 첫 유의미한 리뷰 확보 | 시장 전체 0 리뷰 | 높음 — 첫 30개로 카테고리 리더십 |
| 솔로 기술자 전용 가격 선점 | $10–$49 vs 최소 $3,000/년 | 높음 — 구조적 공백 |
| Android + iOS 크로스플랫폼 | NDT Vault·Loggitt iOS 전용 | 중간 — 배포 시 즉시 차별화 |
| r/NDT + ndt.net 커뮤니티 선점 | 모든 경쟁사 커뮤니티 존재감 0 | 중간 — SEO·WOM 선점 기회 |
| 온디바이스 AI 경쟁자 전무 | 4개사 모두 없음 | 높음 — 핵심 기술 해자 |

---

## 7. 모니터링 항목 (위협 트리거)

| 이벤트 | 관련 경쟁사 | 영향 |
|---|---|---|
| App Store 출시 | weld-done.io | 위협 즉시 상승 |
| 펀딩 공식 발표 | weld-done.io | 마케팅 역량 급상승 |
| 솔로 플랜 출시 | FloodlightSoft | 직접 경쟁 시작 |
| 대형 장비사 무료 앱 번들 | Olympus/Baker Hughes 등 | 무료화 리스크 |
| 개발자 풀타임 전환 | NDT Vault | iOS 트랙션 급증 가능 |

---

## 8. 비가역 갭 (1차 리서치 필요)

| 갭 | 관련 경쟁사 | 확인 방법 |
|---|---|---|
| 실제 제품 형태 (네이티브 vs PWA) | weld-done.io | 데모 예약 |
| Antler 펀딩 금액·조건 | weld-done.io | Antler 직접 문의 |
| AI 챗봇 오프라인 작동 여부 | weld-done.io | 데모 또는 기술 문서 |
| 실제 ARR (추정: $300K–$1.8M) | FloodlightSoft | 내부자 또는 유료 데이터 |
| 솔로 플랜 계획 유무 | FloodlightSoft | 영업 대화 |
| 다운로드 수 (Sensor Tower 등 필요) | NDT Vault | 유료 ASO 툴 |
| 오프라인 실제 작동 여부 | Loggitt | 앱 직접 테스트 |
| NDT 방법별 전용 양식 존재 여부 | Loggitt | 앱 직접 테스트 |

---

## 9. 생성된 파일 목록

| 파일 | 내용 | 상태 |
|---|---|---|
| `competitor-profiles/floodlightsoft.md` | FloodlightSoft 심층 프로파일 | ✅ |
| `competitor-profiles/weld-done.md` | weld-done.io 심층 프로파일 | ✅ |
| `competitor-profiles/ndt-vault.md` | NDT Vault 심층 프로파일 | ✅ |
| `competitor-profiles/loggitt.md` | Loggitt (SMG NDT) 심층 프로파일 | ✅ |
| `competitor-profiles/_summary.md` | 이 파일 (종합 요약) | ✅ |
| `competitor-profiles/raw/*/2026-06-28/` | 각 경쟁사 원본 스크랩 데이터 | ✅ |

---

## 10. 적대적 검증 감사 추적

- **Round 1 시작**: 2026-06-28 — 4개 경쟁사 프로파일링 완료, 종합 요약 작성
- **검증 결과**: Round 1 결과 아래 섹션 참조 → **FAIL**

---

## 적대적 검증 Round 1 결과 (2026-06-28)

**판정**: **FAIL**

기본값은 FAIL이며, 데스크 리서치로 메울 수 있는 결함이 3개 확인됨. 아래 항목별 판정 및 결함 목록 참조.

---

### §4-2 항목별 판정

| 항목 | 판정 | 근거 요약 |
|---|---|---|
| 1. 목적 달성도 | PARTIAL | 4개 경쟁사 프로파일 + 6개 추가 앱 조사·제외 문서화 ✓. 단 eNDT(EXTENDE) 제외 근거가 ndt.net 스니펫 1건에 그침 — EXTENDE 공식 제품 페이지를 fetch하지 않아 "reference app"이라는 판단이 검증 안 됨. |
| 2. 근거 최신성 | PASS | 모든 주요 소스 2026-06-28 fetch. 오래된 소스(GrepBeat 2020, CEOCFO 2022)는 [STALE] 표기 후 현재 사실로 제시하지 않음. |
| 3. 표본 적합성 | PASS | 4개 모두 NDT 현장 보고 시장 내 실존 플레이어. Loggitt(UK 법인)은 미국 App Store 등재로 포함 타당. |
| 4. 표본 크기 | PASS | 4개 전체 프로파일 + 6개 조사·제외 문서화. 이 니치 시장에서 현존 경쟁사를 망라한 것으로 판단. |
| 5. 데이터 독립성 | FAIL | FloodlightSoft의 "100+ customers" 및 로고 월 고객사(Vale, National Inspection Services, Dynamic NDT 등 9개사)를 자사 홈페이지 이외의 어떤 독립 소스로도 확인하지 않음. 데스크 리서치로 가능한 확인(예: "Vale FloodlightSoft" 구글 검색, 각 고객사 홈페이지 확인)이 수행되지 않음. |
| 6. 시장 규모 | FAIL | _summary.md 전체에 미국 NDT 종사자 수, 독립 계약자 수, 시장 $규모 수치가 **전무**. Phase 1(2026-06-26-phase1-market-scan.md §8-1)에 이미 데이터 존재(미국 NDT 67K–90K명, 독립 계약자 ~8,980명 추산, 북미 시장 $5.16B)하나 경쟁사 분석 문서에 단 한 줄도 인용되지 않음. CLAUDE.md §4-2 항목 6: "수치 없이 '시장이 있다'만으로는 불충분" — 명백한 FAIL. |
| 7. 경쟁사 깊이 | PASS | 가격 불일치($60 vs $250) 해소 ✓, Antler 미확인 명시 ✓, App Store 부재 확인 ✓, 로그잇 Companies House 원본 확인 ✓, 4개사 ATEX 키워드 검색 수행 ✓. |
| 8. 확증편향 / 반대신호 | PARTIAL | Capterra "Freelancers" 태그 반증 ✓, weld-done.io 애니메이션 제로 상태 포착 ✓. 그러나 "ATEX 구역에서 기술자들이 그냥 종이를 쓴다"는 핵심 반대신호(Phase 1 r/nondestructivetesting u/No_Needleworker 발언에서 확인됨)가 경쟁사 분석 문서에 단 한 줄도 반영되지 않음. |
| 9. 출처 추적성 | FAIL | _summary.md §5 "발견 1"의 "NDT 작업의 30–38%가 이 구역이며 (Phase 1 확인)" — Phase 1 원문(§8-5)은 이를 "저자 추산(O&G 27% 시장점유율은 출처 있으나 ATEX 구역 비율은 시설별 상이 → 1차 조사 필요)"으로 명시. _summary.md는 추산을 "확인됨"으로 격상해 제시 — 신뢰도 오표기. |
| 10. 갭 명시 | PARTIAL | 비가역 갭 8개 문서화 ✓. 그러나 (a) 시장 규모는 갭이 아니라 Phase 1에서 이미 존재하는 데이터 — 채워야 할 결함; (b) eNDT 제외 근거가 불충분하다는 점이 갭 목록에 없음; (c) ATEX 30–38% 추산의 신뢰도 한계가 갭으로 명시되지 않음. |

---

### 결함 목록 (데스크 리서치로 해소 가능 — 이것이 FAIL 이유)

#### 결함 A — 시장 규모 수치 누락 (§4-2 항목 6) — 즉시 수정 가능

**주장**: _summary.md 전체를 통해 "솔로 기술자 세그먼트가 존재하며 공백이 있다"고 주장.

**문제**: 이 세그먼트가 몇 명이며 시장이 얼마짜리인지 단 하나의 수치도 없음. "시장이 있다"만으로는 CLAUDE.md §4-2 항목 6 기준 불충분.

**수정 방법**: Phase 1 market-scan §8-1의 데이터를 _summary.md에 인용:
- 미국 NDT 종사자: 67,300–89,800명 (BLS O*NET 2024; ASNT 2024)
- 독립 계약자 추산: ~8,980명 (~10%, txndt.com 2020 오래됨 — 불확실성 명시 필요)
- 북미 NDT 시장: $5.16B (2025) → $7.71B (2030) (MarketsandMarkets)
- 인디 SaaS 상한 추산: ~$646K–792K ARR (Phase 1 §8-1 계산식)

이 수치들은 이미 Phase 1에 있으므로 별도 조사 없이 인용·기재만 하면 해소됨.

---

#### 결함 B — ATEX 30–38% 추산을 "확인됨"으로 오표기 (§4-2 항목 9)

**주장**: _summary.md §5 "발견 1": "NDT 작업의 30–38%가 이 구역이며 (Phase 1 확인)"

**문제**: Phase 1 원문(§8-5)의 실제 표현은 "저자 추산 (O&G 27% 시장점유율은 출처 있음)" 이며, 동일 문서에 "30-38% 추산의 한계: … 데스크 리서치로 정밀 수치 불가 (1차 조사 필요)"라고 명시. "Phase 1 확인"이라는 표현은 외부 데이터로 검증된 것처럼 오해를 줌.

**수정 방법**: 해당 문장을 "NDT 작업 중 폰 제한 사이트 추산 30–38% (Phase 1 저자 추산 — O&G 27% 비중은 출처 있음, 나머지는 추산; 정밀화는 1차 조사 필요)"로 수정. 추산임을 명시하고 비가역 갭 목록에 "ATEX 비율 정밀화"를 추가.

---

#### 결함 C — FloodlightSoft 고객사 독립 검증 전무 (§4-2 항목 5)

**주장**: floodlightsoft.md: "Named Customers (from homepage logo wall)" — Vale, National Inspection Services, Dynamic NDT, CIS, R&D NDT, INDT, Integrity Inspection Services, XSI Corp (9개사).

**문제**: 이 9개 고객사명은 FloodlightSoft 자사 홈페이지 단일 소스에서만 취득. 어떤 독립 소스(각 고객사 공식 사이트, 링크드인 포스트, 보도자료, 구글 검색)에서도 교차 확인이 이루어지지 않음. Vale는 글로벌 공개 상장 광산회사(연간 리포트, 공급업체 프레스 릴리스 존재) — "Vale FloodlightSoft" 또는 "National Inspection Services FloodlightSoft" 웹 검색으로 적어도 한 건의 독립 언급 확인이 가능. 미수행.

**수정 방법**: 9개 고객사 중 최소 2–3개에 대해 "고객사명 + FloodlightSoft" 구글 검색 수행. 독립 언급 발견 시 인용·체크, 미발견 시 "독립 확인 불가, 홈페이지 자체 주장만 존재"로 명시.

---

### 비가역 갭 (1차 리서치 전용 — 아래 항목은 FAIL 사유가 아님)

| 갭 | 이유 |
|---|---|
| weld-done.io 실제 제품 형태 (네이티브 앱 vs PWA) | 데모 없이 기술적으로 확인 불가 |
| FloodlightSoft 실 ARR / 고객 tier 분포 | 비공개 재무 데이터 |
| FloodlightSoft 솔로 플랜 로드맵 | 영업 대화 필요 |
| NDT Vault 다운로드 수 | 유료 ASO 툴(Sensor Tower 등) 필요 |
| weld-done.io AI 챗봇 오프라인 작동 여부 | 데모 또는 기술 문서 필요 |
| Antler 펀딩 확인 | Antler 직접 문의 필요 |
| ATEX 구역 비율 정밀화 | 현장 안전담당자 인터뷰 필요 (설비별 상이) |
| 독립 NDT 계약자 현재 비율 | txndt.com 2020년 10% 수치가 오래됨 — 1차 조사 필요 |
| NDT 기술자 WTP 정밀 금액 | $10 vs $30 vs $49 가격 민감도 = 1차 조사 전용 |

---

**PASS 조건**: 결함 A·B·C 해소 후 재검증 에이전트 재실행. 꼬리표 0개일 때만 PASS.

---

## 적대적 검증 Round 2 결과 (2026-06-28)

**판정**: **FAIL**

기본값은 FAIL이며, 데스크 리서치로 메울 수 있는 결함 2개 확인됨. Round 1의 결함 A·B는 완전 적용됨. 결함 C는 부분 적용 (Customers 섹션 수정됨, Strengths 섹션 미수정으로 내부 불일치 발생). 아래 상세 참조.

---

### §4-2 항목별 판정

| 항목 | 판정 | 근거 |
|---|---|---|
| 1. 목적 달성도 | PARTIAL | 4개 경쟁사 프로파일 완성 ✓. UTM Reporting·NDT Work Log·UltraCal·Ultimate NDT Pocketbook 제외 사유 문서화 ✓. 단, eNDT(EXTENDE)의 "reference app" 분류가 ndt.net 스니펫 1건 기반 — EXTENDE 공식 제품 페이지 또는 App Store eNDT 리스팅을 직접 fetch·확인하지 않음. 현장 보고 기능 포함 여부 미검증. |
| 2. 근거 최신성 | PASS | 모든 핵심 소스 2026-06-28 fetch. 오래된 소스(GrepBeat 2020, CEOCFO 2022, txndt.com 2020)는 [STALE] 또는 "오래됨" 표기 후 현재 사실로 제시되지 않음 ✓. |
| 3. 표본 적합성 | PASS | 4개 모두 NDT 현장 보고 시장 내 실존 플레이어. Loggitt(UK 법인)은 US App Store 등재로 포함 타당 ✓. weld-done.io는 SF 소재, US 시장 타깃으로 포함 타당 ✓. |
| 4. 표본 크기 | PASS | 4개 심층 프로파일 + 6개 조사·제외 문서화. eNDT 제외 근거 불충분이 §1에서 PARTIAL로 처리되나, 이 니치 시장에서 실질 경쟁사 망라 시도는 확인됨. |
| 5. 데이터 독립성 | FAIL | Fix C로 floodlightsoft.md Customers 섹션에 "⚠️ 독립 확인 결과 0/9" 주석이 추가됨 ✓. 그러나 동일 파일의 **Strengths (evidence-based) 섹션 항목 3**이 여전히 "Meaningful named enterprise customers: Vale (global mining giant), National Inspection Services, Dynamic NDT signal credibility beyond startup stage"라고 표기 — "evidence-based" 헤딩 아래 독립 검증 불가 자체 주장을 검증된 사실처럼 제시. Fix C가 Customers 섹션만 수정하고 Strengths 섹션을 미수정해 내부 불일치 발생. |
| 6. 시장 규모 | PASS | §0에 미국 NDT 종사자 수(67,300–89,800, BLS 2024), 독립 계약자 추산(~6,730–8,980, 불확실성 명시), NDT 소프트웨어 시장 CAGR, 전체 NDT 시장 $규모 기재 ✓. TAM 계산은 미국 계약자 기반으로 수행 ✓. 단, Round 1 수정 지시에서 요구된 "북미 NDT 시장 $5.16B" 대신 "전체 NDT 검사 시장 $14.99B–$22.86B(글로벌)"이 인용됨 — 미국 시장 규모를 과대표시할 수 있으나, 미국 종사자 수·계약자 수 및 TAM 계산이 US-specific으로 제시되므로 단독 FAIL 사유로 판정하지 않음. |
| 7. 경쟁사 깊이 | PASS | 가격($250/$650/$1,500/월 원본 확인) ✓, $60/user 불일치 해소 ✓, Antler 미확인 명시 ✓, App Store 부재 확인 ✓, ZoomInfo 페이월 출처 공개 ✓, Companies House 마이크로법인 확인 ✓, 4개사 ATEX 키워드 검색 수행 ✓. |
| 8. 확증편향 / 반대신호 | PARTIAL | GetApp "Freelancers" 메타데이터 반증 처리 ✓, weld-done.io 애니메이션 제로 상태 포착 ✓. eNDT 제외 근거가 단일 스니펫 기반 — 독립 검증 부재. Phase 1에서 확인된 "ATEX 구역 기술자들이 종이를 사용" 반대신호가 경쟁사 문서에 반영되지 않음 — 다만 이 신호는 "앱 대안이 없어 종이를 씀"으로 해석 시 오히려 기회를 지지하므로, 가설 반증력이 낮아 단독 FAIL 사유로 판정하지 않음. |
| 9. 출처 추적성 | FAIL | Fix B ✓: "저자 추산" 표기 적용 확인. Fix C 부분 적용 결함: floodlightsoft.md Strengths #3의 "Meaningful named enterprise customers: Vale..." 항목이 "evidence-based" 헤딩 아래 위치하나 독립 확인 불가 자체 주장임이 해당 섹션에서 명시되지 않음 — §5(데이터 독립성) 결함과 동일 원인. 추가로, §0의 "$14.99B–$22.86B" 인용이 "MarketsandMarkets / Mordor | 2025"로만 표기되어 특정 리포트 URL 또는 보고서명 없음 — 추적성 부족하나 해당 수치들이 유료 리포트에서 나오는 경우 URL 첨부가 현실적으로 불가능하므로 단독 FAIL 사유로 판정하지 않음. |
| 10. 갭 명시 | PASS | §8에 8개 비가역 갭 문서화 ✓. 모두 1차 조사 전용(데모, 내부 재무, 유료 ASO 툴, 인터뷰)으로 타당 ✓. eNDT 제외 미검증은 갭 목록에 없지만 §1 결함으로 처리 ✓. |

---

### Round 1 결함 처리 확인

| 결함 | 수정 적용 여부 | 세부 확인 |
|---|---|---|
| A — 시장 규모 수치 누락 | ✅ 적용됨 | _summary.md §0에 종사자 수(BLS 2024)·독립 계약자 추산·NDT 시장 $규모·TAM 계산 추가 확인. 단, 글로벌 수치 사용 vs Phase 1의 북미 $5.16B 수치 미포함은 §6에서 별도 언급. |
| B — ATEX 30–38% "Phase 1 확인" 오표기 | ✅ 적용됨 | _summary.md §5 발견 1: "저자 추산 (O&G 27% 비중은 출처 있음, 나머지는 추산; 정밀화는 1차 조사 필요)" 표기 확인. |
| C — FloodlightSoft 고객사 독립 검증 전무 | ⚠️ 부분 적용 | floodlightsoft.md Customers 섹션에 "⚠️ 독립 확인 결과 0/9" 주석 추가됨 ✓. _summary.md §4에 "9개 로고 월 고객사 독립 제3자 증거 0개 (2026-06-28)" 표기 ✓. 그러나 **floodlightsoft.md Strengths (evidence-based) 섹션 항목 3**은 여전히 미수정 상태로 내부 불일치 존재 — 이것이 신규 결함 E의 원인. |

---

### 신규 결함 목록

#### 결함 D — eNDT(EXTENDE) 제외 근거 1차 소스 미확인 (§4-2 항목 1, 8)

**위치**: `competitor-profiles/ndt-vault.md` — "Other NDT Apps Found" 테이블

**문제**: eNDT (개발사: EXTENDE)가 "General NDT professional reference app"으로 분류되어 심층 프로파일 대상에서 제외됨. 이 분류의 근거는 `ndt.net/search/docs.php3?id=15232` 단일 스니펫 1건. EXTENDE의 공식 제품 페이지 또는 App Store eNDT 리스팅을 직접 fetch·확인하지 않음. EXTENDE는 NDT 시뮬레이션 소프트웨어 전문 업체(CIVA 등)이며 eNDT가 순수 레퍼런스 도구일 가능성이 높으나, "레퍼런스 앱이므로 제외"라는 판단이 1차 소스로 검증되지 않음.

**데스크 리서치 가능 여부**: ✅ 가능 — extende.com 제품 페이지 WebFetch 또는 App Store "eNDT" 직접 검색으로 기능 범위 확인 가능.

**수정 방법**: EXTENDE 공식 사이트(extende.com) 또는 App Store eNDT 리스팅을 직접 fetch하여, (a) 현장 보고·PDF 생성·검사 기록 기능이 있으면 경쟁사로 프로파일, (b) 계산기·레퍼런스 기능만 있으면 제외 사유를 1차 소스 URL과 함께 명시.

---

#### 결함 E — floodlightsoft.md Strengths 섹션 내부 불일치 (§4-2 항목 5, 9)

**위치**: `competitor-profiles/floodlightsoft.md` — "Strengths & Weaknesses" > "Strengths (evidence-based)" 항목 3

**문제**: Fix C 적용 후 Customers 섹션은 "9개 고객사 전부 독립 확인 불가"로 업데이트됐으나, Strengths 섹션은 "Meaningful named enterprise customers: Vale (global mining giant), National Inspection Services, Dynamic NDT signal credibility beyond startup stage"라고 그대로 남음. "evidence-based" 헤딩 아래 독립 검증 불가 자체 주장이 마치 검증된 강점처럼 표기되어, 동일 파일 내에서 Customers 섹션의 경고와 모순됨. Fix C의 불완전 적용이 원인.

**데스크 리서치 가능 여부**: ✅ 가능 — 파일 수정(Strengths 항목 3에 "(⚠️ 자체 주장 — 독립 확인 불가, Customers 섹션 참조)" 추가)으로 즉시 해소.

**수정 방법**: floodlightsoft.md Strengths #3을 다음으로 수정: "**Self-reported named customers (unverified)**: Vale, National Inspection Services, Dynamic NDT 등 9개사가 홈페이지 로고 월에 등재됨. 독립 제3자 확인 불가 (WebSearch 2026-06-28 — 보도자료·케이스스터디·외부 리뷰 0건). 유의미한 신뢰 신호로 취급 불가." — 또는 Strengths 항목에서 삭제하고 Weaknesses에 "customer count unverifiable" 항목 추가.

---

### 비가역 갭 (PASS를 막지 않음)

| 갭 | 이유 |
|---|---|
| weld-done.io 실제 제품 형태 (네이티브 vs PWA) | 데모 없이 기술적으로 확인 불가 |
| Antler 펀딩 금액·조건 | Antler 직접 문의 필요 |
| weld-done.io AI 오프라인 작동 여부 | 데모 또는 기술 문서 필요 |
| FloodlightSoft 실제 ARR | 비공개 재무 데이터 |
| FloodlightSoft 솔로 플랜 로드맵 | 영업 대화 필요 |
| NDT Vault 다운로드 수 | 유료 ASO 툴(Sensor Tower 등) 필요 |
| Loggitt 오프라인 실제 작동 여부 | 앱 직접 테스트 필요 |
| ATEX 구역 비율 정밀화 (30–38% 추산) | 현장 안전담당자 인터뷰 필요 |
| Phase 1 "ATEX 구역 종이 사용" 신호 정밀화 | 1차 인터뷰로만 현장 실태 확인 가능 — 다만 이 신호는 소프트웨어 기회를 지지하는 방향으로 해석 가능하므로 결론 무효화 아님 |

---

**PASS 조건**: 결함 D·E 해소 후 재검증 에이전트 재실행. 꼬리표 0개일 때만 PASS.

---

## 적대적 검증 Round 3 결과 (2026-06-28)

**판정**: **FAIL**

기본값은 FAIL이며, 데스크 리서치로 메울 수 있는 결함 1개 확인됨. Round 2 결함 D는 완전 해소됨. Round 2 결함 E는 부분 적용됨 — Strengths #3 내 ⚠️ 경고는 추가됐으나, 동일 파일의 "Competitive Implications" 테이블에 잔존 불일치 존재.

---

### §4-2 항목별 판정

| 항목 | 판정 | 근거 |
|---|---|---|
| 1. 목적 달성도 | PASS | eNDT 제외 근거: extende.com WebFetch + 복수 WebSearch(2026-06-28) 확인 문서화 ✓. UTM Reporting(해양 UMT 전용), NDT Work Log(인증 시간 기록), Ultimate NDT Pocketbook(레퍼런스), UltraCal(계산기) 제외 사유 모두 스코프 근거 명시 ✓. |
| 2. 근거 최신성 | PASS | 핵심 소스 전부 2026-06-28 fetch. 오래된 소스(txndt.com 2020, GrepBeat 2020, CEOCFO 2022)는 [STALE]/오래됨 표기 후 현재 사실로 제시하지 않음 ✓. |
| 3. 표본 적합성 | PASS | 4개사 모두 NDT 현장 보고 시장 실존 플레이어. Loggitt(UK 법인, US App Store 등재) ✓, weld-done.io(SF 소재, US 타깃) ✓. |
| 4. 표본 크기 | PASS | 4개 심층 프로파일 + 6개 이상 앱 조사·제외 문서화. 이 니치 시장에서 현존 경쟁사 망라 시도 확인됨 ✓. |
| 5. 데이터 독립성 | FAIL | Strengths #3에 ⚠️ 독립 확인 불가 경고 추가됨(Fix E 부분 적용) ✓. **그러나** floodlightsoft.md "Where FloodlightSoft Is Strong vs. Us" 비교 테이블(라인 261)이 여전히 "Established customers \| Vale, National Inspection Services, et al. — known reference accounts"를 FloodlightSoft 경쟁 우위로 표기 — ⚠️ 경고 전무. "known reference accounts"는 검증된 고객 관계를 시사하나, 동일 파일 Customers 섹션과 Strengths #3에서 이미 독립 확인 불가로 판정된 자체 주장과 직접 모순. 내부 불일치 지속. |
| 6. 시장 규모 | PASS | §0에 미국 NDT 종사자 수(BLS 2024), 독립 계약자 추산(불확실성 명시), NDT 시장 $규모, TAM 계산 존재 ✓. $14.99B–$22.86B은 글로벌 수치이지만 TAM 계산이 US 계약자 기반으로 수행됨 ✓. |
| 7. 경쟁사 깊이 | PASS | FloodlightSoft 가격 원본 확인($250/$650/$1,500) ✓, AI 부재 사이트 전체 키워드 검색 확인 ✓, Antler 미확인 명시 ✓, App Store 부재 확인 ✓, ATEX 4개사 직접 확인 ✓, Companies House 마이크로법인 확인 ✓. |
| 8. 확증편향 | PASS | GetApp "Freelancers" 메타데이터 반증 처리 ✓, weld-done.io 애니메이션 제로 포착 ✓, Phase 1 "ATEX 구역 종이 사용" 반대신호 비가역 갭으로 문서화 ✓. ATEX 모트(moat) 주장은 하드웨어 인증 vs 소프트웨어 포지셔닝 구분이 명시적으로 기술되지 않았으나, 이는 1차 조사 영역으로 비가역 갭 처리가 타당함. |
| 9. 출처 추적성 | FAIL | §5 항목 5의 ATEX 30–38% "저자 추산" 표기 ✓. Customers 섹션·Strengths #3의 ⚠️ 경고 ✓. **그러나** floodlightsoft.md 라인 261의 "known reference accounts" 표현이 독립 확인 불가 자체 주장을 검증된 사실처럼 제시 — §5(데이터 독립성)와 동일 원인의 출처 불일치. 단순 파일 수정으로 해소 가능. |
| 10. 갭 명시 | PASS | §8에 8개 비가역 갭 문서화 ✓. 모두 데모·비공개 재무·유료 ASO 툴·인터뷰 전용으로 타당 ✓. |

---

### Round 2 결함 처리 확인

| 결함 | 처리 결과 | 세부 확인 |
|---|---|---|
| D — eNDT 제외 근거 1차 소스 미확인 | ✅ **완전 해소** | ndt-vault.md Other NDT Apps 테이블 eNDT 행: "2026-06-28 직접 확인: extende.com WebFetch + 복수 WebSearch; ndt.net 403 차단이나 독립 소스로 '계산기' 기능만 확인됨" 문서화. 현재 App Store 미등재 + 현장 보고 기능 없음 명시 ✓. |
| E — floodlightsoft.md Strengths 섹션 내부 불일치 | ⚠️ **부분 해소** | Strengths #3 내 ⚠️ "독립 확인 불가" 경고 추가됨 ✓. 단, (a) 섹션 헤딩 "Strengths (evidence-based)"가 evidence-based가 아닌 항목 3을 포함해 구조적 모순 잔존; (b) "Competitive Implications for Our Product" 비교 테이블(라인 261)이 동일 고객 로고 월 데이터를 "known reference accounts"로 표기하면서 ⚠️ 경고 전무 — 이것이 신규 결함 F의 원인. |

---

### 신규 결함 (결함 F)

#### 결함 F — floodlightsoft.md Competitive Implications 테이블 내 미수정 고객 표기 (§4-2 항목 5, 9)

**위치**: `competitor-profiles/floodlightsoft.md` — "Where FloodlightSoft Is Strong vs. Us" 비교 테이블, 라인 261

**문제**: Fix E 적용 후 Strengths #3과 Customers 섹션에는 ⚠️ 경고가 추가됐으나, "Competitive Implications for Our Product" 섹션의 비교 테이블 라인 261이 여전히 다음과 같이 표기:

```
| Established customers | Vale, National Inspection Services, et al. — known reference accounts |
```

"known reference accounts"는 이 고객들이 검증된 레퍼런스임을 함의한다. 그러나 독립 WebSearch(2026-06-28) 결과 9개 고객사 전부에서 외부 증거가 0건 발견됐으며, "고객 관계의 존재 자체는 자체 주장 수준이며 검증되지 않음"으로 이미 판정됨. 동일 파일 내에서 Customers 섹션(라인 140-141)·Strengths #3(라인 235-236)과 직접 모순. Fix E가 Strengths #3만 수정하고 Competitive Implications 테이블을 미수정해 내부 불일치 재발생.

**데스크 리서치 가능 여부**: ✅ 가능 — 단순 파일 수정(라인 261을 "Self-reported customers (⚠️ 독립 확인 불가) \| Vale, National Inspection Services, et al. — 홈페이지 로고 월 자체 주장; 독립 확인 불가"로 변경)으로 즉시 해소.

**수정 방법**: floodlightsoft.md 라인 261을 다음으로 변경:
```
| Self-reported customers (⚠️ 독립 확인 불가) | Vale, National Inspection Services, et al. — 홈페이지 로고 월 자체 주장. WebSearch 독립 확인 0건(2026-06-28). 검증된 경쟁 우위로 취급 불가. |
```
또는 해당 행 전체를 Competitive Implications 테이블에서 삭제.

---

### 비가역 갭 (PASS를 막지 않음)

| 갭 | 이유 |
|---|---|
| weld-done.io 실제 제품 형태 (네이티브 vs PWA) | 데모 없이 기술적으로 확인 불가 |
| Antler 펀딩 금액·조건 | Antler 직접 문의 필요 |
| weld-done.io AI 오프라인 작동 여부 | 데모 또는 기술 문서 필요 |
| FloodlightSoft 실제 ARR | 비공개 재무 데이터 |
| FloodlightSoft 솔로 플랜 로드맵 | 영업 대화 필요 |
| NDT Vault 다운로드 수 | 유료 ASO 툴(Sensor Tower 등) 필요 |
| Loggitt 오프라인 실제 작동 여부 | 앱 직접 테스트 필요 |
| ATEX 소프트웨어 포지셔닝 vs 하드웨어 인증 구분 | ATEX 모트가 포지셔닝 차별화인지 기술적 비호환성 차별화인지 — 현장 안전 규정 전문가 또는 기술 문서 확인 필요 |
| Phase 1 "ATEX 구역 종이 사용" 신호 정밀화 | 1차 인터뷰로만 현장 실태 확인 가능 |

---

**PASS 조건**: 결함 F 해소 후 재검증 에이전트 재실행. 꼬리표 0개일 때만 PASS.

---

## 적대적 검증 Round 4 결과 (2026-06-28)

**판정**: **PASS**

기본값 FAIL 원칙 하에 전 파일을 전수 검토. 데스크 리서치로 메울 수 있는 결함 **0개**. 아래 항목별 판정 참조.

---

### §4-2 항목별 판정

| 항목 | 판정 | 근거 |
|---|---|---|
| 1. 목적 달성도 | PASS | 4개 경쟁사 심층 프로파일 완성. ndt-vault.md "Other NDT Apps" 테이블에 eNDT(계산기 전용, 2026-06-28 extende.com WebFetch + 복수 WebSearch 직접 확인), UTM Reporting(해양 전용), NDT Work Log(인증 시간 기록), Ultimate NDT Pocketbook(레퍼런스), UltraCal(UT 계산기), NDT Vault Inc.(defunct 웹 플랫폼) 모두 등재·제외 근거 명시. 제외 판단이 스코프 기준 근거와 함께 1차 소스 URL로 뒷받침됨. |
| 2. 근거 최신성 | PASS | 모든 핵심 소스 2026-06-28 fetch. 오래된 소스(GrepBeat 2020-02, CEOCFO 2022-01, txndt.com 2020)는 [STALE] 또는 "오래됨" 표기 후 현재 사실로 제시되지 않음. txndt.com 독립 계약자 10% 수치는 §0에 "2020 (오래됨) | 낮음 — 현 비율 불명"으로 정직하게 표기됨. |
| 3. 표본 적합성 | PASS | 4개사 모두 NDT 현장 보고 시장 실존 플레이어. FloodlightSoft(NC, US) ✓. weld-done.io(SF, US 타깃) ✓. NDT Vault(US App Store 등재) ✓. Loggitt(UK 법인, US App Store 등재로 US 시장 포함 타당) ✓. |
| 4. 표본 크기 | PASS | 4개 심층 프로파일 + 6개 이상 앱 조사·제외 문서화. NDT 현장 보고 앱이라는 극소 니치에서 현존 플레이어를 망라한 것으로 판단됨. |
| 5. 데이터 독립성 | PASS | Fix F 완전 적용 확인. floodlightsoft.md 내 고객 주장 관련 **세 군데** 전부 ⚠️ 경고 일관 적용됨: (a) Customers 섹션(라인 140): "9개 고객사 전부 독립 확인 0건" ✓; (b) Strengths #3(라인 235): "⚠️ 독립 확인 불가 … 고객 관계의 존재 자체는 자체 주장 수준이며 검증되지 않음" ✓; (c) Competitive Implications 테이블(라인 261): "Self-reported customers (⚠️ 독립 확인 불가) … WebSearch 독립 확인 0건 (2026-06-28). 검증된 경쟁 우위로 취급 불가." ✓. 내부 불일치 해소됨. |
| 6. 시장 규모 | PASS | _summary.md §0에 미국 NDT 종사자(BLS O*NET 2024: 67,300–89,800명), 독립 계약자 추산(~6,730–8,980명, 신뢰도 명시), NDT 소프트웨어 시장 CAGR(Mordor 2025), 전체 NDT 검사 시장($14.99B–$22.86B, 2025), ARR TAM 계산($120K–$588K) 모두 수치·출처·날짜·신뢰도 표기 ✓. |
| 7. 경쟁사 깊이 | PASS | ATEX 부재: FloodlightSoft — 사이트 전체 키워드 검색 + Offline Capability 섹션 직접 확인 ✓; weld-done.io — 홈페이지 전체 fetch "ATEX/intrinsically safe certification — NOT mentioned anywhere" ✓; NDT Vault — App Store 리스팅 fetch "No ATEX / explosion-zone capability mentioned" ✓; Loggitt — App Store 리스팅 fetch "ATEX compliance / explosion zone capability — NOT MENTIONED" ✓. 4개사 모두 자체 사이트/App Store 직접 확인으로 ATEX 부재 검증. 가격, Antler 미확인, App Store 부재, Companies House 마이크로법인 모두 1차 소스 근거 있음. |
| 8. 확증편향 | PASS | GetApp "Freelancers" 메타데이터 반증(공식 pricing 페이지와 교차 검증) ✓. weld-done.io 파일럿 수치 애니메이션 제로 상태 포착 ✓. "ATEX 구역 기술자들이 종이를 쓴다" 반대신호는 1차 조사 갭으로 명시 ✓. 가설을 반증할 대체 솔루션(generic field service app) 존재 가능성은 비가역 갭으로 처리 타당. |
| 9. 출처 추적성 | PASS | ATEX 30–38%: "저자 추산 (O&G 27% 비중은 출처 있음, 나머지는 추산; 정밀화는 1차 조사 필요)" ✓. 고객 주장: 세 군데 모두 ⚠️ 경고 + WebSearch 독립 확인 0건(2026-06-28) 날짜 명시 ✓. 모든 주요 수치에 URL 또는 보고서명 + 날짜 첨부됨. [INFERRED] 추정값은 별도 표기됨 ✓. |
| 10. 갭 명시 | PASS | §8에 8개 비가역 갭 문서화(실제 제품 형태, 펀딩, AI 오프라인 여부, 실제 ARR, 솔로 플랜 로드맵, 다운로드 수, 오프라인 실제 작동, NDT 방법별 양식). 모두 데모·비공개 재무·유료 ASO 툴·앱 직접 테스트 전용으로 데스크 리서치로 해소 불가. §5 발견 1에서 ATEX 비율 "1차 조사 필요"도 인라인 명시 ✓. |

---

### Fix F 처리 확인

floodlightsoft.md 라인 261 실제 내용 확인:

```
| Self-reported customers (⚠️ 독립 확인 불가) | Vale, National Inspection Services, et al. — 홈페이지 로고 월 자체 주장; WebSearch 독립 확인 0건 (2026-06-28). 검증된 경쟁 우위로 취급 불가. |
```

Round 3 결함 F의 수정 지시와 일치. "known reference accounts" 표현 삭제 및 자체 주장·미확인 상태 명시 완료.

---

### 신규 결함 (있는 경우)

없음. 데스크 리서치로 메울 수 있는 결함 **0개**.

참고: "Strengths (evidence-based)" 섹션 헤딩 아래 항목 3이 evidence-based 아님은 이전 라운드에서도 지적됐으나, 항목 3 내부에 ⚠️ 경고가 완전히 기재돼 있어 독자 오해 가능성이 제거됨. 헤딩을 재명명하면 더 깔끔하겠으나, 이는 데이터 정확도 문제가 아닌 표현 선호 사항이며 FAIL 사유에 해당하지 않음.

---

### 비가역 갭 (PASS를 막지 않음)

| 갭 | 이유 |
|---|---|
| weld-done.io 실제 제품 형태 (네이티브 vs PWA) | 데모 없이 기술적으로 확인 불가 |
| Antler 펀딩 금액·조건 | Antler 직접 문의 필요 |
| weld-done.io AI 오프라인 작동 여부 | 데모 또는 기술 문서 필요 |
| FloodlightSoft 실제 ARR | 비공개 재무 데이터 |
| FloodlightSoft 솔로 플랜 로드맵 | 영업 대화 필요 |
| NDT Vault 다운로드 수 | 유료 ASO 툴(Sensor Tower 등) 필요 |
| Loggitt 오프라인 실제 작동 여부 | 앱 직접 테스트 필요 |
| NDT 방법별 전용 양식 (Loggitt) | 앱 직접 테스트 필요 |
| ATEX 구역 비율 정밀화 (30–38% 추산) | 현장 안전담당자 인터뷰 필요 (시설별 상이) |
| 독립 NDT 계약자 현재 비율 | txndt.com 2020 수치 오래됨; ASNT 최신 설문 또는 BLS 자영업 분류 데이터 필요 — 데스크 조사 시도 시 더 최신 소스가 없을 가능성 있으나 탐색 권장 |
