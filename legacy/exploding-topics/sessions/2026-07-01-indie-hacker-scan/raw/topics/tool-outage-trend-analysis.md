# Trend Analysis(/pro/search) 도구 장애 — 진단 기록 (Batch D, 2026-07-01)

규칙4 Batch D 검증(경미 결함 3)에서 지적: synthesis.md 25행의 기술 진단 서술이 별도 raw 파일로 백업되지 않았음 — 본 파일로 보완.

## 증상
- "vector database" 검색(세션 첫 검색)만 정상 동작(3-5초 내 결과 표시).
- 이후 모든 Trend Analysis 검색("mlops platform", "model serving", "ai coding agent" 포함 — "ai coding agent"는 이미 존재가 확인된 정상 토픽임에도 동일 증상 재현)이 "Analyzing Trend Data For..." 3단계 로딩 애니메이션에서 32초~90초+ 대기해도 완료되지 않음.
- 증상을 뒷받침하는 스냅샷(로딩 멈춤 화면 캡처): `raw/topics/snap-search-mlops-platform.md`, `raw/topics/snap-search-model-serving.md`, `raw/topics/snap-search-ai-coding-agent.md`, `raw/topics/snap-db-search-ai-coding-agent.md`.

## 근본 원인 진단
`browser_network_requests` 도구로 네트워크 요청 로그를 확인한 결과, `POST ac.explodingtopics.com/api/trends/searchDirectMatchElseNew/...` 요청이 `net::ERR_ABORTED`로 실패하고 있음을 확인했다. 클라이언트 UI가 이 실패를 에러로 처리하지 않고 무한 로딩 상태로 남는 것이 증상의 원인으로 판단된다.

**⚠️ 한계 명시**: 위 `net::ERR_ABORTED` 로그 자체(browser_network_requests의 원본 출력)는 이 진단을 수행한 시점에 별도 파일로 저장되지 않았다 — 본 파일은 그 세션에서 관찰된 내용을 사후 기술한 기록이며, 원본 네트워크 로그 raw 캡처는 아니다. 로딩-멈춤 증상 자체(가장 중요한 관찰 사실)는 위에 나열한 스냅샷 파일들로 뒷받침되므로 이 결론의 신뢰도에 큰 영향은 없으나, "net::ERR_ABORTED"라는 정확한 에러 코드 자체의 출처 추적성은 이 문서 수준(사후 서술)에 머문다.

## 대응
이후 7개 검색어(vector database 제외 나머지)는 Trend Analysis 대신 Trends Database 검색창(`/pro/database`, 정상 작동 확인됨)으로 전환해 처리함.
