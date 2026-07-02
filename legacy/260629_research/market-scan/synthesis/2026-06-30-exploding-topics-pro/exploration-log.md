# Exploding Topics Pro 탐색 로그
탐색 기준일: 2026-06-30
URL 고정: https://ko.semrush.com/app/exploding-topics/pro/
도구: Playwright MCP (browser_navigate / browser_snapshot / browser_click / browser_take_screenshot)

---

## 미열람 체크리스트 (규칙1)

- [ ] Trend Tracking 추적 한도(최대 토픽 수) — 플랜별 한도 실제 숫자 — UI에 미표시, 빈 계정이라 한도 도달 화면 없음 — 2026-06-30
- [ ] Dashboard "Topics You're Currently Tracking" > "All projects" 드롭다운 옵션값 — 프로젝트 1개뿐이라 멀티 옵션 확인 불가 — 2026-06-30
- [ ] Trend Tracking 프로젝트 상세 테이블 실제 데이터 행 — 계정에 추적 토픽이 없어 실데이터 행 확인 불가 — 2026-06-30
  - 참고: screenshot-tracking-project.png (로딩 스켈레톤 상태)에서 컬럼 헤더 확인: Topic | Growth (5 Year) | Volume (1 Month) | Track Topic

---

## P1 탐색 — 전역 구조 + Dashboard + Trend Tracking

### 전역 구조 (상단바·사이드바·설정)

**증거 파일:** snap-settings-verified.md (dialog "App settings menu" 열린 상태 DOM 확인)

**상단바 (Semrush App Center 래퍼):**
| 위치 | 요소 | 동작/URL |
|---|---|---|
| 좌 | Semrush 홈 로고 | / |
| 좌 | My apps 링크 | /apps/my-apps/ |
| 좌 | Store 링크 | /apps/ |
| 중앙 | "Exploding Topics" 브랜딩 | /apps/exploding-topics/ |
| 우 | "User manual" 링크 | https://www.semrush.com/kb/1490-exploding-topics |
| 우 | "Send feedback" 버튼 | 피드백 제출 팝업 |
| 우 | 설정 기어 버튼 | App settings 메뉴 열기 |

**설정 메뉴 (기어 버튼 클릭 시, ref=f64e196 dialog):**
- "Allow email notifications" 메뉴 항목 + 토글 스위치 (ref=f64e197)
- "Manage application on My Apps page" 메뉴 항목 (ref=f64e202)

**사이드바 (iframe 내부, 10개 섹션, 순서 고정):**
| 순서 | 메뉴명 | 배지 | URL |
|---|---|---|---|
| 1 | Dashboard | - | /pro/dashboard |
| 2 | Trend Tracking | - | /pro/tracking |
| 3 | Trends Database | - | /pro/database |
| 4 | TikTok Insights | BETA | /pro/tiktok-insights |
| 5 | Trend Analysis | - | /pro/search |
| 6 | Trending Startups | - | /pro/trending-startups |
| 7 | Trending Products | - | /pro/trending-products |
| 8 | Meta Trends | - | /pro/meta-trends/library |
| 9 | Reports Library | - | /pro/reports |
| 10 | API Access | - | /pro/api |

---

### Dashboard (/pro/dashboard)

**증거 파일:** snap-dashboard.md (1133줄), snap-categories-open.md, screenshot-dashboard.png

**페이지 제목:** "Your Trend Dashboard"

**섹션 1 — Recommended Trends:**
- "Categories" 드롭다운 (클릭 시 88개 카테고리 팝업, snap-categories-open.md ref=f38e1486 확인):
  - AI, alcohol, art, automation, automotive, baby, banking, beauty, beverages, blockchain, business, clothing, company, concept, construction, cooking, cpg, crypto, cybersecurity, dating-relationships, design, diets, eco, ecommerce, education, energy, entertainment, fashion, finance, fitness, food, food-beverage, fragrances, furniture, gaming, gardening-agriculture, grocery, haircare, health, healthcare, home, home-decor, hr, industry, insurance, investing, jewelry, kitchen, legal, lifestyle, luxury, makeup-cosmetics, manufacturing, marketing, media, mental-health, nutrition, personal-care, personal-finance, pets, pharma, product, productivity, programming, real-estate, retail, robotics, sales, science, shoes, skincare, sleep, social, social-media, software, sports, sports-outdoors, startup, streaming, supplements, supply-chain, technology, telecommunication, toys, travel, vr-ar, wealth-management, workplace
- "Browse Trends Database" 링크 → /pro/database
- 토픽 카드 구성: 토픽명 | Volume 수치 | Growth(%) | "+ Track Topic" 버튼
- Previous / Next 페이지네이션 버튼
- 실제 토픽 예시 (snap-dashboard.md 직접 확인):
  - Plant chocolate protein powder: Volume 480, Growth +875%
  - Bayesian optimization: Volume 14.8K, Growth +500%
  - Synthetic data: Volume 12.1K, Growth +800%
  - Spinner suitcase: Volume 1.3K, Growth +3900%
  - Ectoin serum: Volume 3.6K, Growth +971%
  - Bow mini dress: Volume 1.6K, Growth +629%
  - Ai ethics: Volume 33.1K, Growth +817%
  - Floral earrings: Volume 5.4K, Growth +2900%
  - Hands free dog leash: Volume 9.9K, Growth +700%
  - AI Hub: Volume 33.1K, Growth +589%
  - Floral mini dress: Volume 33.1K, Growth +750%
  - Japanese floor mattress: Volume 40.5K, Growth +479%

**섹션 2 — Topics You're Currently Tracking:**
- "All projects" 드롭다운 (프로젝트 전환)
- "View All Projects" 링크 → /pro/tracking
- 빈 상태 메시지: "Add Topics To Your Project"
  - 설명: "Use our growing Trends Database of 1.1M+ topics to easily find emerging trends in dozens of different industries."
  - "Find Trends To Track" 버튼

**섹션 3 — Trending Products:**
- "View All Products" 링크 → /pro/trending-products
- 제품 카드 구성: 제품명 | Avg. Revenue($) | Growth(%) | "+ Track Topic" 버튼
- Previous / Next 페이지네이션 버튼
- 실제 제품 예시 12개 전수 (snap-dashboard.md ref=f38e481~f38e722):
  1. AI dishwasher: $55.5k Avg. Revenue, +8100% Growth
  2. AI earbuds: $496.8k Avg. Revenue, +7800% Growth
  3. Lightweight jeans: $348.4k Avg. Revenue, +8000% Growth
  4. Slim Toaster: $405.5k Avg. Revenue, +9000% Growth
  5. AI planter: $23.5k Avg. Revenue, +8900% Growth
  6. Portable Blender Bottle: $315.4k Avg. Revenue, +8800% Growth
  7. Microneedle acne patches: $330.2k Avg. Revenue, +9600% Growth
  8. Tallow body wash: $239.6k Avg. Revenue, +9400% Growth
  9. Smart yoga mat: $325.7k Avg. Revenue, +7800% Growth
  10. Magnetic charging dock: $102.8k Avg. Revenue, +9200% Growth
  11. Mini electric screwdriver: $375.8k Avg. Revenue, +8300% Growth
  12. 5.4 Earphones: $36.3k Avg. Revenue, +99X+ Growth

