# Progress Log — 솔로프레너 운영 실태 리서치

세션 목적: "무엇을 만들까"가 아니라 "요즘 급증한 솔로프레너들이 실제로 어떻게 일하고, 어떻게 리서치·의사결정하고, 1인 기업을 어떻게 운영·유지하며, 수익/캐시플로우를 어떻게 관리하는지"를 조사.

계기: stripeeconomics.com "The Age of the Solopreneur" 게시글(2026-06-22) 브리핑 후 사용자가 후속 조사를 요청.

도구: `deep-research` 워크플로우(Scope→5갈래 Search→Fetch→3-vote Verify→Synthesize). 5개 축 각각을 별도 deep-research 실행으로 돌림.

## 축 구성 (사용자와 논의 후 확정)
1. 가치창출 워크플로우 & AI/자동화
2. 고객 확보 & 유통 채널
3. 의사결정 — 검증부터 피벗까지
4. 운영 인프라 & "진짜 솔로"의 경계 (아웃소싱 범위 + 번아웃/고립 관리)
5. 매출·캐시플로우 & 실패 사례 (생존자편향 상쇄)

## 실행 로그

- [x] 축1 가치창출 워크플로우 — 완료 — taskId: w65v52icm / runId: wf_4ea1e3b2-c0b — backup: raw/axis1-workflow-ai-automation.md — 2026-07-05
- [x] 축2 고객 확보·유통 — 완료 — taskId: wzo3as4xl / runId: wf_03d48567-8b4 — backup: raw/axis2-customer-acquisition-distribution.md — 2026-07-05
- [x] 축3 의사결정(검증~피벗) — 완료 — taskId: w2hpaj0fm / runId: wf_b57f861e-8b4 — backup: raw/axis3-decision-validate-to-pivot.md — 2026-07-05
- [x] 축4 운영인프라·솔로경계 — 완료 — taskId: wwwtnlaw9 / runId: wf_7975028f-276 — backup: raw/axis4-ops-infra-solo-boundary.md — 2026-07-05
- [x] 축5 매출·캐시플로우·실패사례 — 완료 — taskId: w9sy4zlod / runId: wf_35d8b63c-baf — backup: raw/axis5-revenue-cashflow-failure.md — 2026-07-05

모든 taskId 완료 알림 수신 완료 (규칙5-6 미해결 항목 없음).

## 재료 추적표 (규칙5-5)

| 이 단계에서 수집한 재료 | 개수 | 다음 단계(규칙4 적대적 검증)에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| 축1 confirmed findings | 5 | Y | |
| 축2 confirmed findings | 5 | Y | |
| 축3 confirmed findings | 9 | Y | |
| 축4 confirmed findings | 6 | Y | |
| 축5 confirmed findings | 5 | Y | |
| 5개 축 openQuestions/미확인 항목 | 총 18개 | Y (gaps.md로 이관) | |

## 다음 단계
- [x] 규칙4 적대적 검증 (신규 non-fork general-purpose 에이전트, PASS/FAIL) — 완료 — FAIL 판정, 결함 2건(발행일 미확인, 블로그 독립성 미확인) — 2026-07-05

## 규칙4 FAIL 보강 작업 (2026-07-05)
- [x] 작업1: 축2·축3 URL 13개 발행일 재확인 — 완료 (13/13 확인, 날짜미상 0건, 오래됨 7건/최신 6건) — backup: raw/rule4-fix-notes.md — 2026-07-05
- [x] 작업2: foundra.ai + psalmlog/entrepreneurloop/successknocks/lonelyentrepreneur 5개 사이트 전수 대조 완료 — 완료 — "콘텐츠팜 재작성" 원가설 기각, 대신 "5곳 모두 추적불가 수치를 독자 생성"이 실제 결함으로 재확인 — backup: raw/rule4-fix-notes.md — 2026-07-05 05:47
- [x] 규칙4 FAIL 보강 작업 전체 완료 — 완료 — 2026-07-05 05:47
- 참고: 이번 보강작업(발행일 확인 13건, 블로그 독립성 5건) 전부 WebFetch/WebSearch 접근 성공 — 규칙1(접근실패 체크리스트) 대상 아님. 잔여 방법론적 갭(추적불가 통계 등)은 raw/rule4-fix-notes.md에 기록.

## 규칙4 결함 보강 반영 (2026-07-05, 오케스트레이터 직접 수행)
- [x] raw/axis2, raw/axis3에 13개 URL 발행일 태그(최신/오래됨) 반영 완료 — 오래됨 7건 확인되어 해당 finding에 "요즘 관행 주장 시 주의" 경고 추가
- [x] raw/axis1, raw/axis2 핵심요약 과잉일반화 프레이밍 수정 완료 — N=1~2 사례를 "솔로프레너는 ~한다"로 확정 서술하던 것을 hedge된 표현으로 재작성
- [x] raw/axis3 핵심요약의 "장기(수년) 정체+번아웃" 프레이밍이 gaps.md의 "임계치 근거 전무" 인정과 모순되던 것 수정 — "개별 사례 3건"으로 재프레이밍
- [x] raw/axis4 finding #3(번아웃 대응 코크리에이터 네트워크) — 블로그 5곳 독립성 재확인 결과 "콘텐츠팜 재작성" 가설은 기각됐으나 "5곳 모두 상호불일치 통계를 근거없이 생성" 문제 발견 — confidence를 medium→low로 하향
- [x] gaps.md 재구성 — 기존 19개 항목 중 규칙1(접근실패) 기준에 실제로 부합하는 건 2개뿐임을 확인, 나머지 17개는 "방법론적 갭"으로 재분류(raw/axis*.md에 이미 보존)하고 규칙1 체크리스트에서 제외 — gaps-retry-gate.sh 훅 통과
- [x] 규칙4 적대적 검증 재실행 (신규 non-fork 에이전트) — 완료 — **2차도 FAIL**: (1) axis2 finding#5 3개 URL 발행일 미확인 잔존 (2) 규칙2(browsermcp 재조사)가 gaps.md의 규칙1 대상 2건에 대해 전혀 실행 안 됨 — 2026-07-05
- [x] axis2 finding#5 3개 URL 발행일 확인(WebFetch) 완료 — 전부 2026년 최신(05-18/05-11/04-24) — axis2 파일 반영 완료 — 2026-07-05
- [ ] 규칙2 browsermcp 재조사 시도 — **차단됨**: browsermcp 익스텐션 미연결("No connection to browser extension"). CLAUDE.md 규칙2 명시에 따라 임의 대체방법 시도 중단, 사용자에게 익스텐션 활성화 요청 필요 — 2026-07-05
