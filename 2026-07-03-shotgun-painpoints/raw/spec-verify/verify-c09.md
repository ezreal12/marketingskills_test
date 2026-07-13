# 적대적 검증 — C09 제품 명세 (독립 에이전트, 2026-07-05)

대상: `2026-07-03-shotgun-painpoints/candidates.md` C09 섹션(909~919행) + 전문 `raw/product-spec-c09/SPEC-DRAFT.md`
근거자료: `raw/product-spec-c09/competitor-research.md`, `raw/product-spec-c09/progress.md`, `raw/stage3-c09/01-02`
적용 규칙: CLAUDE.md 규칙4 §4-2B(설계 산출물 검증 체크리스트, 8항목) + §4-3(이진판정, 무편향)

## 독립 재검증 수행 내역 (추측 금지, 실제 Read/WebFetch/WebSearch)

1. candidates.md C09 섹션(909~919행) Read 완료 — 41.5/100 REJECT(경계선) 확인.
2. SPEC-DRAFT.md 전문(160행) Read 완료.
3. competitor-research.md, progress.md Read 완료.
4. **독립 WebFetch https://dontkillmyapp.com/problem** — "documentation/wiki site, not SDK/library", 인용문 "To help set things right whenever possible..." 확인 일치. SPEC-DRAFT §3·§7의 "무료 문서/위키일 뿐 SDK 아님" 주장 = **뒷받침됨(일치)**.
5. **독립 WebFetch https://docs.runanywhere.ai/** — "no information about checkpointing or resuming in-progress LLM inference... resume relates to model downloads, not inference state" 확인. SPEC-DRAFT §3·§7의 "RunAnywhere는 체크포인트/재개 기능 미제공(모델 다운로드 재개만)" 주장 = **뒷받침됨(일치)**.
6. **독립 WebSearch "Android 15 foreground service dataSync mediaProcessing timeout onTimeout 6 hours"** — developer.android.com 공식문서 내용(6시간 롤링, onTimeout(int,int), 수초내 stopSelf() 요구, 포그라운드 복귀 시 리셋) 확인. SPEC-DRAFT §1 시나리오B·§4 컴포넌트1의 메커니즘 서술과 **정확히 일치**.
7. **독립 WebFetch github.com/urbandroid-team/dont-kill-my-app/issues/1142** — Motorola batterycare 매시 정각 킬 이슈, LLM/추론/체크포인트 언급 전무 확인. SPEC-DRAFT §7의 "설정 정보 요청 패턴, 코드화 요청 아님" 주장 = **뒷받침됨(일치)**.

→ 경쟁사 실체 확인(dont-kill-my-app=문서, RunAnywhere=체크포인트 미제공) 및 플랫폼 메커니즘 서술은 **날조·과장 없이 원문과 일치**. 이 부분은 결함 없음.

## §4-2B 8항목 판정

| # | 항목 | 판정 | 근거 |
|---|---|---|---|
| 1 | 근거 추적성 | 충족 | §7 표에서 사실상 전 항목이 실제 WebFetch/WebSearch 출처(URL+날짜) 또는 ⚠️가정 태그로 추적됨. 근거 없는 단정 발견 못함. |
| 2 | 가정 명시 | 충족 | 가격($49~99), 전환율 15%, 유료50팀, KV캐시 저장가능 크기상한, OEM DB 갱신속도 우위 등 미검증 항목 전부 ⚠️가정 태그 부착. 숨은 가정 없음. |
| 3 | tech-push 색출 | **미충족(결함)** | 핵심 차별기능(추론 체크포인트/재개) 자체를 직접 요청한 실제 VOC가 단 1건도 확인 안 됨 — §7 스스로 "GitHub 이슈 원문에 '온디바이스LLM+체크포인트' 요청이 없음"을 인정. 이 기능은 "문서 위키의 정보 vs 범용SDK의 실행인프라"라는 두 개의 별개 불만을 저자가 논리적으로 연결해 추론한 산물이지, 고객이 직접 요청한 결과물이 아님. §4-2-4 독립DP 5개(candidates.md 갭1)는 GitHub 이슈/포럼 원문을 추가로 읽는 **데스크 리서치로 확보 가능한 범위**(1차 인터뷰가 아님)인데도 이번 명세 작업에서 "작업범위 밖"이라며 착수하지 않고 이관만 함. 정직하게 승계한 것은 맞으나(과장 없음), 메울 수 있는 갭을 안 메운 것 자체가 §4-3 FAIL 사유. |
| 4 | 결과 vs 메커니즘 | **미충족(결함)** | 차별점 서술(§3 요약, §4 아키텍처)이 전부 메커니즘 자랑("KillSignalDetector", "TimeoutInterceptor", "OEMWatchdog", 체크포인트 JSON 스키마)에 집중. 고객(개발자)의 실제 결과 지표 — 예: "백그라운드킬 관련 1점 리뷰 비율 감소", "사용자 이탈률 감소", "지원티켓 감소" 등 — 가 정량 목표로 전혀 정의되지 않음. §6 성공기준도 기술 AC(저장성공률 등)와 비즈니스 AC(전환율·고객수)만 있고, 그 사이를 잇는 "고객 결과" 계층이 빠짐 — 순수 메커니즘 스펙에 가까움. |
| 5 | 가격 정합성 | **미충족(결함)** | §5·§7에서 "유사 유료SDK 부재로 앵커 없음"이라 정직히 인정했으나, 인접시장(모바일 크래시리포팅/APM SDK — Firebase Crashlytics, Bugsnag, Instabug, Embrace 등 유사 구조의 MAU기반 티어 SaaS)으로 유사 WTP를 데스크로 앵커링하려는 시도가 전혀 없음. 이는 §4-2B-5가 요구하는 "경쟁·유사 앱의 실제 가격"에 해당하는 데스크 조사가 가능한데도 시도 안 한 경우 — 직접 경쟁사가 없다고 해서 인접 카테고리 앵커링까지 포기할 근거는 없음. |
| 6 | 범위 적정성 | 충족 | MVP가 Android 전용·OEM 3사·단일세션·프레임워크 어댑터 1개로 축소돼 있고, 바텀업 TAM($18만~$120만 ARR)·1인/소규모팀 리소스 대비 과대하지 않음. v2 항목(iOS, 멀티세션, 암호화, RN/Flutter, 대시보드)도 명확히 분리됨. |
| 7 | 반증 | 충족 | §8에 5개 반증 시나리오, 그중 최소 3개(1·3·5)가 핵심 가치제안 자체를 직접 위협하는 진지한 자기 반박(인프라복잡도 랜드마인 실현, KV캐시 시간제약 실패, 독립DP 미확보로 인한 고통강도 과대평가 가능성)을 포함. 확증편향 회피 노력 확인됨. |
| 8 | 측정 가능성 | 충족(단 근거 약함은 별도 결함) | §6 기술 AC(3개 실기기 100회 반복, 체크포인트 성공률≥95%, 재개정합성≥99%, onTimeout→저장<3초, 통합<4시간)와 비즈니스 AC(전환율≥15%, 유료50팀, 오탐지<5%) 모두 숫자·측정방법이 구체적으로 정의돼 측정 가능한 형태임. (단 비즈니스 AC의 수치 앵커 부재는 항목 2/5의 가정 문제이지 측정가능성 자체의 결함은 아님.) |