**섹션 4 — TikTok Insights 미리보기:**
- "View All TikTok Insights" 링크 → /pro/tiktok-insights
- 테이블 컬럼 헤더 5개 (snap-dashboard.md ref=f38e749~f38e755):
  - Topic | TikTok Views | Total Views | TikTok Posts | Total Posts
- **셀 내부 구조 분석** (3개 행 전수 DOM 확인, snap-dashboard.md):
  - **TikTok Views 셀**: "Past 12 months" 텍스트만 표시 — 12개월 트렌드 스파크라인 차트의 시간 범위 레이블. 접근성 트리에서 숫자값 미포함 (차트는 시각적 렌더링만)
  - **Total Views 셀**: 숫자값 + "Past 30 days" + "+X% vs. prev 30 days" 형태
  - **TikTok Posts 셀**: "Past 12 months" — 동일한 시간 범위 레이블
  - **Total Posts 셀**: 숫자값 + "Past 30 days" + "+X% vs. prev 30 days" 형태
- 실제 행 예시 (DOM 순서 기반, 올바른 컬럼 매핑):
  - Beef tallow balm: TikTok Views = Past 12 months 차트, **Total Views = 8.7M** (Past 30 days +17.8K% vs. prev), TikTok Posts = Past 12 months 차트, **Total Posts = 19** (Past 30 days +50% vs. prev)
  - Barrier moisturizer: TikTok Views = Past 12 months 차트, **Total Views = 124.4M** (Past 30 days +3.7K% vs. prev), TikTok Posts = Past 12 months 차트, **Total Posts = 43** (Past 30 days +54% vs. prev)
  - Finger exercise equipment: TikTok Views = Past 12 months 차트, **Total Views = 65.4M** (Past 30 days +2.8K% vs. prev), TikTok Posts = Past 12 months 차트, **Total Posts = 21** (Past 30 days -28% vs. prev)

**섹션 5 — Trending Startups 미리보기:**
- "View All Startups" 링크 → /pro/trending-startups
- 스타트업 카드 구성: 스타트업명 | Funding 금액 | Growth(%) | "+ Track Topic" 버튼
- Previous / Next 페이지네이션 버튼
- 실제 스타트업 예시 12개 전수 (snap-dashboard.md ref=f38e935~f38e1186):
  1. Partiful: $20M Funding, +99X+ Growth
  2. Qamaria yemeni coffee: - Funding, +9100% Growth
  3. Lumia health: - Funding, +9600% Growth
  4. rē•spin by Halle Berry: Bootstrapped Funding, +99X+ Growth
  5. Growthbook: Unknown Funding, +9700% Growth
  6. Buzzcast: $5.4M Funding, +9000% Growth
  7. pudolla: Bootstrapped Funding, +8900% Growth
  8. TÖST: $6.1M Funding, +99X+ Growth
  9. Athletic Greens®: $115M Funding, +9800% Growth
  10. Moonkie: Bootstrapped Funding, +9300% Growth
  11. AIApply: $547.5K Funding, +99X+ Growth
  12. Nevermined: $7M Funding, +99X+ Growth

**섹션 6 — Latest Trend Reports:**
- "View All Reports" 링크 → /pro/reports
- 리포트 카드 구성: 날짜(heading) | 토픽 4개 이미지+이름 | "Read Report" 링크
- 실제 리포트 목록 8개 전수 (snap-dashboard.md ref=f38e1203~f38e1391, DOM 순서):

| 날짜 | 포함 토픽 4개 | URL |
|---|---|---|
| 23 Jun 2026 | Path Robotics, Joyburst, Nitric Oxide Gummies, Portable Sauna | /pro/reports/23-jun-2026-MJWF6D |
| 16 Jun 2026 | Zeffy, InStride Health, Twister Arm Trainer, Matcha Perfume | /pro/reports/16-jun-2026-rrgfR2 |
| 09 Jun 2026 | Upsolve, Beyond Aero, Silicon Photonics, SS-31 | /pro/reports/9-jun-2026--HgF2WL |
| 02 Jun 2026 | Haraz Coffee, Phoenix Tailings, Smart Pet Water Fountain, Prompt Injection | /pro/reports/2-jun-2026--948EjE |
| 26 May 2026 | Interlune, Pomelo Care, Vagus Nerve Stimulator, Coconut Cologne | /pro/reports/26-may-2026-KJyQeb |
| 19 May 2026 | Fable Pets, Numbuzin, Mini Inkless Printer, Cross-Legged Desk Chair | /pro/reports/19-may-2026-MLq3Qf |
| 12 May 2026 | Voltify, Observe.AI, Behind the Meter, Glass Air Fryer | /pro/reports/12-may-2026-TYMhAp |
| 05 May 2026 | Sprinto, Picogrid, Portable EV Charger, GLP 1 Supplement | /pro/reports/5-may-2026--xpWsbz |

**섹션 7 — Popular Meta Trends:**
- "View All Meta Trends" 링크 → /pro/meta-trends/library
- 메타 트렌드 목록 10개 전수 (snap-dashboard.md ref=f38e1404~f38e1473, DOM 순서):

| 순서 | 이름 | URL |
|---|---|---|
| 1 | Holiday Tech Gifts | /pro/meta-trends/holiday-tech-gifts |
| 2 | Futuristic Home Products | /pro/meta-trends/futuristic-home-products |
| 3 | Next Gen Face Care | /pro/meta-trends/next-gen-face-care |
| 4 | Everything is AI | /pro/meta-trends/everything-is-ai |
| 5 | AI Infused Products | /pro/meta-trends/ai-infused-products |
| 6 | AI Marketing Tools | /pro/meta-trends/ai-marketing-tools |
| 7 | Travel eSIM | /pro/meta-trends/travel-esim |
| 8 | AI Chatbots | /pro/meta-trends/ai-chatbots |
| 9 | AI Sales Tools | /pro/meta-trends/ai-sales-tools |
| 10 | AI Transcription | /pro/meta-trends/ai-transcription |

---

### Trend Tracking (/pro/tracking)

**증거 파일:** snap-tracking-full.md, snap-tracking-project-detail.md, screenshot-tracking.png, screenshot-tracking-new-project.png, screenshot-tracking-project2.png

**페이지 제목:** "Trend Tracking"

**상단 버튼:**
- "Create New Project" 텍스트 버튼 → 클릭 시 모달 팝업
  - 모달: "Create New Project" 제목, "Enter Project Name" 텍스트 입력, "Create" 버튼, "Cancel" 버튼 (screenshot-tracking-new-project.png 확인)
- "Export Projects To CSV" 버튼 (다운로드 아이콘 포함)

**프로젝트 목록:**
- "Initial Project" (기본 생성된 빈 프로젝트)
  - 빈 상태: "No topics tracked"
  - "Add Topics" 버튼

