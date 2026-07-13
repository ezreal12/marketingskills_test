# Gaps & 접근 실패 체크리스트 (규칙 1)

형식: `- [ ] URL/검색쿼리 — 조사 목적 — 실패 사유 — YYYY-MM-DD`

- [x] Chrome Web Store 익스텐션 리뷰 (AI 브라우저 에이전트) — 마켓플레이스 페인포인트 소싱 — 2026-07-04 browsermcp 재조사: chromewebstore.google.com 자체는 Chrome 보안정책상 구조적으로 자동화 차단 확정(google.com 대조 확인으로 도메인 특정 문제 확정). 대체 출처 extpose.com(CWS 리뷰 원문 미러)으로 3개 확장(Nanobrowser 3.83★/50K유저, Thunderbit 4.2★/200K유저, Blueticks 3.09★/70K유저) 총 100개+ 리뷰 원문 확보, 각 확장당 반복 불만 패턴 3건 이상 확인(규칙6-3 최소깊이기준 충족). 핵심 발견: Thunderbit·Blueticks에서 "무료체험 직후 기습과금/환불거부" 다크패턴 과금 불만이 각 확장 내 5건, 4건 독립 확인. 상세: raw/gaps-reinvestigation/chrome-web-store/{nanobrowser,thunderbit,blueticks}-extpose-reviews.md — 2026-07-04
- [x] r/AI_Agents 전체 채널 (LLM 에이전트 프레임워크 페인포인트) — 2026-07-04 browsermcp 재조사: reddit.com/r/AI_Agents 직접 접근 전혀 차단되지 않음(WebSearch 8회 0건은 WebSearch 자체의 Reddit 인덱싱 한계였음을 확정 — "수요 없음" 아니라 실재 활성 커뮤니티, 게시물당 업보트 수백·댓글 수십~180개). 상단 게시물 8건 원문 확보. 최다 게시물 작성자 u/Warm-Reaction-456는 프로필 확인 결과 AI에이전트/자동화 프리랜서의 명백한 리드젠 자기홍보 계정으로 확정 — 해당 3개 게시물은 독립 DP에서 제외. 재시도 실패(부분): 벤더게시물 제외 후 패턴 A(LLM분류 블랙박스→규칙회귀, 1건)·패턴 B(에이전틱 디버깅 툴링부재, 2건) 모두 §4-2-4 독립DP 5개 기준 미달 — "New"/"Top" 정렬 및 키워드검색("debugging","prompt injection","black box","reliability")으로 추가 확보 필요(대체 출처: 없음, 동일 서브레딧 내 추가 스크롤로 계속). 상세: raw/gaps-reinvestigation/reddit-ai-agents/r-AI_Agents-feed-snapshot.md — 2026-07-04
- [ ] Twinny(VS Code 확장) 리뷰 — 마켓플레이스 소싱 — 리뷰 총 11개 중 저별점 2개뿐, 규칙6-3 최소 10개 기준 미달로 "확인됨" 판정 보류 — 2026-07-03
- [ ] r/LocalLLaMA 원본 "792표" 스레드(서드파티 추론API 몰래 양자화 의혹) 원문 — C01-카브아웃 Stage3 딥다이브 데이터포인트 원문 확인 — WebSearch 2회 0건(Reddit 인덱싱 구조적 한계로 추정, 아직 browsermcp/Playwright 재조사 미실행 — 이번 세션은 WebSearch/WebFetch만 지시받음) — 2026-07-04
- [ ] https://news.ycombinator.com/item?id=46156999 (Karvonen DiFR 블로그 HN 스레드) — 댓글 논조(상업화 회의론/WTP 등) 확인 — WebFetch 429, Algolia API로 메타데이터(1 point/0 comments)만 확인, 상세 댓글 없음(댓글 자체가 0개로 확정됐으므로 내용 손실은 아님) — 2026-07-04

## 규칙2 재조사 대기열 (browsermcp)

- [ ] Chrome Web Store 익스텐션 리뷰 — **사용자 조치 필요**: browsermcp 익스텐션이 해당 페이지에서 응답하지 않음(자동화 불가 메시지). 임의 우회 시도하지 않고 여기 기록만 함 — 사용자 확인/활성화 후 재시도.

## 규칙 2 재조사 대기열 (browsermcp)

(위 체크리스트에서 재조사 필요 항목이 생기면 여기로 옮겨 순차 처리)

## ET Stage 0 Sweep 필터 불일치 메모 (2026-07-03)
- [x] Trends Database 카테고리 서브뷰 — Pass A/B 지시문의 "Volume=High/Low" 필터 — 실제 UI에는 별도 Volume 필터가 없음(확인: pro-buttons-and-filters.md 5개 필터=Sort By/Timeframe/Growth/Type/Volatility, Volume 없음) — 2026-07-03
  - 대응: Sort By의 "Highest Volume"/"Lowest Volume" 옵션으로 대체. Pass A = Sort By(Highest Volume) + Growth(exploding) + Type(brands). Pass B = Sort By(Lowest Volume) + Growth(regular) + Type(non-brands). 각 행의 실제 Volume 숫자는 스냅샷 텍스트로 직접 확인.
