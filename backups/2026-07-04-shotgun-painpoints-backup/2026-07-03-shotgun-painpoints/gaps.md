# Gaps & 접근 실패 체크리스트 (규칙 1)

형식: `- [ ] URL/검색쿼리 — 조사 목적 — 실패 사유 — YYYY-MM-DD`

- [ ] Chrome Web Store 익스텐션 리뷰 (AI 브라우저 에이전트) — 마켓플레이스 페인포인트 소싱 — WebFetch는 집계 별점만 반환(JS렌더링), browsermcp도 `browser_navigate`가 "이 페이지는 자동화할 수 없습니다" 반환 — 2026-07-03
- [ ] r/AI_Agents 전체 채널 (LLM 에이전트 프레임워크 페인포인트) — WebSearch 8회 시도 전부 0건/도메인차단(reddit.com이 크롤러 UA를 robots.txt 레벨에서 차단, 세션 일시적 문제 아님 확인됨) — 2026-07-03 — **니치 커뮤니티 WebSearch 0건 규칙(규칙2) 적용 대상: browsermcp 재조사 완료 전까지 "수요 미확인"으로만 취급, "수요 없음"으로 해석 금지**
- [ ] Twinny(VS Code 확장) 리뷰 — 마켓플레이스 소싱 — 리뷰 총 11개 중 저별점 2개뿐, 규칙6-3 최소 10개 기준 미달로 "확인됨" 판정 보류 — 2026-07-03

## 규칙2 재조사 대기열 (browsermcp)

- [ ] Chrome Web Store 익스텐션 리뷰 — **사용자 조치 필요**: browsermcp 익스텐션이 해당 페이지에서 응답하지 않음(자동화 불가 메시지). 임의 우회 시도하지 않고 여기 기록만 함 — 사용자 확인/활성화 후 재시도.

## 규칙 2 재조사 대기열 (browsermcp)

(위 체크리스트에서 재조사 필요 항목이 생기면 여기로 옮겨 순차 처리)

## ET Stage 0 Sweep 필터 불일치 메모 (2026-07-03)
- [x] Trends Database 카테고리 서브뷰 — Pass A/B 지시문의 "Volume=High/Low" 필터 — 실제 UI에는 별도 Volume 필터가 없음(확인: pro-buttons-and-filters.md 5개 필터=Sort By/Timeframe/Growth/Type/Volatility, Volume 없음) — 2026-07-03
  - 대응: Sort By의 "Highest Volume"/"Lowest Volume" 옵션으로 대체. Pass A = Sort By(Highest Volume) + Growth(exploding) + Type(brands). Pass B = Sort By(Lowest Volume) + Growth(regular) + Type(non-brands). 각 행의 실제 Volume 숫자는 스냅샷 텍스트로 직접 확인.
- [ ] https://ko.semrush.com/app/exploding-topics/pro/meta-trends/solar-integration — Technology 섹션 Solar Integration 메타트렌드 서브트렌드 칩 확보 — 페이지가 실제 메타트렌드 상세가 아닌 "랜덤 트렌드 추천" 폴백 화면으로 렌더링됨(404 유사 증상) — 2026-07-03
- [ ] https://ko.semrush.com/app/exploding-topics/pro/meta-trends/expertise-as-a-service — B2B 섹션 Expertise as a Service 메타트렌드 서브트렌드 칩 확보 — "This Page Does Not Exist." 404 확인(라이브러리 페이지에 카드/href는 존재하나 상세페이지 자체가 404) — 2026-07-03
- [ ] Meta Trends Beauty 섹션(13개 메타트렌드) — 서브트렌드 칩 개별 확보 — 시간/효율 제약으로 카드명 목록(meta-trends-sections-overview.md)만 확보, 개별 View Analysis 딥다이브 미실행 — 2026-07-04
- [ ] Meta Trends DTC 섹션(11개 메타트렌드) — 서브트렌드 칩 개별 확보 — 시간/효율 제약으로 카드명 목록(meta-trends-sections-overview.md)만 확보, 개별 View Analysis 딥다이브 미실행 — 2026-07-04
- [ ] Meta Trends "All Meta Trends" 슈퍼셋(221개 카드, 대다수 위 8섹션과 중복) — 개별 딥다이브 미실행(스킬 노트상 중복 허용 범위) — 카드명 목록만 확보 — 2026-07-04