**프로젝트 상세 (/pro/tracking/initial-project, snap-tracking-project-detail.md 확인):**
- 브레드크럼: Trend Tracking > Initial Project
- 프로젝트명 인라인 편집: "Edit Name" (연필 아이콘, ref=f74e196)
- 버튼: "+ Add Topics" (ref=f74e203), "Delete Project" 빨간 버튼 (ref=f74e206)
- 빈 상태: "Add Topics To Your Project" 제목 + 설명문 + "Find Trends To Track" 버튼 (ref=f74e213)
- 토픽 추가 시 테이블 컬럼 헤더 (로딩 스켈레톤 상태 screenshot-tracking-project.png 확인):
  - Topic | Growth (5 Year) | Volume (1 Month) | Track Topic
  - ⚠️ 가정: 실데이터 행 구체값은 추적 토픽이 없어 확인 불가 (미열람 체크리스트 등재)

---

## P2 탐색 — Trends Database + Trend Analysis + 토픽 상세

**증거 파일:** snap-database.md, snap-database-business.md, snap-db-filters.md, snap-db-filters2.md, snap-db-volatility.md, snap-db-sortby-open.md, snap-db-volatility-open.md, snap-topic-detail.md, snap-trend-analysis.md, snap-trend-analysis-full.md, screenshot-database.png, screenshot-database-business.png, screenshot-topic-detail.png, screenshot-trend-analysis.png, screenshot-trend-analysis-results2.png

---

### Trends Database (/pro/database)

**페이지 제목:** "Trends Database"

**랜딩 화면 — 카테고리 브라우저 (snap-database.md 확인):**

검색창: "Search Trends Database" (textbox, ref=f86e196)

카테고리 목록 (카테고리명 + 토픽 수):

| 좌측 스크롤 열 | 우측 열 |
|---|---|
| Business 379,531 | Retail 136,483 |
| Technology 244,196 | Productivity 100,633 |
| Beauty 125,851 | Supply Chain & Logistics 24,615 |
| Health & Wellness 323,064 | Marketing 37,916 |
| Home 59,557 | Cybersecurity 23,970 |
| Entertainment 87,081 | Human Resources 14,704 |
| Fashion 50,612 | Legal 9,194 |
| Finance 68,081 | Real Estate 9,845 |
| Food & Beverage 98,738 | Workplace 22,171 |
| Industry 159,231 | |
| Lifestyle & Culture 132,844 | |

카테고리 클릭 → URL 패턴: `/app/exploding-topics/{category}-topics`

---

**카테고리 내 토픽 목록 화면 (Business Topics, snap-database-business.md 확인):**

- 브레드크럼: Database / Business
- 페이지 제목: "Business Topics"
- "Export Trend Data to CSV" 버튼 (ref=f86e492)

**필터 5개 DOM 확인 (각 증거 파일 명시):**

| 필터명 | 기본값 | 옵션 전수 | 증거 파일 (열린 상태 DOM) |
|---|---|---|---|
| Sort By | Growth | Growth (f92e1014) · Trend Line (f92e1021) · Discovered Date (f92e1028) · Highest Volume (f92e1035) · Lowest Volume (f92e1042) | snap-db-sortby-open.md |
| Timeframe | 5 years | Future Forecast: 1 year / 과거: 3 months · 6 months · 1 year · 2 years · 5 years · 10 years · 15 years | snap-db-filters.md |
| Growth | all | all · regular · peaked · exploding | snap-db-filters2.md |
| Type | brands + non-brands | brands + non-brands · brands · non-brands | snap-db-volatility.md (내용상 Type dropdown 오픈 상태) |
| Volatility | Volatile + Stable | Volatile + Stable (f92e1050) · Stable (f92e1057) | snap-db-volatility-open.md |

**토픽 카드 구성 (snap-db-filters2.md + screenshot-database-business.png 확인):**
- 3열 그리드 레이아웃
- 카드 요소: 토픽명 | Volume 수치 | Growth(%) | 추세 라인 차트 | 설명 텍스트 | "Track Topic" 버튼
  - 추세 라인 차트: 시각 렌더링 전용 (접근성 트리에 DOM 노드 미반영); screenshot-database-business.png에서 카드 내 차트 확인
- 카드 클릭 URL: `/app/exploding-topics/topic/{slug}`

**Business Topics 예시 카드 (snap-db-filters2.md):**
1. Claude ai: 45.5M Volume, +99X+ Growth
2. Coralogix Ltd.: 9.9K Volume, +99X+ Growth
3. Detectify AB: 170 Volume, +99X+ Growth
4. Eulerity: 1.6K Volume, +99X+ Growth
5. EvolutionIQ: 1.3K Volume, +99X+ Growth
6. Fractional Ceo: 1.3K Volume, +99X+ Growth

---

### 토픽 상세 (/app/exploding-topics/topic/{slug})

**증거:** snap-topic-detail.md (505줄), screenshot-topic-detail.png (Claude ai 토픽 기준)

**상단 행:**
- H1 제목: 토픽명 (예: "Claude ai")
- "Export To CSV" 버튼 (ref=f86e1534)
- "Startup Details" 링크 → `/app/exploding-topics/startup/{slug}` (ref=f86e1539)
- "Track Topic" 버튼 (ref=f86e1544)

**차트 영역:**
- Volume (with info icon): 예 45.5M
- Growth (with info icon): 예 +99X+
- Timeframe 드롭다운 버튼: 예 "5 years" (ref=f86e1552)
- Forecast 토글: checkbox [checked] 기본 ON (ref=f86e1563)
- 메인 차트: 역사 라인 + 점선 예측 라인 (Forecast ON 시)

**3개 하단 섹션:**

**① About The Topic:** 토픽 설명 텍스트 (paragraph)

**② Channel Breakdown:** 8개 채널 수평 바차트
- DOM 구조: 채널 아이콘은 모두 img 요소 (ref=f86e1603~f86e1656)로만 표현 — 채널 텍스트명·alt 없음
- ⚠️ 채널 순서는 screenshot-topic-detail.png에서 시각 추론 (DOM 접근성 트리에 채널명 미포함): LinkedIn · TikTok · YouTube · Instagram · X(Twitter) · Facebook · Reddit · Pinterest
- 채널 옆 확장 버튼(ref=f86e1662) 존재

**③ Key Indicators:** 6개 지표, 각 3가지 값 (선택된 값이 강조 표시)

| 지표 | 가능한 값 |
|---|---|
| Growth | Exploding · Regular · Peaked |
| Speed | Exponential · Constant · Stationary |
| Seasonality | High · Medium · Low |
| Volatility | High · Average · Low |
| Sentiment | Positive · Neutral · Negative |
| Forecast | Growing · Stationary · Declining |

⚠️ 예시(Claude ai): Growth=Exploding, Speed=Constant, Seasonality=Low, Volatility=Average (screenshot-topic-detail.png 시각 추론 — DOM 접근성 트리에 선택 상태 미반영)

**Related Trends 섹션:**
- 관련 검색어 카드 목록 + 성장률 표시
- 페이지네이션: "Page X of Y" + "Next" 버튼 (Claude ai: Page 1 of 21, 카드 14개)
- 각 Related Trend → `/pro/search?query={term}&geo=ALL` 링크

