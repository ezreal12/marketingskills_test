# Obsidian PKM 파워유저 — Method D 조기게이트 (CLAUDE.md 6-3)

조사일: 2026-07-02
도구: WebSearch(펀딩·빅테크로드맵) + Playwright MCP(ET Trend Analysis, `https://ko.semrush.com/app/exploding-topics/pro/search`)

## 게이트 조건
1. ET Trending Startups에서 PKM/노트앱 관련 스타트업 펀딩 $10M+ 존재 여부
2. 빅테크 로드맵 겹침(Notion AI, Microsoft Loop 등) 여부

## 조건1 — $10M+ 펀딩 경쟁사 존재 확인 (WebSearch)
- **Tana**: "Tana snaps up $25M as its AI-powered knowledge graph for work racks up a 160K+ waitlist" (TechCrunch, 2025-02-03). URL: https://techcrunch.com/2025/02/03/tana-snaps-up-25m-with-its-ai-powered-knowledge-graph-for-work-racking-up-a-160k-waitlist/ — ⚠️정정(규칙4 검증 라운드1 지적, 2026-07-02): 오늘(2026-07-02) 기준 약 17개월 경과, **규칙3 기준 12개월 초과·오래됨**(최초 기재 "최신"은 오류). 유효성 재확인(2026-07-02 WebSearch): 2026년 현재까지 추가 라운드 보도 없음, $25M이 여전히 최신 확정 라운드로 확인됨 — 날짜는 오래됐으나 "$10M+ 펀딩 존재" 사실 자체는 여전히 유효
  - Tana는 "AI-powered knowledge graph" 포지셔닝으로 PKM/아웃라이너 카테고리 직접 경쟁사. 160K+ 대기자 명단 확보(수요 실재 증거이자 동시에 경쟁 포화 증거).
- **Notion**: 2024년 Series C 기준 기업가치 $10B, 2026년 IPO 논의 보도(late 2026/early 2027 timeline). $10M 기준을 크게 상회.
- ET Trending Startups 페이지(`trending-startups`)는 카테고리 드롭다운만 제공하고 텍스트 검색 필드가 없어 "PKM"/"note taking" 직접 검색 불가 확인(스냅샷 `/home/siusiu/marketingskills_test/et_trending.yml`) — 카테고리 필터로 재탐색은 후속 라운드 과제로 남김(시간 제약).
- **판정: 조건1 충족(킬 조건 성립)** — Tana $25M(2025-02, PKM 직접 경쟁), Notion $10B 밸류(기존에 이미 공지 사실).

## 조건2 — 빅테크 로드맵 겹침 확인 (WebSearch)
- Notion 3.0(2025-09) 이후 2026-01-20 릴리즈 노트: "One tap starts AI note transcriptions and summarizes everything into clear summaries, action items, and shareable docs... everything your Notion Agent can do on desktop now available on mobile." (notion.com/releases/2026-01-20, **12개월 이내, 최신**)
- 2026-01 시점 Notion AI: 50페이지 컨텍스트 윈도우(기존 20페이지에서 확대), cross-page AI blocks, relation-aware autofill, workspace-level prompt templates — 지식관리·노트 작성 전반을 AI로 강화하는 방향으로 정면 겹침.
- **판정: 조건2 충족(킬 조건 성립)** — Notion의 2026년 로드맵이 "지식관리+노트+AI"를 정면으로 다루고 있어 PKM 파워유저 워크플로우 상당 부분과 겹침.

## 종합 판정 — Method D 게이트: **킬 조건 2개 모두 성립**
- CLAUDE.md 6-3 원문: "$10M+ 펀딩 기존 플레이어 있으면 즉시 킬 검토... 걸리면 그 자리에서 킬한다 — Stage 2 Mid-dive에 시간을 쓰지 않는다."
- 다만 완화 고려사항(정황, 킬 여부 최종판단은 아님): Tana·Notion은 "팀/워크스페이스용 AI 지식그래프" 포지셔닝이 강하고, Obsidian 파워유저가 실제로 겪는 페인포인트(로컬퍼스트 검색 품질, 드래그정렬, 코어기능 부재로 인한 플러그인 의존, 신규유저 온보딩 UX)는 이 두 경쟁사의 핵심 셀링포인트(AI 자동화·팀 협업)와 다소 결이 다름 — "구독료 없는 로컬 마크다운 파워유저"라는 좁은 세그먼트 자체를 Tana/Notion이 직접 겨냥하지는 않음.
- 그러나 규칙은 포지셔닝 뉘앙스로 예외를 두지 않고 "펀딩 $10M+ 존재 + 빅테크 로드맵 겹침" 사실관계만으로 즉시 킬을 지시함 — **규칙 문언 그대로 적용하여 이 세그먼트는 Method D 단계에서 NO-GO(킬)로 판정**.
