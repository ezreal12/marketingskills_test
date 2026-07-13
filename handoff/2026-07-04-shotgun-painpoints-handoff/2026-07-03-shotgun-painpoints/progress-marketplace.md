# Progress Log — 2026-07-03 Shotgun Painpoint Sourcing (Marketplace Channel)

목적: 1인 인디해커(안드로이드/엣지LLM/양자화/RAG/LLM에이전트 스킬) 샷건 전략 페인포인트 소싱.
채널: VS Code Marketplace(최우선), Chrome Web Store, (여유시) G2/Capterra.
규칙: CLAUDE.md 규칙6-3 입구C 최소깊이기준 — 앱당 낮은별점(1-3점) 리뷰 원문 10개+ 실제로 읽고 동일 패턴 3건+ 반복 확인해야 "반복 불만 확인됨" 기록 가능.
오늘 날짜: 2026-07-03 (date +%F 로 확인)

## 방법론 메모
- VS Code Marketplace: `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/{publisher}/extensions/{extension}/reviews?count=100` Gallery API가 원문 리뷰 JSON을 반환함을 확인 (curl로 검증). WebFetch로는 리뷰가 JS 렌더링이라 추출 실패 → 이 API 방식으로 전환해 성공.
- Chrome Web Store: WebFetch/browsermcp 둘 다 실패 (아래 체크리스트 참조).

## 앱별 진행 상황

### VS Code Marketplace
- [x] Continue (Continue.continue) — 완료 — backup: raw/marketplace/vscode/2026-07-03-continue.md — 2026-07-03 23:02 — 읽은 리뷰 20개 (전체 low 64개 중), 반복패턴 3건+ 확인(로컬모델 연결실패 5건, 문서/설정난해 6건)
- [x] Cline (saoudrizwan.claude-dev) — 완료 — backup: raw/marketplace/vscode/2026-07-03-cline.md — 2026-07-03 23:05 — 읽은 리뷰 20개 (전체 low 58개 중), 반복패턴 확인(프리징 6건, 무한루프 4건, 벤더강제 3건, 계정강제 3건)
- [x] Roo Code (RooVeterinaryInc.roo-cline) — 완료 — backup: raw/marketplace/vscode/2026-07-03-roo-code.md — 2026-07-03 23:06 — 읽은 리뷰 15개 (전체 low 15개, 전수) — 로컬모델 연결실패 4건, 무한루프 3건
- [x] Codeium/Windsurf (Codeium.codeium) — 완료 — backup: raw/marketplace/vscode/2026-07-03-codeium-windsurf.md — 2026-07-03 23:10 — 읽은 리뷰 20개 (전체 low 54개 중) — 로그인불가 5건, 리브랜딩혼란 3건, 자동완성품질저하 3건
- [x] CodeGPT (danielsanmedium.dscodegpt) — 완료 — backup: raw/marketplace/vscode/2026-07-03-codegpt.md — 2026-07-03 23:12 — 읽은 리뷰 20개 (전체 low 63개 중) — 로컬모델 차단·강제결제 4건, 무한루프 2건
- [x] Cody (sourcegraph.cody-ai) — 완료 — backup: raw/marketplace/vscode/2026-07-03-cody.md — 2026-07-03 23:14 — 읽은 리뷰 20개 (전체 low 36개 중) — 가격정책 급변 분노 8건(단, 사건 자체는 2025-06~09 집중, 최신도 아님), 계정정지 4건(오래됨), 로컬LLM 자동완성 저조 3건(오래됨)
- [x] Tabnine (TabNine.tabnine-vscode) — 완료 — backup: raw/marketplace/vscode/2026-07-03-tabnine.md — 2026-07-03 23:16 — 읽은 리뷰 20개 (전체 low 50개 중) — 무료요금제 폐지 10건(대부분 오래됨), 크래시 3건
- [x] Twinny (rjmacarthy.twinny) — 확인 후 제외 — backup: raw/marketplace/vscode/twinny_reviews_raw.json (raw만 저장, 별도 md 미작성) — 2026-07-03 23:01 — 전체 리뷰 11개, 1-3점 2개뿐 → **최소 깊이 기준(10개+) 미달로 "반복 불만 확인됨" 기록 불가, 최종 응답에서 제외 사유와 함께 명시**

### Chrome Web Store
- [ ] Code Review AI 등 AI 코딩/브라우저 에이전트 확장 — 실패 — WebFetch: JS 렌더링으로 리뷰 텍스트 추출 불가(집계 별점만 노출, 개별 리뷰 0건 확보) — 2026-07-03
- [ ] 동일 — browsermcp 재조사 시도 — 실패 — `browser_navigate` 호출 시 "이 페이지는 자동화할 수 없습니다" 에러 반환, 익스텐션 연결/자동화 문제로 추정 — 2026-07-03 → **규칙2에 따라 임의 대체 시도 중단, 사용자에게 브라우저 익스텐션 활성화 등 조치 요청 필요. 최종 응답에서 이 채널 전체를 "확보 실패"로 명시.**

### G2/Capterra (여유시 항목, 착수 안 함)
- [ ] AI 코딩 어시스턴트 카테고리 리뷰 — 착수 안 함 — VS Code 채널에서 충분한 표본(7개 앱, 앱당 15-20건 원문 확인)을 이미 확보해 시간 예산상 미착수 — 2026-07-03

## 규칙1 체크리스트 (접근 실패 목록)
- [ ] https://chromewebstore.google.com/detail/code-review-ai/... (리뷰 탭) — Chrome Web Store AI 코딩/에이전트 확장 리뷰 원문 확보 목적 — JS 렌더링으로 WebFetch 추출 실패 — 2026-07-03
- [ ] 상동 — browsermcp 재조사 목적 — "이 페이지는 자동화할 수 없습니다" 자동화 거부 에러 — 2026-07-03 (재시도 실패, 규칙2에 따라 사용자 조치 필요 — 대체 출처 미확보 상태로 종결)

## 규칙5-5 재료 추적표
| 이 단계에서 수집한 재료 | 개수 | 다음 단계(최종 응답)에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| VS Code 앱 7개 raw JSON (전체 리뷰) | 7개 파일, 총 613건 | Y | 각 앱 md에 low-star 상위 20건 발췌 인용, 최종 응답에 클러스터 반영 |
| VS Code 앱별 저평점 원문 정리 md | 6개 (twinny 제외) | Y | 최종 응답 클러스터 근거로 전부 사용 |
| Twinny raw (표본부족) | 1개 | N | 최소깊이기준 미달(low 리뷰 2건뿐)로 클러스터 근거에서 제외, 사유 명시하여 최종 응답에 별도 언급 |
| Chrome Web Store 리뷰 | 0건 확보 | N | WebFetch/browsermcp 둘 다 실패, 규칙1 체크리스트에 등록 및 최종 응답에 실패 사실 명시 |
| G2/Capterra | 0건 | N | 시간예산상 미착수(선택 항목), 최종 응답에 명시 |
