# ATEX/위험구역 NDT 작업 비중 — 출처 기반 정량화
**조사일**: 2026-06-29
**방법**: 데스크 리서치 (WebSearch + WebFetch only, browsermcp 미사용)
**목적**: "NDT 작업의 30–38%가 ATEX/밀폐구역에서 발생" 이라는 저자 추측을 출처 있는 수치로 대체(또는 출처 불가를 정직하게 명시).

> **핵심 결론 미리보기**: NDT 시장에서 O&G(석유·가스) 비중은 복수 기관 교차검증으로 **약 25.5%~27%(2025)** 로 확인됨(저자가 가진 MarketsandMarkets ~27% 수치는 본 조사로 파생 재현·검증됨). 다만 **"NDT 현장작업 중 물리적으로 ATEX/위험구역에서 일어나는 정확한 %"를 직접 발행한 보고서는 존재하지 않음(데스크 리서치 한계 — 정직히 명시)**. 폰 반입 금지는 규제·1차 출처로 확실히 확인됨. ATEX 인증 기기 시장은 성장 중이며 O&G가 최대 수요처 — 디지털 도구 수요 존재가 입증됨.

---

## 1. NDT 시장의 산업별 비중 (O&G·정유·석유화학·해상)

| 산업/세그먼트 | NDT 시장 점유율 | 기준연도 | 출처 URL | 날짜/최신성 |
|---|---|---|---|---|
| **Oil & Gas (NDT 시장 전체 기준)** | **25.50%** | 2025 | [Mordor Intelligence](https://www.mordorintelligence.com/industry-reports/global-non-destructive-testing-market-industry) | 2026-06, **최신** (페이지 2026-06-18 갱신) |
| **Oil & Gas [파생 추정] (MnM 수치로 재현)** | **≈27.1%** ($4.06B ÷ $14.99B) | 2025 | [MnM O&G NDT 시장](https://www.marketsandmarkets.com/PressReleases/oil-gas-ndt-inspection.asp) + [MnM 전체 NDT&Inspection 시장](https://www.marketsandmarkets.com/Market-Reports/non-destructive-testing-ndt-inspection-market-882.html) | 2025-08, **최신** |
| Oil & Gas (NDT "product" 시장 — 좁은 정의) | 18.52% | 2024 | [Fortune Business Insights](https://www.fortunebusinessinsights.com/non-destructive-testing-ndt-product-market-114056) | 2024 기준, **오래됨** |
| Manufacturing (최대 vertical, GVR 기준) | 22.9%+ | 2024 | [Grand View Research](https://www.grandviewresearch.com/industry-analysis/non-destructive-testing-equipment-services-market) | 2024 기준, **오래됨** |
| Oil & Gas (Equipment & Services 시장) | 29.4% | 2025 | market.us (아래 §7 차단됨 — 스니펫만 확보, 미검증) | 2025, **날짜 확인불가/미검증** |

**검증 노트 (규칙 3):**
- 저자가 보유한 **MarketsandMarkets "O&G ≈27%"** 수치는 공개 페이지에서 명시 %로 직접 노출되지 않음(상세 %는 유료 보고서). 그러나 **같은 MnM의 공개 수치 2개로 파생 재현 가능**: MnM O&G NDT 시장 = 2025년 **$4.06B** → 2030년 $6.20B (8.8% CAGR); MnM 전체 NDT&Inspection 시장 = 2025년 **$14.99B**. **$4.06B ÷ $14.99B = 27.1%** → 저자의 27%와 사실상 일치. [출처: [MnM 보도자료](https://www.marketsandmarkets.com/PressReleases/oil-gas-ndt-inspection.asp), [PRNewswire](https://www.prnewswire.com/news-releases/oil-and-gas-ndt-and-inspection-market-worth-6-20-billion-by-2030---exclusive-report-by-marketsandmarkets-302646604.html)] (2025–2026, **최신**)
- **독립 교차검증**: Mordor Intelligence가 별도로 O&G = **25.50%**(2025) 라고 발표 → MnM 파생치(27.1%)와 1.6%p 차이로 수렴. 두 기관 교차로 **O&G ≈ 25.5–27%**가 견고함.
- 정의에 따라 편차 존재: "NDT product"만 좁게 보면 18.5%(FBI, 오래됨), Equipment+Services로 보면 29.4%(market.us, 미검증). 중심값은 **25–27%**.
- **석유화학/정유/해상은 통상 O&G(특히 다운스트림)에 포함 집계**됨. 별도 "petrochemical only" % 슬라이스는 공개 보고서에서 분리 제공되지 않음 → 갭(§7 참조).

---

## 2. 위험구역(ATEX/밀폐공간) 작업 빈도 데이터

**정직한 핵심 결론: "NDT 현장작업 중 ATEX/위험구역에서 발생하는 비율"을 직접 수치로 발행한 시장보고서·통계는 발견되지 않음.** 아래는 정성적·구조적 근거이며, §6에서 추정으로 연결한다.

**확인된 정성 근거 (출처 있음):**
- 정유소 공정구역(crude/vacuum distillation, hydrocracker, reformer, FCC, alkylation, 탱크팜) 다수가 **Zone 1**(상시·빈번 가연성 증기)으로 분류. 정유소 공정 area의 **대부분이 Zone 2**(고장조건시 단시간)로 분류됨. 탱크팜의 탱크 둘레·플로팅루프 씰·벤트·드레인섬프는 **Zone 0/1**. [출처: [HSE Blog ATEX Zones](https://www.hseblog.com/atex-zones-equipment/), [AIS Field](https://aisfield.com/atex/) (2025-11, **최신**)]
- 해상 플랫폼/FPSO: 드릴링 모듈, mud processing, wellhead, 펌프룸, 컴프레서, LNG 이송, chemical injection skid 등 **공정 모듈 전반이 Zone 1/Zone 2** 로 분류. 원유·가스를 다루는 공정 모듈·펌프룸은 위험구역으로 규정됨. [출처: [TLS Offshore](https://www.tls-containers.com/tls-blog/identifying-zone-0-zone-1-and-zone-2-hazardous-areas), [Maritime Executive](https://maritime-executive.com/features/understanding-hazardous-area-classification-on-ships-and-offshore), [PlantFCE FPSO HAC](https://plantfce.com/blog/posts/fpso-hazardous-area-classification/) (날짜 일부 미상)]
- 검사 자체가 규제됨: **EN IEC 60079-17** 이 위험구역 설비에 대해 visual/close/detailed 3종 검사를 의무화. [출처: [HSE 공식](https://www.hse.gov.uk/comah/sragtech/techmeasareaclas.htm)]
- 밀폐공간 사고통계(BLS): 2011–2018 미국 밀폐공간 사망 1,030명(연 88–166명) — 밀폐공간 작업이 산업현장에 광범위함을 방증(직접 NDT % 아님). [출처: [EHS Insight](https://www.ehsinsight.com/blog/confined-space-safety-osha-regulations) (날짜 미상, **오래됨 가능**)]

**구조적 함의 (왜 O&G NDT의 상당부분이 위험구역인가):**
- API 510(압력용기)/570(공정배관)/653(저장탱크) in-service 검사 대상 자산 = 압력용기·공정배관·저장탱크·공정유닛인데, 이들은 정의상 **공정구역(Zone 1/2)·탱크팜(Zone 0/1)·해상모듈** 안에 위치. 즉 O&G/석유화학 NDT 현장작업의 검사 대상물 자체가 분류구역 안에 있음.
- **단, "그 비율이 정확히 몇 %인지" 명시한 출처는 없음** → §6에서 [추정]으로 처리.

---

## 3. ATEX 구역 폰 반입 금지 — 근거 (확실히 확인됨)

**결론: 비인증(소비자용) 폰·전자기기의 Zone 0/1/2 반입 금지는 규제·1차 출처로 확인됨.**

- **HSE (영국 보건안전청, 1차 규제 출처)**: 위험구역에서는 "해당 zone에 맞게 분류된 전기설비·계측기만 사용" 가능. 표로 명시 — **Zone 0: Category 1(본질안전, EN 50020)만**, Zone 1: Category 1 또는 2, Zone 2: Category 2 또는 3. → 비인증 전기기기(일반 스마트폰 포함)는 분류구역에서 사실상 금지. [출처: [HSE](https://www.hse.gov.uk/comah/sragtech/techmeasareaclas.htm) — 페이지 2004 갱신, **오래됨**이나 규제원칙은 현행]
- **ATEX Directive 2014/34/EU (현행 EU 법)**: 자체 점화원을 갖고 폭발성 분위기에서 사용되는 장비를 규율. 소비자 폰은 점화방지 설계가 아니어서 Zone 1/2에서 스파크→폭발 유발 가능. **ATEX/IECEx 인증 기기만 사용**, 인증은 EN 60079-11(본질안전) 등 충족 필요. [출처: [DNV ATEX 인증](https://www.dnv.com/services/atex-product-certification-5985/), [EU Single Market ATEX](https://single-market-economy.ec.europa.eu/single-market/goods/european-standards/harmonised-standards/equipment-explosive-atmospheres-atex_en), [ATEX directives - Wikipedia](https://en.wikipedia.org/wiki/ATEX_directives) (현행)]
- **현장 적용(정유소)**: "Zone 1·Zone 2 정유소에서 본질안전 전화는 선택이 아니라 필수 안전요건. 적절한 인증 없이는 위험구역에 설치·운용 불가." [출처: [Joiwo](https://www.joiwo.com/News/why-intrinsically-safe-telephones-are-essential-in-atex-zone-1--zone-2-refineries) (날짜 미상)]
- 인용: "Consumer phones are not designed to prevent ignition and can spark explosions in Zone 1 or Zone 2 locations... Only use ATEX- or IECEx-certified devices." [출처: [Heating&Process](https://www.heatingandprocess.com/the-shocking-truth-about-fake-atex-mobile-phones-compliance-or-catastrophe/)]

→ **우리 제품의 모트 전제(위험구역에서 일반폰·인터넷 금지)는 규제로 뒷받침됨.**

---

## 4. ATEX 인증 기기 시장 (디지털 도구 수요의 간접 증거)

**결론: 폭발방지/본질안전 모바일 기기 시장은 실재하며 성장 중 — 위험구역에서 디지털 도구를 "원한다"는 수요가 입증됨. O&G가 최대 수요처.**

| 지표 | 수치 | 출처 | 날짜/최신성 |
|---|---|---|---|
| 폭발방지 모바일통신기기 시장 | **$0.71B(2025) → $1.07B(2030), 8.56% CAGR** | [Mordor Intelligence](https://www.mordorintelligence.com/industry-reports/explosion-proof-mobile-communications-devices-market) | 2025 기준, **최신** |
| 동 시장 — **O&G 비중** | **39.87%** (최대 end-user) | Mordor (동상) | 2024, 경계(borderline) |
| 동 시장 — **Zone 1 기기 비중** | **45.34%** | Mordor (동상) | 2024 |
| 동 시장 — 제품: 스마트폰 66.72%, **태블릿 최고성장(8.66% CAGR)** "AR/SCADA 대시보드 수요" | — | Mordor (동상) | 2024 |
| 본질안전(IS) 스마트폰 시장 | **$1.2B(2024) → $3.8B(2033), 13.7% CAGR** | [Dataintelo](https://dataintelo.com/report/atex-certified-cellular-device-market/), [MarketIntelo](https://marketintelo.com/report/intrinsically-safe-smartphone-market) | 2024 기준, 집계기관 신뢰도 보통, **경계** |
| "산업 안전관리자의 80%가 Zone 1/21 작업에 ATEX/IECEx 인증기기를 요구" | 80% | Dataintelo 스니펫(원출처 미검증) | **날짜미상·저신뢰 — 참고용** |

**시사점:** (1) O&G가 ATEX 기기 수요의 최대 단일 산업(≈40%), (2) Zone 1(가장 엄격)이 기기 수요의 ~45% → 가장 위험한 구역에서 디지털화 수요가 큼, (3) **태블릿이 AR/SCADA 용도로 최고 성장** → 위험구역 온디바이스 데이터·시각화 수요의 직접 신호. 주요 벤더(Bartec, i.safe MOBILE, Aegex 등)와 가격대($2k~ 수준)는 별도 확인 필요(§7 갭).

---

## 5. 위험구역에서 기술자가 현재 쓰는 방법 (데스크 신호)

- 본질안전(IS) 태블릿/앱이 위험구역 검사용으로 마케팅·도입되고 있음: 사진촬영·바코드/RFID 스캔·결함 주석·체크리스트 첨부 등 페이퍼리스 검사 앱 사용. [출처: [Intrinsically Safe Store — IS Tablets for Inspections](https://intrinsicallysafestore.com/blog/inspection-effective-audits-and-inspections-in-hazardous-areas-a-comprehen/) (2024-04-10, **오래됨**)]
- 도입효과 신호(사례, 출처 정성): "한 대형 석유사가 전통적 검사방식을 IS 태블릿으로 교체 → 효율 30%↑, 안전사고 감소." 단, "전통적 방식"이 종이인지 명시 안 됨(약한 신호). [출처: 동상]
- ndt.net 포럼에 위험구역/검사기술자 스레드 다수 존재(예: "Inspection & Maintenance Technicians", "Hazards of NDT") — 단 직접 본문 접근 실패(§7, 403).
- **갭**: "현재 종이를 쓰는가 vs IS기기를 쓰는가"의 실제 분포를 보여주는 1차 포럼/설문 데이터는 본 데스크 패스에서 충분히 확보 못함(미열람 스레드 + 벤더 마케팅 편향). 1차 조사 필요 영역.

---

## 6. 결론 — 출처 기반 ATEX 비중 범위 (정직한 구분)

**SOURCED (출처로 직접 뒷받침):**
- NDT 시장에서 **O&G 비중 = 25.5%(Mordor, 2025, 최신) ~ 27.1%(MnM 파생, 2025, 최신)**. 정의 넓히면 29.4%(market.us, 미검증)까지, 좁히면 18.5%(FBI product, 오래됨). **중심·교차검증값 ≈ 25–27%.**
- 폭발방지 모바일기기 시장에서 **O&G가 단일 최대 수요처(≈39.9%)**, Zone 1이 ~45% → O&G NDT가 위험구역과 강하게 결부됨을 간접 입증.
- 폰 반입 금지·ATEX 인증 의무 = 규제로 확정.

**DERIVED / [추정] (출처 없음 — 명시적 추정):**
- "O&G/석유화학 NDT 현장작업 중 분류 위험구역(Zone 0/1/2) 안/인접에서 일어나는 비율"의 **공개 수치는 없음.** 구조적으로 검사대상(압력용기·공정배관·탱크·해상모듈)이 공정/위험구역 내에 있으므로 **[추정] 약 60–85%**로 본다(근거: 정유소 공정 area 대부분 Zone 2, 탱크/해상모듈 Zone 1/2 — 단 정확 % 미발행).
- 위 둘을 곱하면: NDT 시장 중 **O&G발(發) ATEX-노출 작업 ≈ 25–27% × 0.6–0.85 = [추정] 약 15–23%**가 "O&G 안에서만" ATEX 결부.
- 여기에 **비(非)O&G의 위험구역/밀폐공간 NDT**(화학·석유화학 별도집계분, 발전소 보일러·밀폐공간, 해상·조선, 일부 제조)를 더하면 합산 비중이 올라감. 이 추가분은 **[추정] +10–15%p**(독립 % 출처 없음).

**→ 종합 출처기반 권장 범위:**
> **NDT 현장작업 중 ATEX/위험·밀폐구역 비중 ≈ 25–35% [부분 출처 + 추정 결합].**
> - 이 중 **하한 ~25%는 사실상 출처 기반**(O&G NDT 비중 자체 ≈ 25–27%이고, 그 대부분이 위험구역과 결부 — 보수적으로 O&G 비중 ≈ 하한으로 사용).
> - **상한 30–38%(저자 기존 추측)는 "출처로 완전 입증되지 않음."** 30%까지는 O&G(25–27%) + 발전/화학/해상 밀폐공간 작업을 더하면 방어 가능하나, **35–38%는 추정 영역**이며 발행 수치가 뒷받침하지 않는다.

**저자 추측(30–38%)에 대한 정직한 판정:**
- **하한 30%는 "근접 방어 가능"** (O&G ~27% + 타 산업 위험/밀폐구역 작업 가산).
- **상한 38%는 출처 미입증** — 권장은 **"25–35%, 그중 ~25%는 출처, 상단은 추정"** 으로 표기하거나, 더 보수적으로 **"O&G+석유화학 NDT ≈ 25–27%(출처) + 그 안의 ATEX 결부분 및 타산업 위험구역분은 추정"** 으로 분해 서술할 것.
- 정확한 "ATEX %" 단일 수치는 **어떤 시장보고서도 발행하지 않으므로**, 1차 조사(현업 인터뷰·검사사 설문·시설 HAC 도면 샘플) 없이는 출처로 못 메우는 비가역 갭.

---

## 7. 접근 실패 체크리스트 (규칙 1)

- [x] https://market.us/report/non-destructive-testing-equipment-and-services-market/ — O&G 29.4% NDT 점유율 본문 확인 — **browsermcp 재조사 성공 (2026-06-29)**: O&G 29.4%·Portable 47.8% 확인, 발행 2026-04(최신) → §8
- [x] https://www.ndt.net/forum/thread.php?msgID=64925 — 위험구역 검사기술자 실제 현장 발언 — **browsermcp 재조사 성공 (2026-06-29)**: 실제로는 OPG **채용공고**(2016, 오래됨)였음 — 위험구역 토론 아님. "detailed concise technical reports + MS Office 능력" 요구만 확인. (당초 추정 빗나감, 정직 기록) → §8
- [ ] "정유소/해상 공정 area 중 위험구역 분류 면적 비율(%)" — Zone별 면적 비중 정량 — 공개 발행 수치 미존재(IP15/API RP500 모델코드는 분류 방법론만 제공, 시설별 % 미공개) — 2026-06-29
- [ ] "NDT 현장작업 중 ATEX/밀폐구역 발생 비율(%)" 직접 통계 — 핵심 타깃 수치 — 어떤 시장보고서도 미발행(1차 조사 필요 비가역 갭) — 2026-06-29
- [ ] 석유화학/petrochemical "단독" NDT 시장 % (O&G와 분리) — O&G 내 세분 — 공개 보고서가 O&G에 통합 집계, 분리 미제공 — 2026-06-29
- [x] ATEX 인증 폰/태블릿 벤더별 가격·트랙션(Bartec, i.safe MOBILE, Aegex) — 수요 깊이 검증 — **D-4 보강 완료 (2026-06-29)**: 가격·Android/Google Play 여부 확보 → §8-2. (단 벤더별 named 고객·출하대수는 1차 트랙션이라 데스크 미확보 = 잔여 갭)
- [ ] "산업 안전관리자 80% ATEX 기기 요구" 원출처 — 수요 강도 1차근거 — Dataintelo 스니펫만, 원출처·방법론 미검증(저신뢰) — 2026-06-29

---

### 규칙 2 메모 (browsermcp 재조사) — ✅ 수행 완료 (2026-06-29, 적대적 검증 Round 1 D-3 보강)
당초 디그는 WebSearch+WebFetch 전용이었으나, 사용자가 browsermcp를 연결하여 **차단 항목의 순차 재조사를 실제 수행함**. 결과는 §8 참조. (market.us O&G 29.4% 확인, ndt.net msgID=64925는 채용공고로 판명.) 남은 [ ] 항목은 "공개 발행 수치 미존재"(비가역) 또는 "벤더 named 고객·출하대수"(1차 트랙션) 로, browsermcp로도 메울 수 없는 항목이다.

---

## 8. Rule 2 browsermcp 재조사 + D-3/D-4 보강 (2026-06-29)

### 8-1. browsermcp 차단 출처 재조사 (D-3)
- **market.us NDT Equipment & Services 보고서 (발행 2026-04, 최신)** — 본문 직접 확인:
  - **Oil & Gas = 29.4%** (최대 end-user), **Portable Equipment = 47.8%**("field inspection demand"로 현장 이동성 수요 반영), 시장 $1,078.1M(2025)→$2,120.7M(2035) 7.0% CAGR, APAC 43.6%.
  - → O&G 비중이 이제 **3개 기관 교차확인**: Mordor 25.5% / MnM 파생 27.1% / **market.us 29.4%**. 견고 범위 **25.5–29.4%, 중심 ~27%**.
  - 부수 확인(반대신호·확증편향 점검): market.us도 AI를 **공급측 서사**로 기술 — "According to Trinity NDT, AI-based image analysis... 95% detection... 60–70% review time 감소"(벤더 인용). + Restraint로 **"High Equipment Costs and Specialist Workforce Gaps Restrict Adoption Among Mid-Size Industrial Operators"** = 소형 사업자 비용장벽으로 2-tier 시장 → 솔로/소형 세그먼트가 구조적으로 과소공급됨(우리 기회와 정합).
- **ndt.net msgID=64925** — 당초 "위험구역 검사기술자 발언"으로 추정했으나, 실제 본문은 **Ontario Power Generation 채용공고**(2016-09, 오래됨)였음. 위험구역 토론 아님. 유일한 관련 신호: 직무요건에 "Ability to prepare **detailed concise technical reports**" + "Good technical skills (**Microsoft office**)" → 리포트 작성이 핵심 직무이고 현재 도구가 MS Office임을 재확인(약한 보강). **추정이 빗나간 점 정직 기록.**

### 8-2. ATEX 인증 기기 벤더 — 가격·Android 구동 여부 (D-4)
> 모든 가격 리셀러/벤더 라이브 리스팅 2026-06-29 접속 확인. 라이브가 = (접속 2026-06, 최신).

| 벤더/모델 | 가격(USD) | 인증 존 | OS / **Google Play 구동** | 출처 | 날짜 |
|---|---|---|---|---|---|
| **i.safe MOBILE IS540.1** (폰) | **$3,125** | Zone 1/21 | **Android 14 + Android Enterprise Recommended = O** | [exloc.com](https://www.exloc.com/products/i-safe-mobile-is540-1-intrinsically-safe-c1d1-smartphone) | 2026-06, 최신 |
| **i.safe MOBILE IS930.1** (태블릿) | **$4,224** | Zone 1/21 | **Android 13 + AER Rugged = O** | [exloc.com](https://www.exloc.com/products/i-safe-mobile-is930-1-intrinsically-safe-tablet) | 2026-06, 최신 |
| **Bartec SP9EX1** (폰, 5G) | **$2,700** | **Zone 0**+1/21+Div1 | Android 13 (GMS 추정[추정]) | [intrinsicallysafestore.com](https://intrinsicallysafestore.com/product/bartec-sp9ex1-explosion-proof-5g-smartphone/) | 2026-06, 최신 |
| **Bartec Pixavi Phone** (단종) | 비공개 | Zone 1/21+C1D1 | Android 11 + **Google Play 명시 O** | intrinsicallysafestore.com | 2026-06, 단종 |
| **Ecom Smart-Ex 03 DZ1** (폰) | 비공개(확인실패) | Zone 1/21+Div1 | **Android 13 + AER = O** | [ecom-ex.com](https://www.ecom-ex.com/products/communication/cell-phones/smart-ex-03-dz1/) | 2026-06, 최신 |
| **Aegex 10** (태블릿) | €2,459(≈$2,650) | Zone 1+C1D1 | ⚠️ **Windows 10 IoT → Android 앱 구동 불가** | [atexshop.com](https://www.atexshop.com/aegex-10-is-intrinsically-safe-tablet.html) | 2026-06, 단종 |

**기기 시장 규모(D-4 재확인):** 폭발방지 모바일 $0.71B(2025)→$1.07B(2030) 8.56% CAGR; IS 스마트폰 단독 $1.2B(2024)→$3.8B(2033) 13.7%; O&G 39.87%·Zone 1 45.34%·북미 29.83%; 선두 5社(i.safe·BARTEC·Sonim·Aegex·Getac) 합산 ~47%. (Mordor, 2025-10, 최신)

**시사점 (명세·전략):**
1. **우리 Android 앱이 주력 ATEX 기기에서 그대로 구동됨** — i.safe(IS540.1/IS930.1)·Bartec(Pixavi/SP9EX1)·Ecom(Smart-Ex 03)이 표준 Android 13/14 + Google Play. **단 Aegex만 Windows라 Android 전략에서 제외.** → "iOS+Android 크로스플랫폼"의 Android 축이 ATEX 생태계와 정합.
2. **고객은 위험구역 모바일 워크플로에 이미 대당 ~$2,900–4,224 지출** → 그 위에서 돌릴 가치 있는 앱에 월 구독 지불 여력이 있다는 강한 간접 신호(드러난 선호). (교차확인: UK 리셀러 ableinstruments **browsermcp 개봉(2026-06-29)** — i.safe **IS930.1 £2,295 ex VAT≈$2,900**, Android 13 + Android Enterprise Recommended 재확인. 지역/리셀러별 편차 ~$2,900(UK)–4,224(US exloc).)
3. **잔여 갭(정직):** 벤더별 named 고객·실제 배포 대수 같은 1차 트랙션은 데스크 미확보(Aegex-Microsoft 파트너십만 정성 확인). 1차 조사 영역.
