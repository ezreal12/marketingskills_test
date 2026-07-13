# Chrome Web Store 리뷰 마이닝 — 접근 실패/갭 체크리스트

(아래 형식으로 기록: `- [ ] URL/검색쿼리 — 조사 목적 — 실패 사유 — YYYY-MM-DD`)

- [x] Page Assist - A Web UI for Local AI (jfgfiigpkhlkbnfnbobbkinehhfdhndo) — 1-3점 리뷰 10개 이상 확보 — 실패 사유: 전체 리뷰 235개(4.8점 평균)로 볼륨 자체가 작음. WebFetch 다국어(hl=en/de/fr/ja/es/zh-CN/pt-BR) 7개 언어로 조사했으나 명시적 1점 리뷰 2개(Sanjar Afaq, Vasily)만 확인, 나머지는 전부 4~5점 긍정 또는 별점 미표시 질문/코멘트. WebSearch로도 "복수 낮은평점 반복불만" 근거 추가 확보 못함(CORS·연결오류 등 기술이슈는 검색됐으나 이는 GitHub 이슈/문서 언급이지 CWS 리뷰 본문 인용 아님) — 최소 10개 기준 미달로 명시적 기록, Sider로 대체 착수 — 2026-07-03
- [x] Playwright MCP 브라우저 세션 — Monica 리뷰 "낮은 평점순" 정렬 클릭 — 실패 사유: 이 Playwright MCP 브라우저 인스턴스가 병렬로 실행 중인 다른 서브에이전트(Agent 2 reddit, ET Stage0 스윕 에이전트 등)와 공유되고 있어, 내가 연 탭이 다른 에이전트에 의해 반복적으로 재사용/네비게이션 당함(Monica 리뷰 페이지 → 갑자기 Exploding Topics 카테고리 페이지로 바뀜, 최소 7회 반복 관찰: beauty→health→entertainment→food-beverage→industry→lifestyle→retail 순으로 진행 중이던 ET Stage0 스윕과 충돌). "current page" 포인터가 여러 에이전트 간 전역 공유 상태라 tabs.select 직후에도 다음 tool call 전에 다른 에이전트가 current를 가로챔. 새 탭 생성, tabs.select로 재지정, 단일 evaluate 호출에 재시도 루프 내장 등 총 7회 이상 다른 완화 시도를 했으나 전부 동일한 방식으로 실패 — 구조적 충돌이라 판단하고 WebFetch/WebSearch로 완전히 전환 — 2026-07-03

