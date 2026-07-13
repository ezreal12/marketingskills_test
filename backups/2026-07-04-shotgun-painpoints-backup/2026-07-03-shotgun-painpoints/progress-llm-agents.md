# Progress Log — LLM 에이전트 프레임워크 페인포인트 소싱 (2026-07-03)

세션 목적: 1인 인디해커(LLM 에이전트 개발 스킬) 샷건 전략용 페인포인트 소싱.
채널: GitHub(langgraph/crewAI/autogen) 이슈·디스커션, r/AI_Agents, Hacker News.
규칙 적용: CLAUDE.md 규칙1(체크리스트)/규칙3(최신성)/규칙4-2-5(독립DP)/규칙5(백업+progress).

## 상태 로그
- [x] GitHub langgraph 이슈 검색(테마 키워드 스윕) — 완료 — backup: raw/llm-agents/github/2026-07-03-langgraph-infinite-loop-6731.md, raw/llm-agents/github/2026-07-03-langgraph-deterministic-subflows-7855.md — 2026-07-03 (진행중, 계속 추가 예정)
- [x] GitHub langgraph/crewAI/autogen — 테마 키워드 스윕 + 딥다이브 (infinite-loop/cost, observability/debugging 클러스터) — 완료 — backup: raw/llm-agents/github/2026-07-03-cluster-infinite-loop-cost.md, raw/llm-agents/github/2026-07-03-cluster-observability-debugging.md — 2026-07-03
- [x] Rate limit 이슈 발생(비인증 GitHub Search API) — 재시도로 해결, 대기 로그는 아래 참고 — 2026-07-03
- [x] Reddit r/AI_Agents — 접근 시도 완료(전량 실패, 아래 접근실패 체크리스트 참고) — 2026-07-03
- [x] Hacker News — 검색+딥다이브 진행중 — backup: raw/llm-agents/hackernews/2026-07-03-hn-47301395-agent-monitoring.md — 2026-07-03

## 접근 실패 체크리스트
- [ ] WebSearch "site:reddit.com/r/AI_Agents debugging multi-agent frustrating" — r/AI_Agents 디버깅 불만 조사 — 검색 0건 — 2026-07-03
- [ ] WebSearch "site:reddit.com/r/AI_Agents observability production LangGraph OR CrewAI OR AutoGen" — 관측가능성/프로덕션 조사 — 검색 0건 — 2026-07-03
- [ ] WebSearch "site:reddit.com/r/AI_Agents infinite loop cost agent framework" — 무한루프/비용 조사 — 검색 0건 — 2026-07-03
- [ ] WebSearch 재시도(다른 문구 3회: "reddit AI_Agents LangGraph debugging nightmare" 등) — 검색 0건 반복 — 2026-07-03
- [ ] WebFetch https://www.reddit.com/r/AI_Agents/search/?q=debugging — 직접 열람 시도 — "Claude Code is unable to fetch from www.reddit.com" (도메인 차단) — 2026-07-03
- [ ] WebFetch https://old.reddit.com/r/AI_Agents/search?q=debugging — 직접 열람 시도 — "unable to fetch from old.reddit.com" (도메인 차단) — 2026-07-03
- [ ] WebFetch https://www.reddit.com/r/AI_Agents/search.json?q=debugging — JSON API 우회 시도 — 도메인 차단 동일 — 2026-07-03
- [ ] WebSearch allowed_domains=["reddit.com"] — API 400 에러: "reddit.com not accessible to our user agent"(Anthropic 크롤러 자체가 reddit.com robots.txt에서 구조적으로 차단됨, 이 세션 한정 이슈 아님) — 2026-07-03
- [x] GitHub 추가 테마(handoff/context-loss, state serialization) — 완료 — backup: raw/llm-agents/github/2026-07-03-cluster-handoff-context-loss.md, raw/llm-agents/github/2026-07-03-vendor-noise-serialization-compliance.md — 2026-07-03
- [x] Hacker News 딥다이브 (Ask HN 모니터링/프레임워크 비교 스레드) — 완료 — backup: raw/llm-agents/hackernews/2026-07-03-hn-47301395-agent-monitoring.md, raw/llm-agents/hackernews/2026-07-03-hn-showhn-loop-tools.md — 2026-07-03
- **결론: r/AI_Agents 채널은 이 세션의 WebSearch/WebFetch 툴셋으로 구조적으로 접근 불가(Anthropic 크롤러가 reddit.com에서 전면 차단됨 — robots.txt 정책, CLAUDE.md 규칙2가 언급하는 "Reddit 인덱싱 약점"보다 근본적인 하드 블록). CLAUDE.md 규칙2에 따라 browsermcp로 재조사가 필요하나, browsermcp는 사용자가 브라우저 익스텐션을 활성화해야 작동 — 이 작업 지시서(WebSearch/WebFetch만 명시)의 범위를 벗어나므로 오케스트레이터/사용자에게 별도 확인 요청 필요.**
- [ ] WebFetch https://news.ycombinator.com/item?id=46733406 (LangChain/AutoGen/CrewAI/Temporal governance thread) — 여러 차례 시도 — HTTP 429 Too Many Requests (HN 서버측 레이트리밋, 재시도 3회 대기 후에도 지속) — 2026-07-03
- [ ] WebFetch https://news.ycombinator.com/item?id=47319587 (Ask HN: How are people doing AI evals) — HTTP 429 Too Many Requests — 2026-07-03
- [ ] WebFetch https://news.ycombinator.com/item?id=41530288 (Ask HN: LangChain/LangGraph DevEx) — HTTP 429 Too Many Requests, 재시도 실패 — 2026-07-03 — 대체: 동일 주제가 langgraph#5790(GitHub, 확보됨) 및 46265482(HN, 부분 확보)로 부분 커버
- crewAI#5541(compliance covenants/audit receipts) 및 evaluation 클러스터의 HN 스레드(46825259, 48615680)는 제목/스니펫 수준만 확인, 본문 전체 딥다이브는 시간 예산상 미완료 — 단일출처/미검증으로 최종 보고서에 표기
