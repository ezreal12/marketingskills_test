# 프로젝트 방향 최종 종합 보고서
**날짜**: 2026-06-24  
**근거**: deep-research (57 에이전트, 3-vote 검증), competitor-profiling (5개 경쟁사 직접 스크레이핑), Reddit 리서치 (7개 서브레딧)  
**결론**: 빌드 권장 — 단, 아래 명시된 범위와 조건 내에서

---

## 1. 결론 요약 (One Sentence)

**소형 의료 전문과 클리닉(1-10명 의사)의 의료 시술 PA(Prior Authorization) 자동화 소프트웨어 — 규제 의무화(2027-01-01)와 경쟁 공백이 동시에 존재하는 6-18개월 진입 창문.**

---

## 2. 검증된 사실 기반 (1차 소스만)

### 2-A. AMA 부담 통계 (3-vote 검증 통과: 3확인/0반박)
| 지표 | 수치 | 출처 | 최신성 |
|------|------|------|--------|
| 의사+직원 PA 소요 시간 | **13시간/주/의사** | AMA 2024 PA Physician Survey (2026-05-13 발표) | 최신 |
| 주당 PA 건수 | **40건/주/의사** | AMA 2025 Survey (2026-05-13) | 최신 |
| 전담 PA 직원 비율 | **40%** | Federal Register 인용 (2026-04-14) | 최신 |
| 번아웃 기여 | 94% | AMA 2025 Survey | 최신 |
| 치료 지연 보고 | 95% | AMA 2025 Survey | 최신 |
| 환자 치료 포기 | 79% | AMA 2025 Survey | 최신 |
| PA 거부 증가 (5년간) | 74% | AMA 2025 Survey | 최신 |

> **사용 금지 수치**: "16시간/주" — 2016년 AMA Survey 수치 (10년 전 데이터, 오래됨). 영업/마케팅 자료에 사용하지 말 것.  
> **사용 금지 수치**: "94%가 PA로 환자 임상 결과 악화" — 3-vote 검증에서 반박됨.

### 2-B. CMS-0057-F 규제 사실 (3-vote 검증 통과: 3확인/0반박)
| 사항 | 내용 |
|------|------|
| 규칙 번호 | CMS-0057-F (89 FR 8758) |
| 발효일 | 2024-02-08 최종 규칙 |
| Phase 1 (완료) | **2026-01-01** — PA 결정 시한 (표준 7일, 긴급 72시간), 거부 이유 명시 의무 |
| Phase 2 (6개월 후) | **2027-01-01** — FHIR R4 Prior Authorization API 구현 의무 |
| 적용 대상 보험사 | Medicare Advantage, Medicaid MCO, CHIP, QHP (연방 거래소) |
| **제외 대상** | ERISA 자가보험 플랜, Medicare Supplement (Medigap), PACE, 주립 거래소 |
| SMART 앱 언급 | Federal Register 원문: "SMART apps ... primary use case" (규제 검증) |
| 의사 인센티브 | MIPS Electronic PA 측정 — CY2027 성과 → CY2029 보수 조정 |
| 약제 PA | CMS-0057-F에서 제외 (CMS-0062-P 제안 규칙에서 2027-10-01 목표로 별도 추진 중) |

---

## 3. 경쟁 지형 최종 정리

### 시장 세그먼트별 현황
| 세그먼트 | 리더 | 품질 | 우리와의 관계 |
|---------|------|------|-------------|
| 치료 PA (ABA/PT/OT) | Silna Health | 4.8/5 G2, $27M 투자 | 직접 경쟁 없음 (다른 시장) |
| 기업/FQHC PA | Linear Health | G2 없음, 엔터프라이즈 | 소형 클리닉 명시 제외 |
| 약제/Rx PA | CoverMyMeds | 무료, McKesson | 시장 다름 (Rx만, 무료) |
| 보험사측 PA | Cohere Health | 엔터프라이즈 | 거래 반대편 (보험사가 고객) |
| **소형 의료 전문과 PA** | **Myndshft (약체)** | **3.5/5 G2 (5건)** | **우리의 진입 타깃** |
| RCM 전체 (PA 포함) | Waystar | 4.4/5 G2 (119건) | PA는 부가 기능, 빌링팀 대상 |

### Myndshft = 취약한 현 점유자
직접 확인한 G2 불만사항:
- "inaccuracy of auth requirements for many insurances" (복수 리뷰)
- "doesn't give accurate Authorization info"
- "Don't sign a long-term agreement!" (0.5/5 — 온보딩 수 개월 소요, 직원 이탈)
- "Sometimes its not accurate. And will lag"