**Related Trends 예시 (Claude ai, snap-topic-detail.md):**
claude ai login +1011% · claude ai free +1562% · claude ai pricing +646% · claude ai vs chatgpt +400% · claude ai subscription +1297% · claude ai down +311% · claude ai anthropic +834% · claude ai pro +1297% · claude ai status +653% · claude ai tutorial +2018% · claude ai full course +900% · claude ai for beginners +4700% · claude ai commercial +99X+ · claude ai agent +2505%

---

### Trend Analysis (/pro/search)

**증거:** snap-trend-analysis.md, snap-trend-analysis-full.md, screenshot-trend-analysis.png, screenshot-trend-analysis-results2.png

**페이지 제목:** "Trend Analysis"
**부제목:** "Get in-depth trend data on any topic"

**입력 컨트롤 (빈 상태, snap-trend-analysis.md 확인):**
- 검색 textbox: "Search for any topic" (ref=f89e196)
- Geo 필터 버튼: "Worldwide" (ref=f89e199) — 클릭 시 44개국 드롭다운

**사용량 카운터:**
- 초기값 "500/500 Analyses remaining | Refreshes in 1 day" (snap-trend-analysis.md ref=f89e210~f89e212 확인)
- 검색 1회 후 실측값: "499/500 Analyses remaining | Refreshes in 1 day" (snap-trend-analysis-full.md ref=f89e309~f89e311 DOM 직접 확인)

**Geo 필터 전체 옵션 (44개, snap-trend-analysis-full.md DOM 확인):**
Worldwide · United States · Argentina · Australia · Austria · Brazil · Canada · China · Colombia · Czech Republic · Denmark · Ecuador · Finland · France · Germany · India · Indonesia · Italy · Japan · Mexico · Netherlands · New Zealand · Norway · Paraguay · Peru · Philippines · Poland · Portugal · Qatar · Romania · Russian Federation · Saudi Arabia · Singapore · Slovenia · South Africa · Spain · Sweden · Thailand · Turkey · Ukraine · United Arab Emirates · United Kingdom · Uruguay · Venezuela

**검색 로딩 단계 (screenshot-trend-analysis-results.png 시각 확인):**
⚠️ 로딩 상태는 일시적 — DOM 스냅샷 미포착 (snap-trend-analysis-full.md는 로딩 완료 후 상태). 아래 3단계 레이블은 screenshot-trend-analysis-results.png에서 시각 추론:
"Analyzing Trend Data For '{query}'" 메시지 + 3단계 진행 애니메이션:
1. Initializing Trend Discovery
2. Analyzing 100M+ Consumer Behavior Signals
3. Finding Related Trends

**검색 결과 구성 (쿼리: "matcha", geo: Worldwide, snap-trend-analysis-full.md 확인):**

**메인 토픽 카드:**
- 토픽명: Matcha
- Volume: 4.09M
- Growth: +324%
- 성장 배지: "exploding"
- Timeframe 드롭다운: "5 years" (ref=f89e324)
- "Track Topic" 버튼 (ref=f89e347)
- Channel Breakdown 패널 (우측): 8개 채널 바차트 (DOM: img 8개, ref=f89e357~f89e410; 채널명은 screenshot-trend-analysis-results2.png 시각 추론 ⚠️)

**Related Trends 섹션:**
- "Export Related Trends Data" 버튼 (ref=f89e426)
- 테이블 4컬럼: Topic (?) | Growth (1 Year) (?) [정렬 가능] | Volume (1 Month) (?) [정렬 가능] | Track
- 각 행: 토픽명 | Growth수치 + 미니 스파크라인 | Volume수치 | "TRACK TOPIC ▼" 드롭다운 버튼

**Related Trends 실제 행 예시 (matcha 검색):**
1. matcha dareyes: +99X+, 210
2. matcha latte grupo firme: +99X+, 390
3. matcha external: +260%, 3.6K
4. matcha near me: +49%, 2.24M
5. matcha foam recipe: +51%, 590
6. matcha fart: +1900%, 20
7. matcha fried chicken: +89%, 170
8. matcha for weight loss: +22%, 18.1K
9. matcha and quarter zips: +99X+, 210
10. matcha asmr: +1082%, 1.3K
11. matcha and the bear: +14%, 1K
12. matcha and labubu: +2900%, 30
13. matcha americano: +50%, 3.6K

---

## P3 탐색 — Trending Startups + Products + TikTok Insights

**증거 파일:**
- snap-trending-startups.md, snap-startups-filters.md, snap-startups-filters2.md, snap-startups-filters3.md, snap-startups-filters4.md, snap-startups-filters5.md, snap-startups-filters6.md, snap-startups-filters7.md, snap-startups-table.md, snap-startup-detail.md
- screenshot-trending-startups.png, screenshot-startup-detail.png
- snap-trending-products.md, snap-trending-products2.md, snap-products-filters.md, snap-products-filters2.md, snap-products-filters3.md, snap-products-filters4.md, snap-products-filters5.md, snap-products-filters6.md, snap-products-filters7.md, snap-products-filters8.md (Sales 드롭다운 열림), snap-products-reviews-open.md (Reviews 드롭다운 열림), snap-products-table.md, snap-product-detail.md, snap-product-tiktok-tab.md
- screenshot-trending-products.png, screenshot-product-detail.png
- snap-tiktok-insights.md, snap-tiktok-insights2.md, snap-tiktok-filters.md, snap-tiktok-filters2.md, snap-tiktok-table.md

---

### Trending Startups (/pro/trending-startups)

**페이지 제목:** "Trending Startups"

**상단 버튼:** "Export Startups to CSV" (ref=f95e189, snap-trending-startups.md)

**테이블 컬럼 (snap-trending-startups.md ref=f95e256~f95e300):**
| 컬럼명 | ref |
|---|---|
| Company Name | f95e257 |
| Growth | f95e264 |
| Volume | f95e275 |
| Total Funding | f95e286 |
| Latest Round | f95e293 |
| No. Employees | f95e300 |
| Categories | f95e307 |

**페이지네이션:** "Next" 버튼 (ref=f95e1032, snap-trending-startups.md)

**실제 데이터 행 예시 (snap-startups-table.md rowgroup DOM 확인):**
1. rē•spin by Halle Berry: Growth=+99X+, Volume=70, Total Funding=Bootstrapped, Latest Round=Bootstrapped, No. Employees=1-10, Categories=Health & Wellness Fitness & Exercise Mental Health
2. abacus ai: Growth=+99X+, Volume=246K, Total Funding=$90.3M, Latest Round=Series C, No. Employees=101-250, Categories=Business Technology Software
3. fastgpt: Growth=+99X+, Volume=6.6K, Total Funding=Undisclosed, Latest Round=Bootstrapped, No. Employees=1-10, Categories=Technology Software Artificial Intelligence

**필터 8개 전수 (드롭다운 클릭 후 DOM 캡처):**

