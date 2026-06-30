# 적대적 검증 라운드 기록
탐색 기준일: 2026-06-30

---

## P1 검증 (게이트 #11)

### 라운드 1 — FAIL
- 결함 6개:
  1. Dashboard Trending Startups 섹션 완전 누락
  2. Dashboard Latest Trend Reports 섹션 완전 누락
  3. Trending Products 4개 누락 (8개→12개)
  4. Popular Meta Trends 2개 누락 + 순서 오류 (8개→10개, DOM 순서)
  5. 설정 메뉴 열린 상태 스냅샷 없음
  6. 프로젝트 상세 스냅샷 없음 + TikTok 컬럼명 혼용 오류
- 수정: 7개 섹션 전수 추가, snap-settings-verified.md 신규 캡처, snap-tracking-project-detail.md 신규 캡처, TikTok 컬럼 헤더/셀 구분 재기록

### 라운드 2 — FAIL
- 결함 2개:
  1. TikTok Views/Total Views 컬럼-수치 매핑 검증 미완 (8.7M이 어느 컬럼인지)
  2. Total Views · Total Posts 수치값 탐색 로그 미기록
- 수정: DOM 3개 행 전수 확인 → TikTok Views·Posts 셀은 "Past 12 months" 스파크라인 레이블만 있고 숫자 없음; 실제 숫자는 Total Views(8.7M/124.4M/65.4M)·Total Posts(19/43/21) 셀에 있음을 DOM ref로 증명, 탐색 로그 재기록

### 라운드 3 — PASS (꼬리표 0개)
- 모든 결함 해소 확인
- 메울 수 있는 결함 0개

---

## P2 검증 (게이트 #13)

### 라운드 1 — FAIL
- 결함 6개: 4개 증거 파일 미제공(snap-db-filters.md 등), 필터 옵션 미검증, 카드 차트 DOM 미기재, 채널명 ⚠️ 누락, 사용량 카운터 post-search 미기록, 로딩 단계 DOM 미캡처
- 수정: 증거 파일 전수 제공, 카드 차트·채널명·로딩 단계에 ⚠️ 태그 추가, 499/500 사용량 명시

### 라운드 2 — FAIL
- 결함 3개: Sort By·Volatility 드롭다운 DOM 미캡처(파일명-내용 불일치), 500/500 카운터 ref 오기재(f89e309~312→f89e210~212)
- 수정: snap-db-sortby-open.md·snap-db-volatility-open.md 신규 캡처, 필터표에 증거 파일 및 ref 명시, 초기값 ref 정정

### 라운드 3 — FAIL
- 결함 1개: Key Indicators 선택값 예시(Claude ai 실측)에 ⚠️ 태그 누락 — DOM 접근성 트리에 선택 상태 미반영
- 수정: "⚠️ 예시(Claude ai): Growth=Exploding … (screenshot-topic-detail.png 시각 추론)" 로 교체

### 라운드 4 — PASS (꼬리표 0개)
- 모든 결함 해소 확인
- 메울 수 있는 결함 0개

---

## P3 검증 (게이트 #15)

### 라운드 1 — FAIL
- 결함 1개: 제품 상세 TikTok Insights ADD-ON 탭 내용을 인라인(미저장) 스냅샷에서만 읽음 → ref f98e5828+ 가 어떤 파일에도 미존재 (근거 추적 불가)
- 수정: 제품 상세 재방문 → ADD-ON 탭 클릭 → snap-product-tiktok-tab.md 저장, 로그 ref 전체 정정(f98e→f104e: tabpanel f104e561, Overview 지표 f104e580~f104e628, Top Recent Posts f104e634, Activity Over Time f104e764, Hashtags f104e779)

### 라운드 2 — FAIL
- 결함 1개: Reviews 필터 옵션이 snap-products-filters8.md에 미존재 — 해당 파일은 Sales 드롭다운 열린 상태로 저장됨(f98e4355~4371). Reviews 옵션(f98e4684~4733)은 인라인(미저장) 스냅샷에만 존재 → 라운드1과 동일 근본원인
- 수정: trending-products 재방문 → Reviews 드롭다운(f107e256) 클릭 → snap-products-reviews-open.md 저장. 별점은 각 link의 /url slug로 확정(4★=-4-stars-up, 3★=-3-stars-up, 2★=-2-stars-up, 1★=-1-star-up; refs f107e1757/1759/1771/1783/1795), 로그 정정

### 라운드 3 — FAIL
- 결함 4개:
  1. Startups LOCATION 필터: `snap-startups-filters7.md` 인용 오류 — 해당 파일은 NO. EMPLOYEES 드롭다운 열린 상태; LOCATION 옵션(f95e1214~f95e1228)은 `snap-startups-table.md`에 존재
  2. Products 필터 7개 체계적 off-by-one: Category~Sales 각 파일이 한 칸씩 밀림 (filters.md→filters2, filters2→filters3, …, filters7→filters8). Timeframe(filters.md)·Reviews(reviews-open.md)는 정상
  3. TikTok Category 필터: `snap-tiktok-filters2.md` 인용 오류 — 해당 파일은 Timeframe 옵션만; Category 옵션(f101e2325~f101e2344)은 `snap-tiktok-table.md`에 존재
  4. TikTok Activity 컬럼 ref 오기재: f98e573(존재하지 않음) → f98e574, "표시명 없는 컬럼" 주석 제거
