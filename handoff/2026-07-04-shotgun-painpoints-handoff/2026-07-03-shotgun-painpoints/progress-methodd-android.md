# Method D 5분 킬게이트 — Android on-device LLM 후보 (C06~C10)

세션: 2026-07-03-shotgun-painpoints
실행일: 2026-07-04 (오늘 날짜 date +%F 확인 완료)
목적: CLAUDE.md 규칙6-3 공통다운스트림 §2 조기 킬러게이트(Method D) — 펀딩$10M+ 경쟁사 존재 여부 + 빅테크 로드맵 겹침(Android AICore/Gemini Nano 네이티브 해결 위험)만 확인. DP헌팅/Stage2 착수 금지.
도구: WebSearch만 사용 (ET Playwright 미사용 — 이번 태스크 범위에 ET 불필요).

## 진행 현황

- [x] C06 안드로이드 AICore/Gemini Nano 가용성체크+GGUF폴백 SDK — 완료 — KILL — backup: raw/methodd-android/C06.md — 2026-07-04 12:00
- [x] C07 GPU/NPU→CPU 안전폴백 런타임 래퍼 — 완료 — KILL — backup: raw/methodd-android/C07.md — 2026-07-04 12:00
- [x] C08 양자화 프리셋 검증 도구 — 완료 — PASS — backup: raw/methodd-android/C08.md — 2026-07-04 12:00
- [x] C09 OEM 백그라운드킬 회피+체크포인트 재개 SDK — 완료 — PASS — backup: raw/methodd-android/C09.md — 2026-07-04 12:00
- [x] C10 온디바이스↔클라우드 하이브리드 라우팅 — 완료 — KILL — backup: raw/methodd-android/C10.md — 2026-07-04 12:00

## 규칙1 체크리스트 (접근 실패 항목)

(없음 — 모든 WebSearch 쿼리가 결과를 반환함. 단, "직접 매칭 펀딩 스타트업 미확인"은 검색 실패가 아니라 실제 미존재 판정으로 각 raw 파일에 근거와 함께 기록함.)

## 규칙 5-5 재료 추적표 (이 관문에서 생성된 재료 → 다음 단계 전달 여부)

| 이 단계에서 수집한 재료 | 개수 | 다음 단계에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| PASS 후보 (C08, C09) | 2 | 사용자 보고에 명시, Stage2 대상으로 표시 — 실제 Stage2 착수는 이번 태스크 범위 밖(Y=표시함, 착수는 별도) | — |
| KILL 후보 (C06, C07, C10) | 3 | 오디언스 전체 폐기 아님 — 카브아웃 각도 각 1개씩 플래그, 세션 종료 전 Y/N 상태로 닫아야 함(현재 N=미검증 상태로 등록, 사유: 이번 태스크는 Method D 게이트 자체가 목적이라 카브아웃 심층검증은 Stage2 범위) | 카브아웃 3건 모두 미검증(N) — 다음 세션/Stage2에서 반드시 재확인 필요 |
| 카브아웃 각도 (C06 크로스플랫폼 폴백, C07 버티컬 turnkey래퍼(약함), C10 서드파티 임베더블SDK) | 3 | N | 이번 태스크 범위는 Method D 게이트까지만 — 카브아웃 자체 검증은 다음 단계(Stage2 진입 전 별도 조사)로 이월. 방치 금지 원칙에 따라 이 표에 명시적으로 등록함. |