| 필터명 | 기본값 | 옵션 전수 | 증거 파일 |
|---|---|---|---|
| TIMEFRAME | - | Future Forecast: 1yr / 과거: 3mo·6mo·1yr·2yr·5yr·10yr·15yr | snap-startups-filters.md |
| category | all | All + 24종: AI·beauty·CPG·cybersecurity·eco·ecommerce·education·fashion·finance·fitness·food·gaming·health·home·legal·marketing·pets·real estate·science·software·sports·supplements·technology·travel | snap-startups-filters2.md |
| Growth | all | all·Peaked·Regular·Exploding | snap-startups-filters3.md |
| Volume | all | all·Low (10-1,000)·Medium (1001-10,000)·High (10,001-100,000)·Very High (101,000+) | snap-startups-filters4.md (f95e1118~f95e1128) |
| TOTAL FUNDING | all | All·Below $100K·$100K-$1M·$1M-$10M·$10M-$100M·Over $100M | snap-startups-filters5.md (f95e1129~f95e1141) |
| LATEST ROUND | all | All + 24종: Angel·Bootstrapped·Pre Seed·Seed·Series A~H·Convertable Note·Corporate Round·Crowdfunding·Debt Financing·Grant·Initial Coin Offering·Non Equity Assistance·Post IPO Debt·Private Equity·Public·Venture Round·Acquired | snap-startups-filters6.md (f95e1142~f95e1192) |
| NO. EMPLOYEES | all | All·1-10·11-50·51-100·101-250·251-500·501-1000·1001-5000·5001-10000·10000+ | snap-startups-filters7.md (f95e1193~f95e1213) |
| LOCATION | all | All·Africa·Asia·Europe·North America·Oceania·South America | snap-startups-table.md (f95e1214~f95e1228) |

---

### 스타트업 상세 (/startup/{slug})

**증거:** snap-startup-detail.md, screenshot-startup-detail.png (rē•spin by Halle Berry 기준)
**URL 패턴:** `/app/exploding-topics/startup/{startup-slug}` (예: `/startup/rspin-by-halle-berry`)

**상단 행:**
- generic 텍스트: 스타트업명 "rē•spin by Halle Berry" (ref=f95e1336) ⚠️ heading[level=1] 요소 없음 — 토픽 상세(/topic/)와 달리 DOM은 generic 컨테이너로 렌더링됨
- "Export To CSV" 버튼 (ref=f95e1339)
- "Track Topic" 버튼 (ref=f95e1346)

**스타트업 정보 카드 (ref=f95e1347~f95e1389):**
- 회사 로고 (img)
- 설명 텍스트 (paragraph)
- 메타데이터 필드:
  | 필드명 | 예시값 | ref |
  |---|---|---|
  | Founded Date | - | f95e1356/f95e1357 |
  | No. Employees | 1-10 | f95e1359/f95e1360 |
  | total Funding | Bootstrapped | f95e1362/f95e1363 |
  | Latest Round | Bootstrapped | f95e1365/f95e1366 |
  | Location | - | f95e1368/f95e1369 |
  | Website | re-spin.com (링크) | f95e1371/f95e1376 |
  | Social Platforms | Facebook·Twitter 아이콘 링크 | f95e1377~f95e1389 |

**추세 차트 영역:**
- Timeframe 버튼: "5 years" (ref=f95e1397)
- Volume: 70 (ref=f95e1405)
- Growth: +99X+ (ref=f95e1410)

**Channel Breakdown (ref=f95e1420~f95e1515):**
- ⚠️ 채널 바차트 — DOM: 채널 아이콘은 img 요소만 (채널명 텍스트/alt 없음). screenshot-startup-detail.png 시각 추론 — DOM 접근성 트리에 미반영

**Key Indicators (ref=f95e1518~f95e1599) — 6개 지표 (토픽 상세와 동일):**
| 지표 | 가능한 값 |
|---|---|
| Growth | Exploding·Regular·Peaked |
| Speed | Exponential·Constant·Stationary |
| Seasonality | High·Medium·Low |
| Volatility | High·Average·Low |
| Sentiment | Positive·Neutral·Negative |
| Forecast | Growing·Stationary·Declining |

**Categories (ref=f95e1601~f95e1608):**
- 카테고리 링크 (예: Health & Wellness → `/pro/health-trending-startups`)

**Related Startups (ref=f95e1610~f95e1667):**
- 4개 카드: 스타트업명 + 설명 + Growth% + 링크 (`/startup/{slug}`)
- 예시: Evernow (+200%), Elektra Health (+422%), Gennev (+350%), Midi health (+2700%)

**Related Trends (ref=f95e1669~f95e1748):**
- 관련 검색어 + Growth% 링크 (→ `/pro/search?query={term}&geo=ALL`)
- 예시: berry reviews (+136%), halle berry workout routine (+22%), halle berry (+22%)
- 페이지네이션: "Page 1 of 1" (ref=f95e1750)

---

### Trending Products (/pro/trending-products)

**페이지 제목:** "Trending Products"

**상단 버튼:** "Export Products to CSV" (ref=f98e189, snap-trending-products2.md)

**테이블 컬럼 (snap-trending-products2.md ref=f98e543 header row):**
| 컬럼명 | ref |
|---|---|
| Product Information | f98e544 |
| Growth | f98e551 (sortable) |
| Volume | f98e562 (sortable) |
| TikTok Activity | f98e574 |
| Avg. Revenue | f98e581 (sortable) |
| Avg. BSR | f98e592 (sortable) |
| Avg. Price | f98e603 (sortable) |
| Avg. Sales | f98e614 (sortable) |
| Avg. Reviews | f98e626 (sortable) |

**실제 데이터 행 예시 (snap-products-table.md rowgroup DOM 확인):**
1. Wolverine peptide: Growth=+99X+, Volume=49.5K, TikTok Activity="Kelly Murphy 2m", Avg. Revenue=$541,289.69, Avg. BSR=183,314, Avg. Price=$34.17, Avg. Sales=14,199, Avg. Reviews=4.5/5 (12,753)
2. Tallow body lotion: Growth=+99X+, Volume=590, TikTok Activity="Rooted & Rendered Goods Co. 567.9k", Avg. Revenue=$178,420.87, Avg. BSR=43,120, Avg. Price=$22.12, Avg. Sales=6,186, Avg. Reviews=4.4/5 (1,677)
3. Nano hydroxyapatite toothpaste: Growth=+99X+, Volume=90.5K, TikTok Activity="-", Avg. Revenue=$472,691.86, Avg. BSR=10,402, Avg. Price=$15.47, Avg. Sales=34,635, Avg. Reviews=4.5/5 (7,204)

**TikTok Activity 컬럼 형식:** "인플루언서명 조회수" (예: "Kelly Murphy 2m") — 해당 상품의 상위 TikTok 포스트 작성자 + 조회수

**필터 9개 전수 (드롭다운 클릭 후 DOM 캡처):**