- 수정: 위 4개 인용 오류를 exploration-log.md에서 직접 정정

### 라운드 4 — FAIL
- 결함 2개:
  1. 스타트업 상세 타이틀 `H1:` 오기재 — DOM은 `generic [ref=f95e1336]`, heading[level=1] 없음 (토픽 상세와 달리 ET Pro Startup/Product 상세는 generic 컨테이너 렌더링)
  2. 제품 상세 타이틀 `H1:` 오기재 — DOM은 `generic [ref=f98e5466]`, heading[level=1] 없음
- 수정: 두 위치 모두 `generic 텍스트:` + ⚠️ 노트로 교체

### 라운드 5 — FAIL
- 결함 1개:
  1. Startups 테이블 컬럼 `Categories` ref 누락 — `(텍스트, ref 없음)` 기재; 실제 ref=f95e307 (snap-trending-startups.md line 163 및 snap-startups-table.md line 186에 `columnheader "Categories" [ref=f95e307]` 확인)
- 수정: `| Categories | (텍스트, ref 없음) |` → `| Categories | f95e307 |`

### 라운드 6 — FAIL
- 결함 1개:
  1. 스타트업 상세 Channel Breakdown 범위 종료 ref 오기재 — `f95e1480` 미존재 (DOM에서 f95e1477→f95e1481로 건너뜀); 실제 범위는 f95e1420~f95e1515
- 수정: `(ref=f95e1420~f95e1480)` → `(ref=f95e1420~f95e1515)`

### 라운드 7 — PASS (꼬리표 0개)
- 모든 결함 해소 확인 (Round 6 Fix f95e1515 존재·Channel Breakdown 연속성 확인)
- 메울 수 있는 결함 0개

---

## P4 검증 (게이트 #17)

### 라운드 1 — FAIL
- 결함 5개:
  1. f110e2738 URL 오기재 — `/pro/meta-trends` → 실제 `/pro/meta-trends/library`
  2. B2B 섹션 전체 누락 — snap-meta-trends2.md에 f110e655="B2B" 섹션 + 5개 카드(Construction Tech·SaaS Management Platforms·Expertise as a Service·Restaurant Management Software·Cybersecurity Stack) 존재; 로그에 "카테고리 섹션 7개"로 기재하고 누락
  3. Ring 시각화 ⚠️ 태그 오류 — "접근성 트리에 시각 구조 미반영"이라 했으나 f110e2747="Inner Ring", f110e2753="Outer Ring" 텍스트가 실제로 접근성 트리에 존재
  4. API 가격 표기 불일치 — 로그 `$1,000/$2,000/$4,000` → 실제 DOM `$1000/$2000/$4000` (쉼표 없음, /mo는 별도 노드)
  5. API listitem 텍스트 불일치 — "requests/month" → "requests per month"
- 수정: 위 5개 항목 모두 exploration-log.md에서 정정 (섹션 수 7→9, B2B 행 추가, URL·Ring 설명·API 가격·listitem 수정)

### 라운드 2 — PASS (꼬리표 0개)
- 5개 Fix 전수 확인 + P4 섹션 전체 재검증 통과
- 메울 수 있는 결함 0개

---

## 최종 검증 (P6)

### 라운드 1 — FAIL
- 결함 5개:
  1. pro-buttons-and-filters.md Trend Tracking: "Add New Project" → 실제 "Create New Project"
  2. SKILL.md Trends Database row: "600K+ trends" → 실제 "1.1M+ topics"
  3. pro-buttons-and-filters.md + SKILL.md Trends Database 필터: Type·Sort By·Volatility 옵션 전부 오기재 (Type="Trending/Peaked/Exploding/Regular" 는 틀림; 실제 Type="brands+non-brands/brands/non-brands", Sort By 5개 옵션, Volatility="Volatile+Stable/Stable"); brands/non-brands 필터 누락
  4. pro-site-map.md 사이드바 푸터 텍스트: ⚠️ 태그 없음 — DOM 미확인
  5. SKILL.md + playwright-recipes.md URL 제약: "/pro/*만" → 실제 /topic/·/startup/·/product/* 경로는 /pro/ 외부

### 라운드 2 — FAIL
- 결함 1개:
  1. SKILL.md 본문 도입부(line 10): "All navigation must stay within `.../pro/`" — Critical Constraints 수정에도 본문 구문 잔존, 내부 모순

### 라운드 3 — PASS (꼬리표 0개)
- SKILL.md line 10 정정: `/pro/` → `https://ko.semrush.com/app/exploding-topics/` (detail 경로 명시)
- SHA256 재계산: `fcabe67a8820c64b7ad006850ea52751d4c49c7732e9a75d9758c92c27b16f73`
- 양쪽 skills-lock.json 동기화 확인
- 신규 모순 없음 확인
- 메울 수 있는 결함 0개