- [ ] https://ko.semrush.com/app/exploding-topics/pro/meta-trends/solar-integration — Technology 섹션 Solar Integration 메타트렌드 서브트렌드 칩 확보 — 재시도 실패: 2026-07-04 Playwright로 라이브러리 페이지의 실제 카드를 직접 클릭(href 검증 완료, 슬러그 추측 아님)했음에도 여전히 "This Page Does Not Exist." 404. ET 자체 서버 버그로 확정. 대체 출처 없음.
- [ ] https://ko.semrush.com/app/exploding-topics/pro/meta-trends/expertise-as-a-service — B2B 섹션 Expertise as a Service 메타트렌드 서브트렌드 칩 확보 — 재시도 실패: 2026-07-04 Playwright로 라이브러리 카드 직접 클릭 재확인, 여전히 404. ET 자체 서버 버그로 확정. 대체 출처 없음.
- [x] Meta Trends Beauty 섹션(13개 메타트렌드) — 서브트렌드 칩 개별 확보 — **완료(2026-07-04, Playwright)**: 13개 전부 View Analysis 딥다이브 완료, 각 페이지 2컬럼 서브트렌드 칩(페이지당 14~20개) 확보. 목록: Specialty Lotions·TikTok Hair Care·Snail Mucin Skincare·Rice Water Beauty Routine·Ceramide Skincare·Ingredient-Led Skincare·Acid Skincare·TikTok Skincare·Hair Wellness·Antioxidant Skincare·Social Media-First Nails·Face Care Tech·Gen Alpha Skincare. 상세: raw/et-gaps-crossverify/beauty-subtrends-summary.md
- [x] Meta Trends DTC 섹션(13개 메타트렌드, 기존 표기 "11개"는 오기 — 실제 라이브러리에 13개 카드 존재) — 서브트렌드 칩 개별 확보 — **완료(2026-07-04, Playwright)**: 13개 중 12개 딥다이브 완료(각 페이지 서브트렌드 칩 14~20개). 1개(Social Media-First Jewelry)는 신규 404 발견 — 별도 항목으로 아래 기록. 완료 목록: Physical Product Long Tail·DTC Self-Care Products·Secondhand Ecommerce Platforms·TikTok-First Products·Talent-Led DTC Brands·Premium Deodorant·Comfort-Focused Bras·Sustainable Feminine Care·Digital Nomad Products·Digital Nomad Services·Trending Car Accessories·Bike Accessories Trending in 2026·The Smart Kitchen Revolution. 상세: raw/et-gaps-crossverify/dtc-subtrends-summary.md
- [x] Meta Trends "All Meta Trends" 슈퍼셋(221개 카드, 대다수 위 8섹션과 중복) — 개별 딥다이브 스킵 승인됨(2026-07-04, 오케스트레이터 지시: "중복이 대부분이라 스킵해도 된다 — 시간 아껴서 작업2에 집중") — 카드명 목록만 확보, 딥다이브 미실행이나 사용자 승인된 의도적 스코프 제외이므로 종결
- [ ] https://ko.semrush.com/app/exploding-topics/pro/meta-trends/social-media-first-jewelry — DTC 섹션 Social Media-First Jewelry 메타트렌드 서브트렌드 칩 확보 — 재시도 실패: 2026-07-04 Playwright로 라이브러리 카드 직접 클릭(href 검증 완료)했음에도 "This Page Does Not Exist." 404. Solar Integration·Expertise-as-a-Service와 동일 유형의 ET 자체 버그로 추정(신규 발견). 대체 출처 없음.

## C32 Stage3 딥다이브 접근실패/미확인 체크리스트 (2026-07-04)
- [ ] r/healthIT, r/HealthInformatics 등 헬스케어IT 커뮤니티의 온프레미스 전환 불만 스레드 — 목적: C32 VOC 보강 — WebSearch 8회 내외 0건(Reddit 인덱싱 구조적 한계로 추정) — browsermcp 재조사 필요(규칙2) — 2026-07-04
- [ ] Deloitte 헬스케어AI "$1B 투자" 1차 자료(Deloitte 공식 페이지) — 목적: C32 경쟁리스크 정확한 규모 확인 — WebSearch 요약으로만 확인, 원문 직접 대조 미완료 — 2026-07-04
- [ ] AirgapAI 실제 헬스케어 고객사명·트랙션(고객수) — 목적: C32 경쟁공백 재확인 정밀화 — 랜딩페이지 마케팅 문구만 확인, 실고객 사례/트랙션 데이터 미확인 — 2026-07-04