| 필터명 | 기본값 | 옵션 전수 | 증거 파일 |
|---|---|---|---|
| Timeframe | 5 years | Future Forecast: 1yr / 과거: 3mo·6mo·1yr·2yr·5yr·10yr·15yr | snap-products-filters.md (f98e2034~f98e2061) |
| Category | all | All + 18종: baby·beauty·CPG·eco·education·fashion·fitness·Food & Beverage·gaming·health·home·kitchen·luxury·pets·sports·supplements·technology·travel | snap-products-filters2.md (f98e2374~f98e2393) |
| Growth | all | all·Peaked·Regular·Exploding | snap-products-filters3.md (f98e2706~f98e2729) |
| Volume | all | all·Low (10-1,000)·Medium (1001-10,000)·High (10,001-100,000)·Very High (101,000+) | snap-products-filters4.md (f98e3043~f98e3053) |
| Revenue | all | all·Below $5K·$5K-$10K·$10K-$20K·$20K-$50K·$50K-$100K·$100K-$500K·$500K-$1M·Over $1M | snap-products-filters5.md (f98e3366~f98e3384) |
| BSR | all | all·Below 1k·1k-5k·5k-10k·10k-50k·50k-100k·100k-500k·Over 500k | snap-products-filters6.md (f98e3697~f98e3713) |
| Price | all | all·Below $20·$20-$50·$50-$100·$100-$200·$200-$500·$500-$1000·Over $1000 | snap-products-filters7.md (f98e4026~f98e4042) |
| Sales | all | all·Below 200·200-500·500-1k·1k-2k·2k-5k·5k-10k·Over 10k | snap-products-filters8.md (f98e4355~f98e4371) |
| Reviews | all | all (URL: 기본) / "& up" ×4 — 별점 개수는 URL로 식별: 4★(-4-stars-up) · 3★(-3-stars-up) · 2★(-2-stars-up) · 1★(-1-star-up). ⚠️ 별 아이콘은 img 요소(접근성 트리에 별 개수 미반영)이므로 별점 수는 URL slug로 확정 | snap-products-reviews-open.md (all=f107e1757, 4★=f107e1759, 3★=f107e1771, 2★=f107e1783, 1★=f107e1795 — 각 link의 /url로 별점 확인) |

---

### 제품 상세 (/product/{slug})

**증거:** snap-product-detail.md (Key Metrics 탭), snap-product-tiktok-tab.md (TikTok Insights ADD-ON 탭), screenshot-product-detail.png (Wolverine peptide 기준)
**URL 패턴:** `/app/exploding-topics/product/{product-slug}` (예: `/product/wolverine-peptide-hWS3jsMm`)

**상단 행:**
- generic 텍스트: 제품명 "Wolverine peptide" (ref=f98e5466) ⚠️ heading[level=1] 요소 없음 — DOM은 generic 컨테이너로 렌더링됨
- "Export To CSV" 버튼 (ref=f98e5469)
- "Track Topic" 버튼 (ref=f98e5476)

**제품 정보 카드 (ref=f98e5477~f98e5532):**
- 제품 이미지 (img)
- 설명 텍스트 (paragraph)
- Amazon 핵심 지표 5개:
  | 필드명 | 예시값 | ref |
  |---|---|---|
  | Avg. Revenue | $541,289.69 | f98e5487/f98e5488 |
  | Avg. BSR | 183,314 | f98e5494/f98e5495 |
  | Avg. Price | $34.17 | f98e5501/f98e5502 |
  | Avg. Monthly Sales | 14,199 | f98e5508/f98e5509 |
  | Avg. Reviews | 4.5/5 (12,753) | f98e5515/f98e5529 |
  - ⚠️ Avg. Reviews 별점 표시: img 요소 5개 (f98e5518~f98e5526) — 별점 수치(4.5)는 텍스트 노드에서 확인 가능하나 별 아이콘은 시각 전용

**추세 차트 영역:**
- Timeframe 버튼: "5 years" (ref=f98e5542)
- Forecast 체크박스: [checked] ON (ref=f98e5553)
- Volume: 49.5K (ref=f98e5563)
- Growth: +99X+ (ref=f98e5568)

**탭 구성 (tablist "Product tabs", ref=f98e5577):**
| 탭명 | ref | 선택 여부 |
|---|---|---|
| Key Metrics | f98e5578 | 기본 selected |
| TikTok Insights ADD-ON | f98e5596 | - |
| Top Sellers | f98e5603 | - |
| Related Products | f98e5610 | - |
| Related Trends | f98e5621 | - |

**① Key Metrics 탭 (ref=f98e5629):**
- Channel Breakdown ⚠️ (ref=f98e5633): 채널 바차트 — DOM: img 요소만, 채널명 없음. screenshot-product-detail.png 시각 추론
- Key Indicators (ref=f98e5728): 6개 지표 (토픽·스타트업 상세와 동일)
  - Growth·Speed·Seasonality·Volatility·Sentiment·Forecast, 각 3값
- Categories (ref=f98e5811): 카테고리 링크 (예: Health & Wellness → `/pro/health-trending-products`)

**② TikTok Insights ADD-ON 탭 (ref=f104e561, snap-product-tiktok-tab.md):**
- BETA 배너: "TikTok Insights is currently in beta — features may evolve as we improve the experience." (ref=f104e567)
- **TikTok Overview** 섹션 (시간 필터 combobox ref=f104e575: Past Month [selected] / Past Week):
  | 지표 | 예시값 (Wolverine peptide) | Database Avg | Category Avg | ref |
  |---|---|---|---|---|
  | Total Posts | 46 | 242.3k | 29.3k | f104e580/f104e581 |
  | Total Views | 2m | 36.1b | 4.1b | f104e590/f104e591 |
  | Total Likes | 9.5k | 1.2b | 136.7m | f104e600/f104e601 |
  | Top Views | 200.4k | 2.7m | 2m | f104e610/f104e611 |
  | Top Likes | 4.1k | 156.2k | 111k | f104e620/f104e621 |
- **Top Recent Posts on TikTok** (ref=f104e634): TikTok 영상 썸네일 그리드 (creator명 + Views 수치, TikTok URL 링크), Previous/Next 페이지네이션
  - 예시 포스트: Kelly Murphy 2k Views, tinyapafe5f 787 Views, PeptideP 200.4k Views
- **TikTok Activity Over Time** (ref=f104e762): 시간 필터 combobox (Last 12 Months / Last 6 Months [selected] / Last 3 Months, ref=f104e764), Posts + Views 트래킹 차트 (ref=f104e770/f104e773)
- **Top Related Hashtags On TikTok** (ref=f104e779)

**③ Top Sellers / ④ Related Products / ⑤ Related Trends:** 탭 존재 확인 (DOM 미클릭 — 탭 목록 DOM으로 이름 확인)

---

### TikTok Insights (/pro/tiktok-insights)

**증거:** snap-tiktok-insights.md, snap-tiktok-insights2.md, snap-tiktok-filters.md, snap-tiktok-filters2.md, snap-tiktok-table.md, screenshot-tiktok-insights.png

**페이지 제목:** "TikTok Insights" (사이드바: "TikTok Insights BETA" 배지 포함)

**상단 컨트롤:**
- 섹션 제목: "TikTok Insights" (ref=f101e211)
- "Export TikTok Insights to CSV" 버튼 (ref=f101e213)
- 해시태그 검색 textbox: "# Search TikTok Hashtags" (ref=f101e220)

**필터 3개 전수 (드롭다운 클릭 후 DOM 캡처):**