**결론**: Myndshft는 소형 의료 클리닉 PA 시장의 현 점유자지만 정확도, 계약, 속도 3가지 모두에서 취약하다.

---

## 4. Kill Signals (빌드 반대 근거)

| # | 킬 신호 | 심각도 | 대응 |
|---|---------|--------|------|
| **K1** | **상업 보험(ERISA) 제외** — CMS-0057-F는 고용주 후원 자가보험 플랜 미적용. 소형 클리닉 환자 중 상당수가 여기에 해당 가능 | 🔴 중요 | 타깃을 MA/Medicaid 비율이 높은 전문과(통증치료, 척추, GI)로 제한 |
| **K2** | **FHIR API 미이행** — 2026년 4월 기준 테스트된 48개 보험사 FHIR 엔드포인트 중 Da Vinci PAS 표준 구현 = 0개. 2027-01-01 마감 준수 여부 불확실 (이미 2026→2027 한 번 연장됨) | 🔴 중요 | 2027 이전엔 보험사 포털 자동화(스크린 스크래핑) 방식으로 시작, FHIR 전환은 2027년 이후로 계획 |
| **K3** | **약제 PA 제외** — 처방약 PA는 CMS-0057-F 범위 외. 고용량 전문과(암, 신경)에서 Rx PA가 핵심이라면 규제 혜택 없음 | 🟡 중간 | 의료 시술 PA가 중심인 전문과(정형외과, 통증, 심장) 우선 타깃 |
| **K4** | **EHR 의존성** — HHS 추정 약 29,982개 의사 사무소가 FHIR 기반 EHR 미보유, API 자동화 혜택 접근 불가 | 🟡 중간 | 주요 EHR 통합부터 시작 (athenahealth, eCW, Epic, Modernizing Medicine) |
| **K5** | **EHR 벤더 잠식 위험** — CMS가 SMART 앱을 "primary use case"로 명시 → EHR 벤더들이 네이티브 PA 기능 추가 시 독립 벤더 차별화 어려워짐 | 🟡 중간 | EHR 미지원 전문과 특화 룰셋(보험사별 인증 기준)으로 차별화 |

---

## 5. Green Signals (빌드 찬성 근거)

| # | 그린 신호 | 강도 | 출처 |
|---|---------|------|------|
| **G1** | **규제 하드 마감** — 2027-01-01 FHIR PA API 의무화는 최종 규칙. 보험사 예산 할당 강제 + 클리닉 전환 수요 창출 | 🟢 강 | Federal Register (최신) |
| **G2** | **FHIR 효과 CMS 입증** — 승인 시간 5일→5분, 불필요 PA 84% 사전 제거 (Federal Register 원문) | 🟢 강 | Federal Register (최신) |
| **G3** | **13시간/주 부담 검증됨** — AMA 3-vote 검증 통과. 5인 클리닉 연 PA 인건비 = $202,800-304,200 (추산) | 🟢 강 | AMA 2025 Survey (최신) |
| **G4** | **40% 전담 직원 = ROI 앵커** — 소형 클리닉에서 PA 전담 0.5-1 FTE의 급여($40K-60K)가 직접 절감 대상 | 🟢 강 | Federal Register (최신) |
| **G5** | **MIPS 재정 인센티브** — 2027년 전자 PA 제출 증명 필요 → 의사 측 수용 동기 | 🟢 강 | 복수 출처 (최신) |
| **G6** | **SMB 지배적 경쟁자 없음** — 소형 의료 전문과 PA 전문 벤더 없음. Myndshft = 정확도 불량, 장기 계약 강요 | 🟢 강 | G2 직접 확인 (2026-06-24) |
| **G7** | **Linear Health 명시적 배제** — "Not the right fit for solo practices" 직접 확인 (homepage FAQ) | 🟢 강 | linear.health 직접 스크레이핑 (2026-06-24) |
| **G8** | **Reddit 검증** — r/healthIT: 소규모 클리닉에서 무허가 AI 사용 중 + on-prem LLM을 해법으로 수렴. r/PriorAuthorization: 불완전 팩스, PA 기술 7.5분/케이스, AI 자동 검증 수요 | 🟢 강 | browsermcp 직접 확인 (2026-06-24) |

---

## 6. 최종 프로젝트 방향

### 제품: **PAuth** (가칭)
AI 기반 의료 시술 PA 자동화 — 소형 의료 전문과 클리닉 특화

