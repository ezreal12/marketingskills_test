# Progress — Android x On-device AI Shotgun Painpoint Sourcing (2026-07-03)

## 채널별 진행상황
- [x] r/androiddev (Reddit) — 완료(제한적) — WebFetch가 reddit.com 도메인 자체를 차단해 원문 열람 불가, WebSearch 스니펫만 확보(직접 인용 불가 → 최종 클러스터 근거에서 제외) — 2026-07-03
- [x] issuetracker.google.com — 완료(제한적) — 로그인 요구로 원문 비공개, 대체출처(Google AI Developer Forum, GitHub google-ai-edge/gallery)로 대체 확보 — backup: raw/android/issuetracker/2026-07-03-aicore-gemini-nano-cluster.md — 2026-07-03
- [x] XDA Developers 포럼 — 완료(제한적) — WebFetch 403, WebSearch 스니펫으로 대체 확보(경량 인용) — backup: raw/android/xda/2026-07-03-fragmentation-battery-thermal.md — 2026-07-03
- [x] Hacker News — 완료 — backup: raw/android/hn/2026-07-03-llamacpp-android-perf.md, 2026-07-03-pixel10-gemini-nano.md, 2026-07-03-mediapipe-executorch-gpu-npu-cluster.md — 2026-07-03

## 접근 실패 체크리스트 (규칙 1)
(발생 시 아래에 추가)
- [ ] URL/검색쿼리 — 조사 목적 — 실패 사유 — YYYY-MM-DD

## 접근 실패 기록 (규칙 1, 실시간)
- [ ] https://xdaforums.com/t/any-local-only-llms-for-android-that-can-use-device-information-like-text-messages-or-calendars.4775877/ — XDA 스레드 원문 확인 — HTTP 403 — 2026-07-03
- [ ] https://xdaforums.com/t/android-system-intelligence-overheating-and-battery-drain.4596391/ — XDA 스레드 원문(배터리/발열) 확인 — HTTP 403 — 2026-07-03
- [ ] https://issuetracker.google.com/issues/365610883 — AICore Pixel8 이슈 원문 — 로그인 요구(비공개 처리) — 2026-07-03
- [ ] https://old.reddit.com/r/androiddev/search (WebFetch) — r/androiddev 온디바이스LLM 검색 — WebFetch 도구가 reddit.com 도메인 fetch 불가(하드 차단) — 2026-07-03
- [ ] https://www.reddit.com/r/androiddev/search (WebFetch) — 동일 — WebFetch 도구가 reddit.com 도메인 fetch 불가(하드 차단) — 2026-07-03

## 규칙2 재조사 필요 항목 (browsermcp)
- [ ] r/androiddev 온디바이스 LLM 스레드 원문 — WebFetch reddit.com 하드차단 — browsermcp로 재시도 필요 (사용자 익스텐션 활성화 필요할 수 있음) — 2026-07-03
- [ ] XDA 스레드 2건(로컬LLM 문자메시지 접근, ASI 발열/배터리) 원문 — HTTP 403 — browsermcp로 재시도 필요 — 2026-07-03
- [ ] issuetracker.google.com/issues/365610883 원문 — 로그인 요구 — browsermcp로 재시도 필요(로그인 상태에 따라 여전히 실패 가능) — 2026-07-03

## 규칙5-5 재료 추적표
| 이 단계에서 수집한 재료 | 개수 | 다음 단계(최종 응답)에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| HN 항목 (llama.cpp perf, Pixel10, MediaPipe/ExecuTorch) | 3 파일 | Y | |
| GitHub Issues (MediaPipe x2, ExecuTorch x2) | 4 | Y | |
| Google AI Dev Forum + GitHub gallery (AICore/Gemini Nano) | 2 | Y | |
| XDA WebSearch 스니펫(원문 미확보) | 2 | Y(경량 인용, 원문 미확보 태그 포함) | 원문 접근 실패, 재조사 대기중 |
| r/androiddev WebSearch 스니펫 | 0건 인용가능 | N | 원문 접근 전면 차단, 직접인용 불가 — 최종 응답에서 "r/androiddev 직접 인용 확보 실패"로 명시 |