| 필터명 | 기본값 | 옵션 전수 | 증거 파일 |
|---|---|---|---|
| Sort By | Views Growth | Views Growth·Total Views·Posts Growth·Total Posts | snap-tiktok-filters.md (f101e2317~f101e2321) |
| Timeframe | Past 30 days | Past 30 days·Past 7 days | snap-tiktok-filters2.md (f101e2322~f101e2324) |
| Category | All Categories | All + 18종 (Trending Products와 동일) | snap-tiktok-table.md (f101e2325~f101e2344) |

**테이블 컬럼 (snap-tiktok-insights2.md ref=f101e249):**
| 컬럼명 | ref | 설명 |
|---|---|---|
| Topic | f101e250 | 제품/토픽명 + 설명 + 이미지 |
| TikTok Views | f101e251 | 12개월 스파크라인 (⚠️ 차트 시각 전용) |
| Total Views | f101e262 | 수치 + "Past 30 days" + +X% vs. prev 30 days |
| TikTok Posts | f101e273 | 12개월 스파크라인 (⚠️ 차트 시각 전용) |
| Total Posts | f101e284 | 수치 + "Past 30 days" + +X% vs. prev 30 days |
| Hashtags | f101e295 | 상위 3개 해시태그 + 포스트 수 |

**실제 데이터 행 예시 (snap-tiktok-table.md rowgroup DOM 확인):**
1. Beef tallow balm: Total Views=8.7M (Past 30 days +17.8K% vs prev), Total Posts=19 (Past 30 days +50% vs prev), Hashtags=#beeftallow(409) #skincare(206) #tallowbalm(178)
2. Barrier moisturizer: Total Views=124.4M (Past 30 days +3.7K% vs prev), Total Posts=43 (Past 30 days +54% vs prev), Hashtags=#moisturizer(113) #skincare(102) #skinbarrier(83)
3. Finger exercise equipment: Total Views=65.4M (Past 30 days +2.8K% vs prev), Total Posts=21 (Past 30 days -28% vs prev), Hashtags=#fyp(213) #foryou(84) #viral(60)

**행 클릭 동작:** `/app/exploding-topics/product/{slug}` 제품 상세로 이동 (TikTok Insights 전용 상세 페이지 없음)
- 예: Beef tallow balm 클릭 → `/product/beef-tallow-balm-yu9cQBbQ`

---

## P4 탐색 — Meta Trends + Reports + API

**증거 파일:**
- snap-meta-trends.md (초기 로딩 중 상태)
- snap-meta-trends2.md (데이터 로드 완료)
- snap-meta-trend-detail.md (Holiday Tech Gifts 상세, `/pro/meta-trends/holiday-tech-gifts`)
- snap-meta-trend-subtopic.md (AI Shoes 서브트렌드 인라인 패널)
- snap-reports.md (Reports Library)
- snap-report-detail.md (23 Jun 2026 리포트 상세)
- snap-api.md (API Access)
- screenshot-meta-trend-detail.png, screenshot-reports.png, screenshot-api.png

**탐색일:** 2026-06-30

---

### Meta Trends (/pro/meta-trends/library)

**사이드바 링크명:** "Meta Trends" (ref=f110e160, generic f110e166)
**페이지 섹션 헤더:** "Meta Trends" (text at f110e188)
**상단 링크:** "All Meta Trends" (ref=f110e207) → `/pro/meta-trends`

**카드 구조 (각 메타 트렌드 카드):**
- link (ref=f110e210형) → `/pro/meta-trends/{slug}`
  - heading [level=5]: 트렌드명
  - 설명 텍스트 (paragraph × 3, 첫 번째 카드 "Holiday Tech Gifts"만 확장 표시)
  - "View Analysis" generic + img

**카테고리 섹션 9개 (snap-meta-trends2.md DOM 확인):**

| 섹션 | ref | 카드 수 | 예시 카드 |
|---|---|---|---|
| Trending | f110e205 | 7 | Holiday Tech Gifts·Futuristic Home Products·Next Gen Face Care·Everything is AI·AI Infused Products·AI Marketing Tools·Travel eSIM |
| Technology | f110e280 | 7 | DevOps Spinoffs·Climate FinTech·Accessible Martech·Workflow Automation Tools·Content Monetization Platforms·Headless CMS·Solar Integration |
| Wellness | f110e345 | 6 | Electrolyte Supplements·ADHD Products·Focus Supplements·Breastfeeding Tech·Cold Exposure Products·Sleep Tech |
| AI | f110e408 | 15 | AI Transcription·Blog Post To Video·AI Presentation Makers·AI-Assisted Coding·AI-Enhanced Learning·Short-Form Video Editors·Enterprise Generative AI·MLOps Toolchain·AI Attorneys·AI-Powered Content Generating Tools·AI-Powered Customer Support·AI Sales Tools·AI Video Enhancers·AI Partners·Generative Music |
| Beauty | f110e538 | 13 | Specialty Lotions·TikTok Hair Care·Snail Mucin Skincare·Rice Water Beauty Routine·Ceramide Skincare·Ingredient-Led Skincare·Acid Skincare·TikTok Skincare·Hair Wellness·Antioxidant Skincare·Social Media-First Nails·Face Care Tech·Gen Alpha Skincare |
| B2B | f110e655 | 5 | Construction Tech (f110e660)·SaaS Management Platforms (f110e668)·Expertise as a Service (f110e676)·Restaurant Management Software (f110e684)·Cybersecurity Stack (f110e692) |
| Food and Beverage | f110e706 | 5 | Functional Beverages·Premium Snacks·Coffee Alternatives·TikTok Tastes·Mushrooms Everywhere |
| DTC | f110e759 | 11 | Social Media-First Jewelry·Physical Product Long Tail·DTC Self-Care Products·Secondhand Ecommerce Platforms·TikTok-First Products·Talent-Led DTC Brands·Premium Deodorant·Comfort-Focused Bras·Sustainable Feminine Care·Digital Nomad Products·Digital Nomad Services |
| All Meta Trends | f110e861 | 6+ | Trending Car Accessories·Bike Accessories Trending in 2026·The Smart Kitchen Revolution·Pet Products·Barrier Repair Skincare·Doomsday Preparation·… |

---

### 메타 트렌드 상세 (/pro/meta-trends/{slug})

**증거:** snap-meta-trend-detail.md (Holiday Tech Gifts 기준), snap-meta-trend-subtopic.md (AI Shoes 서브트렌드 클릭)
**URL 패턴:** `/app/exploding-topics/pro/meta-trends/{slug}` (예: `/meta-trends/holiday-tech-gifts`)

**브레드크럼:**
- "All Meta Trends" 링크 (ref=f110e2738) → `/pro/meta-trends/library`
- "/" 구분자 (f110e2739)
- 현재 메타 트렌드명 (f110e2768)

**Ring 시각화 (ref=f110e2741~f110e2755):**
- Inner Ring 텍스트 노드: generic f110e2747 = "Inner Ring"; Outer Ring 텍스트 노드: generic f110e2753 = "Outer Ring" (접근성 트리에 라벨 존재)
- ⚠️ 실제 링 차트 시각 레이아웃 (서브트렌드 위치·크기)은 img 요소 f110e2749/f110e2755 로 렌더링 — screenshot-meta-trend-detail.png 시각 확인

