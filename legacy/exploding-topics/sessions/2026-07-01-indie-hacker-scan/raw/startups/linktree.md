# Linktree — 펀딩 실측 검증 (Batch D 할일 2) — **ET DB에 없음**

- 접근일: 2026-07-01
- 시도 경로: (1) 직접 URL `/startup/linktree` → 404, (2) `/startup/linktree-1` → 404, (3) Trends Database 검색창 "linktree" → Linktree 자체는 미등장(경쟁사 Taplink 60.5K/+14%, Link in Profile 1K/+414%만 fuzzy match), (4) Trending Startups "Over $100M" 티어 전체를 Company Name 알파벳순 정렬 후 "Linksquares"(11페이지 끝)~"Liquid death"(12페이지 시작) 사이 구간 직접 대조 — Linktree 없음, (5) Trending Startups "$10M-$100M" 티어 알파벳순 14페이지에서 "linkby"~"Liquibase" 사이 구간 직접 대조 — Linktree 없음.
- Snapshot: raw/startups/snap-startup-linktree.md(404), raw/startups/snap-startup-linktree-1.md(404), raw/startups/snap-db-search-linktree.md, raw/startups/snap-startups-over100m-alpha-p11.md, raw/startups/snap-startups-over100m-alpha-p12.md, raw/startups/snap-10m100m-alpha-p14.md

## 결론: **ET Trending Startups DB에 Linktree가 존재하지 않음**
두 개의 펀딩 티어($10M-$100M, Over $100M) 전체를 알파벳순으로 정렬해 "Linktree"가 위치해야 할 정확한 구간을 직접 대조했으나 두 티어 모두에서 확인되지 않음. Trends Database 토픽 검색에서도 Linktree 자체는 등장하지 않고 경쟁사(Taplink, Link in Profile)만 fuzzy match로 반환됨.

## 기존 인용치와의 대조 — **중요: 검증 불가 + 개념 혼동 가능성 지적**
- Stage 1 판정문(raw/topics/bio-link.md)에서 인용된 "Linktree 유니콘 $1.3B+"는 **ET로 검증 불가**(ET DB에 Linktree 자체가 없음).
- **더 중요한 지적**: "$1.3B"는 공개 보도 기준 Linktree의 2022년 Series B **밸류에이션(기업가치)**이지 **총 펀딩액(Total Funding)**이 아니다(공개 보도상 Linktree 누적 펀딩액은 약 $110M대로 알려짐 — 이 역시 ET로 실측 확인은 못했으므로 ⚠️미검증 배경지식). Stage 1 판정문이 "밸류에이션"과 "펀딩액"을 구분 없이 "$1.3B+ 유니콘"으로 뭉뚱그려 서술한 것 자체가 **§4-2-9(출처 추적성) 위반의 구체적 사례**로 확인됨.
- 정정 필요: raw/topics/bio-link.md의 "Linktree 유니콘 $1.3B+" 서술에 "ET DB 미등재로 실측 불가 + $1.3B는 밸류에이션이지 펀딩액이 아님(개념 혼동 정정)"이라는 각주 추가.
- **해석**: Linktree/Bio-link 카테고리는 이미 매우 성숙(mature)해 ET의 "Trending" 알고리즘 대상에서 벗어난 것으로 추정 — 이는 기존 Stage 1 판정("Bio link — Growth% 최저 +60%, 성숙/포화 신호")과 정합적인 방증이다.