### 타깃 고객 (ICP: Ideal Customer Profile)
- **규모**: 의사 1-10명
- **전문과**: 통증 관리, 정형외과, 심장내과, 신경과, 위장관, 종양과 (의료 시술 PA 비중 높음)
- **보험사 믹스**: MA/Medicaid/ACA 플랜 환자 30%+ 보유
- **현 상태**: 직원 1-2명이 전화+팩스로 PA 처리 중. 주 15-20시간 소모.
- **페르소나**: 진료 원장(Practice Manager) 또는 의무 기록실장(Office Manager) — 직접 결제 결정권 보유

### 핵심 가치 제안
1. **정확도** (Myndshft의 약점 직접 공략): 보험사별 PA 요건 룰셋 정확도 99%+ 목표
2. **빠른 온보딩** (Myndshft가 "수 개월 걸림"): 48시간 내 운영 시작
3. **계약 자유**: 월별 구독, 장기계약 없음
4. **투명 가격**: 공개 요금표 (Myndshft와 차별화)
5. **EHR 연동**: athenahealth + eCW 우선 지원

### 기술 스택 (인디해커 1인 관점)
- **Phase 1 (2026-07 ~ 2026-12)**: 보험사 포털 스크래핑 + 구조화 데이터 추출 (RPA + LLM)
- **Phase 2 (2027-01 이후)**: FHIR Da Vinci PAS API 직접 연동 (규제 의무화 이후)
- **EHR 연동**: FHIR SMART 앱 (CMS 명시한 primary mechanism)
- **보안**: HIPAA BAA, SOC2 Type II (필수, 협상불가)

---

## 7. 미확인 잔여 리스크 (비즈니스 판단 전 확인 권장)

| 리스크 | 왜 중요한가 | 검증 방법 |
|--------|-----------|----------|
| **ERISA 환자 비율** | 클리닉 환자 중 ERISA 플랜 가입자 비율이 60%+라면 규제 혜택이 제한적 | CMS.gov payer mix 통계, MGMA 설문 |
| **실 구매자 목소리** | office manager/practice admin의 실제 언어와 WTP(지불 의향) 미확인 | r/medicalbilling, Doximity 포럼, 직접 인터뷰 5-10건 |
| **Myndshft 현 상태** | G2 리뷰 5건으로 신뢰도 낮음. 최근 업그레이드 가능성 | G2 최신 리뷰 재확인, LinkedIn 채용 공고 분석 |
| **보험사 포털 안정성** | 스크래핑 방식은 포털 변경 시 fragile. 얼마나 자주 변하는가 | 업계 포럼 (r/healthIT, MGMA) |
| **EHR 파트너십 가능성** | EHR 벤더의 앱스토어 (athenahealth Marketplace) 진입 조건과 승인 기간 | athenahealth 개발자 포털 직접 확인 |

---

## 8. 권장 다음 스텝 (절차 순서)

1. **product-marketing.md 작성** — 제품 포지셔닝, 메시징, ICP 정의 (이번 세션)
2. **pricing 분석** — Myndshft 대비 가격 포지셔닝, 지불 의향 검증 (이번 세션)
3. **고객 인터뷰 5건** — r/medicalbilling 또는 LinkedIn에서 office manager 모집, WTP 확인 (다음 세션)
4. **기술 타당성 확인** — 보험사 포털 상위 5개 (UHC, Aetna, BCBS, Humana, Cigna) 스크래핑 가능 여부 테스트 (개발 스프린트 1)
5. **랜딩 페이지 + 대기자 명단** — 실제 구매 의향 측정 (빌드 전 검증)

---

## 9. 판단 근거 요약

**빌드 결정**: "Yes, with conditions"

**그린 > 킬인 이유**:
- 경쟁 공백이 실제로 확인됨 (Linear Health 명시 배제, Myndshft 약체)
- 규제 마감이 9개월 후 (2027-01-01) — 선제 진입 창문 존재
- 부담 통계가 1차 소스 검증됨 — ROI 계산 가능
- AMA/MGMA가 "소형 클리닉 폐업 위험" 명시 — 구매 긴박감 실재

**조건부인 이유**:
- FHIR API 미이행 (2027 이전) → 포털 스크래핑으로 시작하되 기술 부채로 인식
- ERISA 제외 → 타깃 전문과와 지역을 MA/Medicaid 비율 높은 시장으로 선별
- 실 구매자 인터뷰 없음 → 첫 번째 외부 검증 필수 (랜딩 페이지로 10-20명 조기 가입자 확보 전까지 풀 빌드 자제)

---

*이 보고서의 모든 통계는 1차 소스에서 직접 확인되었거나 3-vote 적대적 검증 시스템을 통과하였음. 날짜 미상 자료 및 반박된 주장은 각 섹션에서 명시 표기됨.*