**Background & Analysis 섹션 (ref=f110e2769):**
- 섹션 제목: "Background & Analysis" (f110e2771)
- 분석 텍스트: paragraph × 3 (f110e2773~f110e2775)
- "Read More" 버튼 (ref=f110e2776): 분석 텍스트 전체 펼침

**Related Meta Trends 섹션 (ref=f110e2782):**
- 섹션 제목: "Related Meta Trends" (f110e2784)
- 4개 관련 메타 트렌드 카드 (Holiday Tech Gifts 기준):
  - "AI in Education" (heading[level=4] f110e2788) + "View Trend" 링크 (f110e2789)
  - "Men's Essentials" (f110e2795) + "View Trend" (f110e2796)
  - "Portable Everything" (f110e2802) + "View Trend" → `/pro/meta-trends/Portable-Everything` (f110e2803)
  - "Remote Work Tech" (f110e2809) + "View Trend" (f110e2810)

**서브트렌드 패널 (ref=f110e2761~f110e2765):**
- 패널 제목: 메타 트렌드명 (f110e2763)
- 클릭 가능한 토픽 칩 2열 (f110e2764 좌, f110e2765 우)
  - Holiday Tech Gifts 예시 좌열: AI Shoes·AI Pet camera·5.4 Earphones·AI Mini PC·AI Air Purifier·Viwoods·Ai thermostat·AI Translator Headphones
  - 우열: Plaud Note·AI dishwasher·AI earbuds·Smartphone camera grip·Feno toothbrush·Rfid pet feeder

**서브트렌드 인라인 패널 (클릭 후, ref=f110e2844, snap-meta-trend-subtopic.md):**
- URL 변경 없음 (같은 페이지 내 패널)
- 토픽명: generic (f110e2848) = "AI Shoes"
- Volume: f110e2853 = 4.4K
- Growth: f110e2856 = +99X+
- 설명 텍스트: paragraph (f110e2862)
- 상태 배지: "exploding" (f110e2867)
- "Track Topic" 버튼 (f110e2870)

---

### Reports Library (/pro/reports)

**사이드바 링크명:** "Reports Library" (ref=f110e169/f110e178)
**페이지 제목:** "Reports Library" (ref=f119e187, snap-reports.md)

**리포트 카드 구조 (ref=f119e190~, 클릭 가능 generic):**
- 날짜: generic (f119e191형)
- 4개 토픽 미리보기: img + 토픽명 쌍 × 4
- "Read Report" 텍스트 (f119e213형)
- link → `/pro/reports/{date-id}` (f119e214형)

**실제 리포트 목록 (최신 10개, snap-reports.md DOM 확인):**
1. 23 Jun 2026 → Path Robotics·Joyburst·Nitric Oxide Gummies·Portable Sauna (`/pro/reports/23-jun-2026-MJWF6D`)
2. 16 Jun 2026 → Zeffy·InStride Health·Twister Arm Trainer·Matcha Perfume
3. 09 Jun 2026 → Upsolve·Beyond Aero·Silicon Photonics·SS-31
4. 02 Jun 2026 → Haraz Coffee·Phoenix Tailings·Smart Pet Water Fountain·Prompt Injection
5. 26 May 2026 → Interlune·Pomelo Care·Vagus Nerve Stimulator·Coconut Cologne
6. 19 May 2026 → Fable Pets·Numbuzin·Mini Inkless Printer·Cross-Legged Desk Chair
7. 12 May 2026 → Voltify·Observe.AI·Behind the Meter·Glass Air Fryer
8. 05 May 2026 → Sprinto·Picogrid·Portable EV Charger·GLP 1 Supplement
9. 28 Apr 2026 → CesiumAstro·RoboForce·Ectoin·Longevity Clinic
10. 21 Apr 2026 → Paperpal·JoinBrands·Balcony Solar Panels·E-Sports Betting

---

### 리포트 상세 (/pro/reports/{date-id})

**증거:** snap-report-detail.md (23 Jun 2026 기준)
**URL 패턴:** `/app/exploding-topics/pro/reports/{date-id}` (예: `/pro/reports/23-jun-2026-MJWF6D`)

**브레드크럼 (ref=f119e1598~f119e1602):**
- "Reports Library" 링크 (f119e1600) → `/pro/reports`
- "/" 구분자 (f119e1601)
- 날짜 텍스트 (f119e1602)

**날짜 헤더:** generic "23 Jun 2026" (ref=f119e1603)

**리포트 내용 (뉴스레터 HTML 테이블 레이아웃, ref=f119e1612~):**
- 인트로: 인사말 + 목차 요약 (f119e1629~f119e1639)
- **섹션 1: "Early Bird Companies"** (heading[level=1] ref=f119e1646)
  - 각 항목: heading[level=2] "{스타트업명} (website, search trend)" + 분석 텍스트 + 외부 출처 링크
  - 예시 항목: Path Robotics(f119e1650)·Joyburst(f119e1694)·Firestorm Labs(f119e1732)·Hypershell(f119e1775)
- **섹션 2: "Tomorrow's Products Today"** (heading[level=1] ref=f119e1815)
  - 각 항목: heading[level=2] "{트렌드명} (search trend)" + 분석 텍스트 + 외부 출처 링크
  - 예시 항목: Nitric Oxide Gummies(f119e1819)·Synthetic Data(f119e1861)·Burnout Recovery(f119e1898)·Portable Sauna

---

### API Access (/pro/api)

**사이드바 링크명:** "API Access" (ref=f128e179/f128e183)
**URL:** `/app/exploding-topics/pro/api`

**상단 메시지 (ref=f128e190):**
- "Access our growing index of exclusive trends, proprietary metrics, and more."
- "Upgrade today to access our robust API" (f128e196) — 현재 플랜에 API 미포함
- 업그레이드 연락: app-center@semrush.com (link f128e199)

**API 요금제 4단계 (ref=f128e203, "Add API package" 섹션):**

| 요금제 | ref | 가격 | 유형 | 포함 기능 |
|---|---|---|---|---|
| 1K REQUESTS | f128e206 | $1000 (f128e209) + /mo (f128e210) | Internal Use Only (f128e211) | 1,000 API requests per month (f128e213) · All API endpoints (f128e214) |
| 5K REQUESTS | f128e218 | $2000 (f128e221) + /mo (f128e222) | Internal Use Only (f128e223) | 5,000 API requests per month (f128e225) · All API endpoints (f128e226) |
| 25K REQUESTS | f128e230 | $4000 (f128e233) + /mo (f128e234) | Internal Use Only (f128e235) | 25,000 API requests per month (f128e237) · All API endpoints (f128e238) |
| CUSTOM | f128e242 | Contact Us (f128e245) | Commercial Use (f128e246) | 상업적 사용 커스텀 패키지 (f128e247) |

**버튼:**
- "Add Package" (ref=f128e215/f128e227/f128e239) — 1K/5K/25K 요금제 각각
- "Request Pricing" (ref=f128e248) — CUSTOM 요금제

**미열람 항목:**
- [ ] API 엔드포인트 목록 상세 — API 구독 없어 접근 불가 — 2026-06-30