## 무편향 원칙 준수 확인

기본값 FAIL 원칙 적용, "Phase 1이니 완화" 류 문장 사용 안 함. §4-2B 8항목을 그대로 적용해 3개 항목(3,4,5)에서 데스크 리서치로 메울 수 있는 결함을 확인.

## 특별 중점확인 결과 (작업지시 3개 항목)

1. **§4-2-4 독립DP5 갭의 정직한 승계 여부**: **정직함, 과장 없음.** SPEC-DRAFT §7·§8-5, progress.md 재료추적표 모두 "미해소갭, 이번 작업 범위 밖, 신규 해소 안 함"이라고 명시. candidates.md 원 판정(41.5/100 REJECT 경계선)도 그대로 유지·인용. 승계 자체는 결함 없음 — 단, 위 tech-push 항목(#3)에서 지적했듯 "갭을 알면서 메꾸지 않은 것"은 별개로 FAIL 사유.
2. **dont-kill-my-app=문서 vs RunAnywhere=체크포인트없음 주장 대조**: 독립 WebFetch로 재확인 완료, **둘 다 실제 원문과 일치**. 날조·과장 없음.
3. **§6 성공기준 측정가능성**: 기술 AC는 명확히 측정 가능(기기 3대·100회 반복·정량 임계값). 비즈니스 AC도 형식은 측정 가능하나 수치 앵커가 전부 ⚠️가정(업계 벤치마크 부재)이라는 점은 이미 문서가 인정.

## 종합 판정: **FAIL**

**결함 목록 (데스크 리서치로 메울 수 있는데 안 메운 것):**
1. (§4-2B-3) 핵심 차별기능에 대한 직접 VOC 증거 부재 — GitHub/포럼 원문 추가 확보(독립DP 5개, candidates.md 갭1)를 이번 명세 작업에서도 미실행. 데스크 리서치(포럼·이슈 원문 정독)로 가능한 범위인데 "범위 밖"으로 이관만 함.
2. (§4-2B-4) 차별점이 메커니즘 서술에 머물고 고객 결과(outcome) 지표로 번역되지 않음 — "1점 리뷰 감소율", "이탈률 감소" 등 결과 지표를 최소 1개라도 정의해야 함.
3. (§4-2B-5) 가격 앵커링 시도 부재 — 모바일 크래시리포팅/APM류 인접 SDK 가격을 데스크로 조사해 최소 참고 앵커를 세워야 함(직접경쟁사 부재는 앵커링 포기의 근거가 아님).

**보강 방법 제안:**
- 결함1: GitHub `urbandroid-team/dont-kill-my-app` 이슈 181건 중 최소 10~15건 원문을 추가로 정독하고, r/androiddev·Stack Overflow에서 "온디바이스 추론+백그라운드킬" 교차 키워드로 추가 서치해 독립DP 최소 5개(또는 미충족 시 그 사실을 §4-2-4 정식 절차로 재확정) 확보.
- 결함2: §6에 고객결과 계층 AC 1~2개 추가(예: "SDK 도입 앱의 백그라운드킬 관련 스토어 리뷰 비율 목표치" — desk로 유사앱 사례 조사 후 설정).
- 결함3: Firebase Crashlytics/Bugsnag/Instabug/Embrace 등 모바일 개발자 대상 유사 구조 SaaS(MAU 기반 티어)의 실제 공개 가격을 WebSearch로 조사해 §5 가격 근거표에 인접시장 앵커로 추가.

FAIL 사유 3건 모두 데스크 리서치로 메울 수 있는 결함이므로 조건부 PASS 불가 — 위 3건을 보강한 뒤 재검증 필요.
