# Progress — C09 제품 명세 작성 (2026-07-05)

- [x] 1단계: candidates.md C09 섹션(191~230행) 재독 — 완료 — 2026-07-05
- [x] 1단계: raw/stage3-c09/01-oem-killing-background.md, 02-competitors-platform-risk-tam.md 재독 — 완료 — 2026-07-05
- [x] 2단계: dont-kill-my-app 실제 콘텐츠 구조 조사(위키형 vs SDK) — 완료(문서/위키 확인) — backup: raw/product-spec-c09/competitor-research.md §1 — 2026-07-05
- [x] 2단계: RunAnywhere(YC W26) 실제 SDK 문서/기능 조사 — 완료(체크포인트/재개 미제공 확인) — backup: raw/product-spec-c09/competitor-research.md §2 — 2026-07-05
- [x] 2단계: Android15 FGS onTimeout() 메커니즘 공식문서 확인 — 완료 — backup: raw/product-spec-c09/competitor-research.md §3 — 2026-07-05
- [x] 3단계: SPEC-DRAFT.md 8개 섹션 작성 — 완료 — backup: raw/product-spec-c09/SPEC-DRAFT.md — 2026-07-05

## 재료 추적표 (규칙 5-5)

| 이 단계에서 수집한 재료 | 개수 | 다음 섹션에 실제로 넘겼나? | 사유 |
|---|---|---|---|
| dont-kill-my-app 실체 확인(문서/위키) | 1건 | Y | §1 워크플로우, §3 차별점표에 반영 |
| RunAnywhere 기능 확인(체크포인트 미제공) | 1건 | Y | §3 차별점표에 반영 |
| Android15 onTimeout() 메커니즘 | 1건 | Y | §1 시나리오B, §4 컴포넌트1·2에 반영 |
| GitHub Issue #1142 원문 인용 | 1건 | Y | §1 워크플로우 근거, §7 근거표에 반영 |
| candidates.md 기존 갭(독립DP5개 미충족 등) | 5건 | Y | §7·§8에 미해소 갭으로 명시 이관(신규 해소 안 함, 정직 표시) |

**참고**: 본 작업은 신규 웹리서치 범위를 "경쟁사 기능 확인"으로 한정했고(작업지시 2단계), 신규 DP헌팅(독립DP 5개 확보)은 지시 범위 밖이라 실행하지 않음 — SPEC-DRAFT.md §7에 미해소 갭으로 명시적으로 이관.

---

## ROUND1 — 적대적 검증 FAIL 대응 보강 (2026-07-05, 회고 기록)

검증 파일: `raw/spec-verify/verify-c09.md` (FAIL, 결함 3건: tech-push/독립DP, 결과vs메커니즘, 가격정합성)

- [x] 결함1 대응: 독립DP 추가 헌팅 — 완료 — backup: `competitor-research.md` §5-1 — 2026-07-05 15:13 (회고 기록)
  - 9개 경로 탐색(dont-kill-my-app 이슈 재검색 2건, Reddit/StackOverflow WebSearch 2건, llama.cpp/mediapipe/executorch GitHub 검색 3건, XDA WebSearch+WebFetch 2건) — 순증 0건, "미충족" 재확정
  - XDA 포럼 2건 HTTP403 — 규칙1 체크리스트 등재(`competitor-research.md` §5-1 하단)
- [x] 결함2 대응: §6 성공기준에 고객결과(outcome) 계층 3개 추가(스토어리뷰 개선·작업완료율·지원티켓감소) — 완료 — SPEC-DRAFT.md §6 — 2026-07-05 15:13 (회고 기록)
- [x] 결함3 대응: 인접시장(모바일 크래시리포팅/APM SDK) 가격 조사 — 완료 — backup: `competitor-research.md` §5-2, 반영: SPEC-DRAFT.md §5·§7 — 2026-07-05 15:13 (회고 기록)
  - Firebase Crashlytics(무료), Bugsnag($20~33/mo~), Instabug/Luciq($249~749/mo), Embrace(무료~커스텀) 확인
- [x] §8 반증 시나리오 갱신(5번 상향조정 + 6번 신규 가격저항 시나리오) — 완료 — SPEC-DRAFT.md §8 — 2026-07-05 15:13 (회고 기록)
- [x] ROUND1-FIXES.md 작성 — 완료 — 2026-07-05 15:13 (회고 기록)

## 재료 추적표 (규칙 5-5) — ROUND1 추가

| 이 단계에서 수집한 재료 | 개수 | 다음 섹션에 실제로 넘겼나? | 사유 |
|---|---|---|---|
| dont-kill-my-app 이슈 재검색 결과(0건 관련) | 2건 검색 | Y | §7 근거표·§8-5 갱신에 반영 |
| llama.cpp/mediapipe/executorch 이슈 검색 결과(0건 관련) | 3건 검색 | Y | 상동 |
| XDA/Reddit/StackOverflow 검색 결과(0건 관련 + 403 2건) | 4건 검색 | Y | 상동 + 규칙1 체크리스트 |
| 인접시장 가격 4개사 데이터 | 4건 | Y | §5 가격앵커, §7 근거표, §8-6 반증에 반영 |

**남은 갭(정직 표시)**: 독립DP 5개 기준은 이번 라운드로도 미충족 상태 유지(순증 0). 이는 candidates.md 원 판정을 뒤집을 사유가 아니라 오히려 강화하는 근거이며, §4-3에 따라 "1차 조사로만 해결 가능한 비가역 갭"(실제 사용자 인터뷰 없이는 이 니치의 실재 여부를 데스크로 더 확인할 방법이 소진됨)으로 문서화한다.
