# 후보 목록 (SSOT)

이 파일이 후보/발견사항의 유일 출처(SSOT)다. 후보의 현재 상태·근거는 여기서만 수정한다. progress.md에는 "몇 단계 진행 중"만 기록하고 후보 세부사항은 복제하지 않는다.

## Stage 0 Sweep 커버리지 매트릭스

| Category | Pass A (avoid) | Pass B (hunt) | Status |
|---|---|---|---|
| Business | ✅ (exploding·brands·Highest Volume, 25행) | ✅ (regular·non-brands·Lowest Volume, 25행) | done |
| Technology | ✅ (25행) | ✅ (25행) | done |
| Beauty | ✅ (25행) | ✅ (25행) | done |
| Health & Wellness | ✅ (25행) | ✅ (25행) | done |
| Home | ✅ (25행) | ✅ (25행) | done |
| Entertainment | ✅ (25행) | ✅ (25행) | done |
| Fashion | ✅ (25행) | ✅ (25행) | done |
| Finance | ✅ (25행) | ✅ (25행) | done |
| Food & Beverage | ✅ (25행) | ✅ (25행) | done |
| Industry | ✅ (25행) | ✅ (25행) | done |
| Lifestyle & Culture | ✅ (25행) | ✅ (25행) | done |
| Retail | ✅ (25행) | ✅ (25행) | done |
| Productivity | ✅ (25행) | ✅ (25행) | done |
| Supply Chain & Logistics | ✅ (25행) | ✅ (25행) | done |
| Marketing | ✅ (25행) | ✅ (25행) | done |
| Cybersecurity | ✅ (25행) | ✅ (25행) | done |
| Human Resources | ✅ (25행) | ✅ (25행) | done |
| Legal | ✅ (25행) | ✅ (25행) | done |
| Real Estate | ✅ (25행) | ✅ (실제 20행뿐 — 필터 조건상 데이터 한계, 파싱 누락 아님) | done |
| Workplace | ✅ (25행) | ✅ (25행) | done |

**20/20 카테고리 커버리지 완성 — 2026-07-02.**

**필터 방법론 노트:** Trends Database 서브뷰는 Sort By/Timeframe/Growth/Type/Volatility 5개 필터만 존재하고 별도 Volume 필터가 없음. Pass A는 Growth=exploding + Type=brands + Sort By=Highest Volume, Pass B는 Growth=regular + Type=non-brands + Sort By=Lowest Volume 조합으로 근사.

### Stage 0 원재료 — 배치1 (Business·Technology·Beauty·Health & Wellness·Home)

형식: 이름 | 카테고리 | Pass | Volume | Growth | Type. 분석·평가 없음(Stage 1 Triage에서 처리).

#### Pass A — 이미 크라우디드된 영역 (회피 참고용)

**Business** (Growth=exploding, Type=brands, Sort=Highest Volume):
Claude ai | Business | A | 45.5M | +99X% | brand
Sofascore | Business | A | 7.48M | +92% | brand
Stake | Business | A | 7.48M | +208% | brand
govee | Business | A | 7.48M | +386% | brand
Softr | Business | A | 5M | +1867% | brand
Labcorp | Business | A | 4.09M | +17% | brand
Protonmail | Business | A | 4.09M | +22% | brand
Stitched | Business | A | 4.09M | +109% | brand
buc-ees | Business | A | 4.09M | +194% | brand
Cloudflare | Business | A | 3.35M | +900% | brand
Rocket Lawyer | Business | A | 3.35M | +79% | brand
Hoka | Business | A | 2.74M | +235% | brand
Revolut | Business | A | 2.74M | +333% | brand
Stripe, Inc. | Business | A | 2.74M | +171% | brand
Vercel | Business | A | 2.74M | +3750% | brand
itchio | Business | A | 2.74M | +567% | brand
Bandlab | Business | A | 2.24M | +422% | brand
Netlify | Business | A | 2.24M | +1000% | brand
Owala | Business | A | 2.24M | +6600% | brand
ClickUp | Business | A | 1.83M | +222% | brand
Matific | Business | A | 1.83M | +520% | brand
Palantir | Business | A | 1.83M | +290% | brand
Substack | Business | A | 1.83M | +1183% | brand
Arc'teryx | Business | A | 1.5M | +225% | brand
Edikted | Business | A | 1.5M | +1467% | brand

**Technology** (동일 필터):
Claude ai | Technology | A | 45.5M | +99X% | brand
CapCut | Technology | A | 16.6M | +800% | brand
Sofascore | Technology | A | 7.48M | +92% | brand
govee | Technology | A | 7.48M | +386% | brand
jow | Technology | A | 6.12M | +62% | brand
Softr | Technology | A | 5M | +1867% | brand
Protonmail | Technology | A | 4.09M | +22% | brand
Cloudflare | Technology | A | 3.35M | +900% | brand
Rocket Lawyer | Technology | A | 3.35M | +79% | brand
Lovable | Technology | A | 2.74M | +878% | brand
Revolut | Technology | A | 2.74M | +333% | brand
Stripe, Inc. | Technology | A | 2.74M | +171% | brand
Vercel | Technology | A | 2.74M | +3750% | brand
itchio | Technology | A | 2.74M | +567% | brand
Bandlab | Technology | A | 2.24M | +422% | brand
Manus | Technology | A | 2.24M | +956% | brand
Netlify | Technology | A | 2.24M | +1000% | brand
Obsidian | Technology | A | 2.24M | +192% | brand
ClickUp | Technology | A | 1.83M | +222% | brand
Matific | Technology | A | 1.83M | +520% | brand
Palantir | Technology | A | 1.83M | +290% | brand
Stremio | Technology | A | 1.83M | +330% | brand
Substack | Technology | A | 1.83M | +1183% | brand
Whoop | Technology | A | 1.83M | +546% | brand
Kaggle | Technology | A | 1.5M | +344% | brand

**Beauty** (동일 필터):
Medicube | Beauty | A | 1.5M | +7700% | brand
Sol De Janeiro | Beauty | A | 1.5M | +1850% | brand
Beauty of joseon | Beauty | A | 823K | +6800% | brand
Carroten | Beauty | A | 823K | +567% | brand
Laneige | Beauty | A | 450K | +106% | brand
Medik8 | Beauty | A | 368K | +325% | brand
cosrx | Beauty | A | 368K | +123% | brand
Dr. Squatch | Beauty | A | 301K | +107% | brand
Typology | Beauty | A | 301K | +236% | brand
Carpe deodorant | Beauty | A | 246K | +1775% | brand
Fresha | Beauty | A | 246K | +400% | brand
Gisou | Beauty | A | 246K | +500% | brand
Pura | Beauty | A | 246K | +88% | brand
SKIN1004 | Beauty | A | 246K | +1800% | brand
Salt and stone | Beauty | A | 246K | +1014% | brand
Wild deodorant | Beauty | A | 246K | +382% | brand
MCoBeauty | Beauty | A | 201K | +633% | brand
Manucurist | Beauty | A | 201K | +525% | brand
Ouai | Beauty | A | 201K | +308% | brand
Torriden | Beauty | A | 201K | +7300% | brand
drmtlgy | Beauty | A | 201K | +500% | brand
vanicream | Beauty | A | 201K | +400% | brand
Bevel | Beauty | A | 165K | +90% | brand
Danessa Myricks | Beauty | A | 165K | +960% | brand
Haus Labs | Beauty | A | 165K | +3700% | brand

**Health & Wellness** (동일 필터):
Labcorp | Health & Wellness | A | 4.09M | +17% | brand
Hoka | Health & Wellness | A | 2.74M | +235% | brand
Whoop | Health & Wellness | A | 1.83M | +546% | brand
Sol De Janeiro | Health & Wellness | A | 1.5M | +1850% | brand
Carroten | Health & Wellness | A | 823K | +567% | brand
Neuro | Health & Wellness | A | 823K | +98% | brand
Geek bar | Health & Wellness | A | 673K | +106% | brand
Kinder's | Health & Wellness | A | 673K | +671% | brand
Vitals | Health & Wellness | A | 550K | +179% | brand
Loop earplugs | Health & Wellness | A | 450K | +1900% | brand
Coros | Health & Wellness | A | 368K | +267% | brand
Grounding | Health & Wellness | A | 368K | +236% | brand
Tenga | Health & Wellness | A | 368K | +117% | brand
momcozy | Health & Wellness | A | 368K | +6700% | brand
Dr. Squatch | Health & Wellness | A | 301K | +107% | brand
LMNT | Health & Wellness | A | 301K | +775% | brand
Blue Chew | Health & Wellness | A | 246K | +233% | brand
Carpe deodorant | Health & Wellness | A | 246K | +1775% | brand
Cure, Inc. | Health & Wellness | A | 246K | +23% | brand
Grow therapy | Health & Wellness | A | 246K | +1425% | brand
Oura | Health & Wellness | A | 246K | +1567% | brand
Ringconn | Health & Wellness | A | 246K | +6900% | brand
Salt and stone | Health & Wellness | A | 246K | +1014% | brand
Wild deodorant | Health & Wellness | A | 246K | +382% | brand
Cando | Health & Wellness | A | 201K | +100% | brand

**Home** (동일 필터):
Stake | Home | A | 7.48M | +208% | brand
govee | Home | A | 7.48M | +386% | brand
Dreame | Home | A | 550K | +983% | brand
Home Assistant | Home | A | 550K | +425% | brand
Planner 5D | Home | A | 550K | +222% | brand
midea | Home | A | 450K | +217% | brand
eufy | Home | A | 368K | +350% | brand
Tineco | Home | A | 301K | +345% | brand
ecovacs | Home | A | 301K | +455% | brand
Pura | Home | A | 246K | +88% | brand
Zwilling | Home | A | 246K | +38% | brand
FlexiSpot | Home | A | 201K | +675% | brand
Home by me | Home | A | 201K | +656% | brand
Assembly Label | Home | A | 165K | +431% | brand
LTK | Home | A | 165K | +756% | brand
Litter-Robot | Home | A | 165K | +1125% | brand
Castlery | Home | A | 135K | +219% | brand
Cozy Earth | Home | A | 135K | +840% | brand
Saatva | Home | A | 135K | +262% | brand
The Pink Stuff | Home | A | 135K | +37% | brand
SwitchBot | Home | A | 110K | +423% | brand
Tise | Home | A | 110K | +86% | brand
cosori | Home | A | 110K | +460% | brand
Cymbiotika | Home | A | 90.5K | +1160% | brand
Rinse | Home | A | 90.5K | +117% | brand

#### Pass B — 기회탐색 (저볼륨·비브랜드·regular growth)

**Business** (Growth=regular, Type=non-brands, Sort=Lowest Volume):
Ai interference | Business | B | 0-100 | +2200% | non-brand
All in one task management | Business | B | 0-100 | +140% | non-brand
Business sustainability platform | Business | B | 0-100 | +5000% | non-brand
Cloud visualization software | Business | B | 0-100 | +2700% | non-brand
Commodity data software | Business | B | 0-100 | +1300% | non-brand
Construction colombia | Business | B | 0-100 | +2200% | non-brand
Fan data software | Business | B | 0-100 | +4000% | non-brand
Personal health platform | Business | B | 0-100 | +1700% | non-brand
Corporate metaverse | Business | B | 10 | +3300% | non-brand
Instagram caption service | Business | B | 10 | +1400% | non-brand
Performance UGC | Business | B | 10 | +4300% | non-brand
Quantum app development | Business | B | 10 | +179% | non-brand
Serverless cloud technology | Business | B | 10 | +1400% | non-brand
Web syndication | Business | B | 10 | +183% | non-brand
Engage your team | Business | B | 20 | +213% | non-brand
Enterprise Forensics | Business | B | 20 | +3600% | non-brand
Enterprise metaverse | Business | B | 20 | +112% | non-brand
Metaverse sports | Business | B | 20 | +3200% | non-brand
Nft tax software | Business | B | 20 | +1200% | non-brand
Ai website analytics | Business | B | 30 | +4200% | non-brand
Composable data | Business | B | 30 | +4200% | non-brand
Web3 identity | Business | B | 30 | +3300% | non-brand
Cashierless checkout | Business | B | 40 | +1400% | non-brand
Contactless restaurant | Business | B | 40 | +583% | non-brand
Esg advertising | Business | B | 40 | +4400% | non-brand

**Technology** (동일 필터):
31 modified | Technology | B | 0-100 | +4400% | non-brand
3d printed health | Technology | B | 0-100 | +3200% | non-brand
Ai interference | Technology | B | 0-100 | +2200% | non-brand
All in one task management | Technology | B | 0-100 | +140% | non-brand
Arenti baby monitor | Technology | B | 0-100 | +6500% | non-brand
Business sustainability platform | Technology | B | 0-100 | +5000% | non-brand
Cloud visualization software | Technology | B | 0-100 | +2700% | non-brand
Commodity data software | Technology | B | 0-100 | +1300% | non-brand
Fan data software | Technology | B | 0-100 | +4000% | non-brand
Health record platform | Technology | B | 0-100 | +4700% | non-brand
Personal health platform | Technology | B | 0-100 | +1700% | non-brand
Taurus api | Technology | B | 0-100 | +4500% | non-brand
AI Laptop Lock | Technology | B | 10 | +2500% | non-brand
Breastfeeding tech | Technology | B | 10 | +4400% | non-brand
Connected air fryer | Technology | B | 10 | +2700% | non-brand
Corporate metaverse | Technology | B | 10 | +3300% | non-brand
Metaverse api | Technology | B | 10 | +2700% | non-brand
Quantum app development | Technology | B | 10 | +179% | non-brand
Serverless cloud technology | Technology | B | 10 | +1400% | non-brand
Sports performance technology | Technology | B | 10 | +1900% | non-brand
Web syndication | Technology | B | 10 | +183% | non-brand
Counter misinformation | Technology | B | 20 | +4400% | non-brand
Data exploration software | Technology | B | 20 | +1900% | non-brand
Enterprise Forensics | Technology | B | 20 | +3600% | non-brand
Enterprise metaverse | Technology | B | 20 | +112% | non-brand

**Beauty** (동일 필터):
Ashwagandha mask | Beauty | B | 0-100 | +1475% | non-brand
Barley gel | Beauty | B | 10 | +3200% | non-brand
Rye serum | Beauty | B | 30 | +2900% | non-brand
Faded discoloration serum | Beauty | B | 40 | +233% | non-brand
Sea moss serum | Beauty | B | 40 | +2400% | non-brand
Glycolipid cream | Beauty | B | 50 | +3600% | non-brand
Snail mucin spray | Beauty | B | 50 | +2300% | non-brand
Caffeine toner | Beauty | B | 70 | +800% | non-brand
Bakuchiol powder | Beauty | B | 110 | +167% | non-brand
Birch toner | Beauty | B | 110 | +4300% | non-brand
Heatless curler | Beauty | B | 110 | +414% | non-brand
Negative ion brush | Beauty | B | 110 | +5500% | non-brand
Polyglutamic serum | Beauty | B | 110 | +260% | non-brand
Customizable led mask | Beauty | B | 140 | +700% | non-brand
UBeauty | Beauty | B | 170 | +106% | non-brand
Ginseng sunscreen | Beauty | B | 260 | +3200% | non-brand
Pheromone soap | Beauty | B | 320 | +3700% | non-brand
Plump primer | Beauty | B | 320 | +1067% | non-brand
cavitation peeling | Beauty | B | 320 | +1000% | non-brand
Black nail theory | Beauty | B | 390 | +1200% | non-brand
Pistachio body butter | Beauty | B | 390 | +6100% | non-brand
Azelaic acid powder | Beauty | B | 480 | +1750% | non-brand
Hyaluronic acid scalp serum | Beauty | B | 480 | +2700% | non-brand
Luxury bath oil | Beauty | B | 480 | +625% | non-brand
Mimosu | Beauty | B | 480 | +100% | non-brand

**Health & Wellness** (동일 필터):
31 modified | Health & Wellness | B | 0-100 | +4400% | non-brand
3d printed health | Health & Wellness | B | 0-100 | +3200% | non-brand
Health record platform | Health & Wellness | B | 0-100 | +4700% | non-brand
Personal health platform | Health & Wellness | B | 0-100 | +1700% | non-brand
Sugar Dilemma | Health & Wellness | B | 0-100 | +47% | non-brand
Breastfeeding tech | Health & Wellness | B | 10 | +4400% | non-brand
Hidden elixir | Health & Wellness | B | 10 | +4500% | non-brand
Quantum app development | Health & Wellness | B | 10 | +179% | non-brand
Sports performance technology | Health & Wellness | B | 10 | +1900% | non-brand
Chondroitin gummies | Health & Wellness | B | 20 | +1400% | non-brand
Filtered showerhead | Health & Wellness | B | 20 | +4000% | non-brand
L glutamine supplements | Health & Wellness | B | 20 | +88% | non-brand
Rye serum | Health & Wellness | B | 30 | +2900% | non-brand
Sea moss powder | Health & Wellness | B | 40 | +111% | non-brand
Sea moss serum | Health & Wellness | B | 40 | +2400% | non-brand
Fit king boots | Health & Wellness | B | 50 | +2800% | non-brand
Glycolipid cream | Health & Wellness | B | 50 | +3600% | non-brand
Concomitant drug | Health & Wellness | B | 70 | +100% | non-brand
Indestructible smartwatch | Health & Wellness | B | 70 | +500% | non-brand
Pelvic therapy wand | Health & Wellness | B | 70 | +4300% | non-brand
Speaker bracelet | Health & Wellness | B | 70 | +1800% | non-brand
freebirth | Health & Wellness | B | 70 | +254% | non-brand
Ethyl eicosapentaenoic acid | Health & Wellness | B | 90 | +2600% | non-brand
Portable hyperbaric bag | Health & Wellness | B | 90 | +2700% | non-brand
Shoulder relaxer | Health & Wellness | B | 90 | +160% | non-brand

**Home** (동일 필터):
Arenti baby monitor | Home | B | 0-100 | +6500% | non-brand
Backseat net | Home | B | 10 | +3400% | non-brand
Connected air fryer | Home | B | 10 | +2700% | non-brand
Portable led table | Home | B | 10 | +2300% | non-brand
Filtered showerhead | Home | B | 20 | +4000% | non-brand
Specialty drip coffee maker | Home | B | 20 | +1100% | non-brand
In-wash scent beads | Home | B | 50 | +2000% | non-brand
Stick ice tray | Home | B | 70 | +111% | non-brand
Acrylic magnetic calendar | Home | B | 90 | +800% | non-brand
Shoulder relaxer | Home | B | 90 | +160% | non-brand
Touchless technology | Home | B | 110 | +223% | non-brand
Grass seed cat litter | Home | B | 120 | +50% | non-brand
Can colander | Home | B | 210 | +243% | non-brand
Air fryer tongs | Home | B | 260 | +300% | non-brand
Smart Standing Desk | Home | B | 260 | +1900% | non-brand
Air fryer grill pan | Home | B | 320 | +150% | non-brand
No Spill Bowl | Home | B | 320 | +65% | non-brand
3D Book Nook | Home | B | 390 | +1400% | non-brand
Plufl bed | Home | B | 390 | +600% | non-brand
Dog calm bed | Home | B | 480 | +350% | non-brand
Ergonomic mug | Home | B | 480 | +2800% | non-brand
Stacked book lamp | Home | B | 480 | +700% | non-brand
Transparent OLED tv | Home | B | 480 | +517% | non-brand
Water Chiller For Cold Plunge | Home | B | 480 | +3600% | non-brand
Wooden Bear Puzzle | Home | B | 480 | +800% | non-brand

### Stage 0 원재료 — 배치2 (Entertainment·Fashion·Finance·Food & Beverage·Industry)

형식: 이름 | 카테고리 | Pass | Volume | Growth | Type. 분석·평가 없음(Stage 1 Triage에서 처리).

#### Pass A — 이미 크라우디드된 영역 (회피 참고용)

**Entertainment** (Growth=exploding, Type=brands, Sort=Highest Volume):
CapCut | Entertainment | A | 16.6M | +800% | brand
Sofascore | Entertainment | A | 7.48M | +92% | brand
Stake | Entertainment | A | 7.48M | +208% | brand
Jellycat | Entertainment | A | 6.12M | +1150% | brand
Spicychat | Entertainment | A | 3.35M | +99X+ | brand
itchio | Entertainment | A | 2.74M | +567% | brand
Bandlab | Entertainment | A | 2.24M | +422% | brand
Owala | Entertainment | A | 2.24M | +6600% | brand
Stremio | Entertainment | A | 1.83M | +330% | brand
Whoop | Entertainment | A | 1.83M | +546% | brand
Arc'teryx | Entertainment | A | 1.5M | +225% | brand
Konami | Entertainment | A | 1.5M | +151% | brand
Toss | Entertainment | A | 673K | +58% | brand
Artlist | Entertainment | A | 550K | +414% | brand
Mana | Entertainment | A | 510K | +104% | brand
Cardtrader | Entertainment | A | 450K | +1417% | brand
LoyalFans | Entertainment | A | 450K | +438% | brand
Qobuz | Entertainment | A | 368K | +287% | brand
tradeit | Entertainment | A | 368K | +523% | brand
VEED.IO | Entertainment | A | 301K | +500% | brand
Bandai | Entertainment | A | 246K | +170% | brand
Fanfix | Entertainment | A | 246K | +1000% | brand
Rekordbox | Entertainment | A | 246K | +173% | brand
Ttsmaker | Entertainment | A | 246K | +99X+ | brand
Wooting | Entertainment | A | 246K | +814% | brand

**Fashion** (Growth=exploding, Type=brands, Sort=Highest Volume):
Stitched | Fashion | A | 4.09M | +109% | brand
Onitsuka Tiger | Fashion | A | 3.35M | +538% | brand
Hoka | Fashion | A | 2.74M | +235% | brand
Edikted | Fashion | A | 1.5M | +1467% | brand
White fox | Fashion | A | 1.5M | +200% | brand
Atolea | Fashion | A | 1.22M | +2800% | brand
Alohas | Fashion | A | 673K | +220% | brand
Suitsupply | Fashion | A | 673K | +131% | brand
Nuuly | Fashion | A | 550K | +1775% | brand
Tecovas | Fashion | A | 550K | +253% | brand
Tala | Fashion | A | 450K | +48% | brand
Vivobarefoot | Fashion | A | 450K | +115% | brand
X-Large | Fashion | A | 450K | +550% | brand
autry | Fashion | A | 368K | +260% | brand
Evereve | Fashion | A | 246K | +121% | brand
Vivaia | Fashion | A | 246K | +1017% | brand
Commense | Fashion | A | 201K | +4650% | brand
MUSINSA | Fashion | A | 201K | +1011% | brand
Altra shoes | Fashion | A | 165K | +231% | brand
Assembly Label | Fashion | A | 165K | +431% | brand
Jean paul gaultier le beau | Fashion | A | 165K | +1425% | brand
LTK | Fashion | A | 165K | +756% | brand
Seed Heritage | Fashion | A | 165K | +68% | brand
Staud | Fashion | A | 165K | +253% | brand
The Frankie Shop | Fashion | A | 165K | +206% | brand

**Finance** (Growth=exploding, Type=brands, Sort=Highest Volume):
Stake | Finance | A | 7.48M | +208% | brand
Revolut | Finance | A | 2.74M | +333% | brand
Stripe, Inc. | Finance | A | 2.74M | +171% | brand
Trade Republic | Finance | A | 1M | +975% | brand
Wealthsimple | Finance | A | 1M | +300% | brand
Zelle | Finance | A | 1M | +56% | brand
Rippling | Finance | A | 673K | +586% | brand
Lemonade | Finance | A | 550K | +47% | brand
upi | Finance | A | 550K | +96% | brand
Qonto | Finance | A | 450K | +221% | brand
tradovate | Finance | A | 450K | +2400% | brand
Hugo Insurance | Finance | A | 368K | +7300% | brand
monday.com | Finance | A | 301K | +250% | brand
Paymenow | Finance | A | 246K | +1567% | brand
Rocket Money | Finance | A | 246K | +525% | brand
msci | Finance | A | 246K | +282% | brand
ryzen | Finance | A | 246K | +94% | brand
Airwallex | Finance | A | 201K | +1300% | brand
Betterment | Finance | A | 201K | +112% | brand
FamPay | Finance | A | 201K | +335% | brand
Adyen | Finance | A | 165K | +263% | brand
Moniepoint | Finance | A | 165K | +800% | brand
Pledge | Finance | A | 165K | +72% | brand
blip | Finance | A | 165K | +119% | brand
InfinitePay | Finance | A | 135K | +240% | brand

**Food & Beverage** (Growth=exploding, Type=brands, Sort=Highest Volume):
Goodles | Food & Beverage | A | 414M | +8000% | brand
jow | Food & Beverage | A | 6.12M | +62% | brand
in-n-out | Food & Beverage | A | 1.5M | +138% | brand
hotpot | Food & Beverage | A | 1.22M | +285% | brand
Ube | Food & Beverage | A | 1M | +133% | brand
Kinder's | Food & Beverage | A | 673K | +671% | brand
Toss | Food & Beverage | A | 673K | +58% | brand
Kettl | Food & Beverage | A | 550K | +175% | brand
Mana | Food & Beverage | A | 510K | +104% | brand
Tru Fru | Food & Beverage | A | 368K | +446% | brand
LMNT | Food & Beverage | A | 301K | +775% | brand
Cure, Inc. | Food & Beverage | A | 246K | +23% | brand
Poppi | Food & Beverage | A | 246K | +369% | brand
Bori | Food & Beverage | A | 201K | +42% | brand
Cando | Food & Beverage | A | 201K | +100% | brand
Coco Fresh Tea & Juice | Food & Beverage | A | 201K | +132% | brand
OLIPOP | Food & Beverage | A | 201K | +520% | brand
Fishwife | Food & Beverage | A | 165K | +713% | brand
Chomps | Food & Beverage | A | 135K | +288% | brand
Grana | Food & Beverage | A | 135K | +8% | brand
Monin | Food & Beverage | A | 135K | +70% | brand
Primo Water | Food & Beverage | A | 135K | +138% | brand
Clean simple eats | Food & Beverage | A | 110K | +1200% | brand
Tinned sardines | Food & Beverage | A | 110K | +318% | brand
TÖST | Food & Beverage | A | 110K | +99X+ | brand

**Industry** (Growth=exploding, Type=brands, Sort=Highest Volume):
Labcorp | Industry | A | 4.09M | +17% | brand
buc-ees | Industry | A | 4.09M | +194% | brand
in-n-out | Industry | A | 1.5M | +138% | brand
Sketchfab | Industry | A | 1.22M | +400% | brand
vevor | Industry | A | 1.22M | +3900% | brand
VinFast | Industry | A | 1M | +224% | brand
lepro | Industry | A | 1M | +269% | brand
ORCID | Industry | A | 823K | +320% | brand
Ecoflow | Industry | A | 673K | +1440% | brand
Kinder's | Industry | A | 673K | +671% | brand
Suitsupply | Industry | A | 673K | +131% | brand
asml | Industry | A | 673K | +248% | brand
excalidraw | Industry | A | 673K | +2200% | brand
Royal Canin | Industry | A | 550K | +16% | brand
Bring | Industry | A | 450K | +76% | brand
Loop earplugs | Industry | A | 450K | +1900% | brand
Spinny | Industry | A | 450K | +203% | brand
Vivobarefoot | Industry | A | 450K | +115% | brand
midea | Industry | A | 450K | +217% | brand
Grounding | Industry | A | 368K | +236% | brand
Neoenergia | Industry | A | 368K | +527% | brand
Reolink | Industry | A | 368K | +315% | brand
Tenga | Industry | A | 368K | +117% | brand
infinityfree | Industry | A | 368K | +488% | brand
Anduril | Industry | A | 301K | +1625% | brand

#### Pass B — 기회탐색 (저볼륨·비브랜드·regular growth)

**Entertainment** (동일 필터):
Corporate metaverse | Entertainment | B | 10 | +3300% | non-brand
Sports performance technology | Entertainment | B | 10 | +1900% | non-brand
Crate trend | Entertainment | B | 20 | +3900% | non-brand
Metaverse sports | Entertainment | B | 20 | +3200% | non-brand
Video game monetization | Entertainment | B | 50 | +4900% | non-brand
Speaker bracelet | Entertainment | B | 70 | +1800% | non-brand
Crypto collectibles | Entertainment | B | 140 | +2900% | non-brand
Customizable led mask | Entertainment | B | 140 | +700% | non-brand
BIPOC books | Entertainment | B | 170 | +30% | non-brand
Nettie Pickleball | Entertainment | B | 170 | +2500% | non-brand
Vr smell | Entertainment | B | 170 | +4300% | non-brand
timekeep | Entertainment | B | 230 | +41% | non-brand
Ai gaming monitor | Entertainment | B | 260 | +2400% | non-brand
Smart boxing gloves | Entertainment | B | 260 | +3600% | non-brand
Smartphone wireless mic | Entertainment | B | 320 | +2200% | non-brand
3D Book Nook | Entertainment | B | 390 | +1400% | non-brand
Ai novel writing | Entertainment | B | 480 | +5300% | non-brand
Ai video filter | Entertainment | B | 480 | +1700% | non-brand
Content creation studio | Entertainment | B | 480 | +4800% | non-brand
Dog ai images | Entertainment | B | 480 | +1800% | non-brand
Transparent OLED tv | Entertainment | B | 480 | +517% | non-brand
Wooden Bear Puzzle | Entertainment | B | 480 | +800% | non-brand
unexplained disappearance | Entertainment | B | 480 | +1500% | non-brand
Ai betting bot | Entertainment | B | 590 | +2200% | non-brand
Audiophile Style | Entertainment | B | 590 | +167% | non-brand

**Fashion** (동일 필터):
Earcuff | Fashion | B | 40 | +100% | non-brand
Esg fashion | Fashion | B | 40 | +1167% | non-brand
issell | Fashion | B | 110 | +4% | non-brand
Compostable underwear | Fashion | B | 260 | +1600% | non-brand
Virtual styling | Fashion | B | 320 | +400% | non-brand
Black nail theory | Fashion | B | 390 | +1200% | non-brand
Cottagecore bag | Fashion | B | 390 | +775% | non-brand
Hijab sleeves | Fashion | B | 480 | +70% | non-brand
Lucky Clover Necklace | Fashion | B | 480 | +2100% | non-brand
Boho tribal braids | Fashion | B | 590 | +5600% | non-brand
Bubble name necklace | Fashion | B | 590 | +2500% | non-brand
Infinity couple Bracelet | Fashion | B | 590 | +2100% | non-brand
Light up princess dress | Fashion | B | 590 | +1100% | non-brand
French glass nails | Fashion | B | 880 | +1800% | non-brand
Non tarnish bracelet | Fashion | B | 880 | +4100% | non-brand
Rucking shoes | Fashion | B | 880 | +50% | non-brand
Rucking shoes | Fashion | B | 880 | +176% | non-brand
Foundation garment | Fashion | B | 1K | +1600% | non-brand
Hijab clips | Fashion | B | 1.6K | +73% | non-brand
Padel backpack | Fashion | B | 1.6K | +2350% | non-brand
Bubble initial necklace | Fashion | B | 1.9K | +1300% | non-brand
Dumbbell bracelet | Fashion | B | 1.9K | +2000% | non-brand
Ethereal makeup | Fashion | B | 1.9K | +1550% | non-brand
Impon | Fashion | B | 1.9K | +82% | non-brand
Maximalist jewelry | Fashion | B | 1.9K | +4000% | non-brand

**Finance** (동일 필터):
Embedded investment | Finance | B | 10 | +4900% | non-brand
Quantum app development | Finance | B | 10 | +179% | non-brand
Enterprise Forensics | Finance | B | 20 | +3600% | non-brand
Green crypto mining | Finance | B | 20 | +227% | non-brand
Metaverse payments | Finance | B | 20 | +1500% | non-brand
Nft tax software | Finance | B | 20 | +1200% | non-brand
Composable data | Finance | B | 30 | +4200% | non-brand
Esg advertising | Finance | B | 40 | +4400% | non-brand
Nft lending | Finance | B | 40 | +1400% | non-brand
Issuer processing | Finance | B | 50 | +1050% | non-brand
Nft analytics | Finance | B | 50 | +457% | non-brand
Web3 funding | Finance | B | 50 | +3700% | non-brand
Crypto borrowing | Finance | B | 90 | +3700% | non-brand
Stasis euro | Finance | B | 90 | +6100% | non-brand
Income inequity | Finance | B | 110 | +1200% | non-brand
Crypto collectibles | Finance | B | 140 | +2900% | non-brand
Crypto operating system | Finance | B | 140 | +1500% | non-brand
Fintech as a service | Finance | B | 140 | +950% | non-brand
Token gating | Finance | B | 140 | +4700% | non-brand
Grayscale Bitcoin Trust (Btc) | Finance | B | 150 | +182% | non-brand
Options trading theta | Finance | B | 150 | +232% | non-brand
DeFi tracking | Finance | B | 170 | +192% | non-brand
Overledger | Finance | B | 170 | +160% | non-brand
Algorithmic stablecoins | Finance | B | 210 | +42% | non-brand
Rally crypto | Finance | B | 210 | +600% | non-brand

**Food & Beverage** (동일 필터):
Sugar Dilemma | Food & Beverage | B | 0-100 | +47% | non-brand
Specialty drip coffee maker | Food & Beverage | B | 20 | +1100% | non-brand
Contactless restaurant | Food & Beverage | B | 40 | +583% | non-brand
Pear ketchup | Food & Beverage | B | 40 | +3200% | non-brand
Sea moss serum | Food & Beverage | B | 40 | +2400% | non-brand
Alltime | Food & Beverage | B | 50 | +35% | non-brand
Cherry ketchup | Food & Beverage | B | 70 | +60% | non-brand
Peach ketchup | Food & Beverage | B | 70 | +11% | non-brand
True oysters | Food & Beverage | B | 90 | +3900% | non-brand
Wellness beverages | Food & Beverage | B | 140 | +1000% | non-brand
Beet root with maca | Food & Beverage | B | 170 | +3500% | non-brand
Lychee liquor | Food & Beverage | B | 180 | +42% | non-brand
Can colander | Food & Beverage | B | 210 | +243% | non-brand
Air fryer tongs | Food & Beverage | B | 260 | +300% | non-brand
Healthy indulgence | Food & Beverage | B | 260 | +4200% | non-brand
Plant based lamb | Food & Beverage | B | 260 | +2900% | non-brand
Sustainable pet food | Food & Beverage | B | 260 | +3700% | non-brand
Air fryer grill pan | Food & Beverage | B | 320 | +150% | non-brand
Fungi protein | Food & Beverage | B | 320 | +111% | non-brand
Human grade pet food | Food & Beverage | B | 380 | +3600% | non-brand
High noon cocktail | Food & Beverage | B | 390 | +733% | non-brand
Crescent 9 seltzer | Food & Beverage | B | 480 | +5100% | non-brand
Cultivated chicken | Food & Beverage | B | 590 | +3500% | non-brand
Maple caramel | Food & Beverage | B | 590 | +112% | non-brand
Ritual rum | Food & Beverage | B | 590 | +64% | non-brand

**Industry** (동일 필터):
3d printed health | Industry | B | 0-100 | +3200% | non-brand
Business sustainability platform | Industry | B | 0-100 | +5000% | non-brand
Construction colombia | Industry | B | 0-100 | +2200% | non-brand
Thca roll | Industry | B | 0-100 | +6800% | non-brand
efforti | Industry | B | 0-100 | +3000% | non-brand
Backseat net | Industry | B | 10 | +3400% | non-brand
Quantum app development | Industry | B | 10 | +179% | non-brand
Counter misinformation | Industry | B | 20 | +4400% | non-brand
Automatic image annotation | Industry | B | 50 | +100% | non-brand
Construction job costing software | Industry | B | 50 | +4800% | non-brand
Automated speech recognition | Industry | B | 70 | +2300% | non-brand
Concomitant drug | Industry | B | 70 | +100% | non-brand
DNA Batteries | Industry | B | 70 | +2100% | non-brand
Hybrid event technology | Industry | B | 70 | +233% | non-brand
Boat rental marketplace | Industry | B | 90 | +336% | non-brand
Ethyl eicosapentaenoic acid | Industry | B | 90 | +2600% | non-brand
Portable hyperbaric bag | Industry | B | 90 | +2700% | non-brand
Income inequity | Industry | B | 110 | +1200% | non-brand
Touchless technology | Industry | B | 110 | +223% | non-brand
Construction saas | Industry | B | 140 | +4100% | non-brand
useful work | Industry | B | 140 | +124% | non-brand
psif | Industry | B | 150 | +107% | non-brand
Ai 3d tool | Industry | B | 170 | +4300% | non-brand
Key fob upgrade | Industry | B | 170 | +83% | non-brand
Nettie Pickleball | Industry | B | 170 | +2500% | non-brand


### Stage 0 원재료 — 배치3 (Lifestyle & Culture·Retail·Productivity·Supply Chain & Logistics·Marketing)

형식: 이름 | 카테고리 | Pass | Volume | Growth | Type. 분석·평가 없음(Stage 1 Triage에서 처리).

#### Pass A — 이미 크라우디드된 영역 (회피 참고용)

**Lifestyle & Culture** (Growth=exploding, Type=brands, Sort=Highest Volume):
Jellycat | Lifestyle & Culture | A | 6.12M | +1150% | brand
Stitched | Lifestyle & Culture | A | 4.09M | +109% | brand
buc-ees | Lifestyle & Culture | A | 4.09M | +194% | brand
Onitsuka Tiger | Lifestyle & Culture | A | 3.35M | +538% | brand
Spicychat | Lifestyle & Culture | A | 3.35M | +99X+ | brand
Matific | Lifestyle & Culture | A | 1.83M | +520% | brand
Atolea | Lifestyle & Culture | A | 1.22M | +2800% | brand
Preply | Lifestyle & Culture | A | 1.22M | +394% | brand
Viator | Lifestyle & Culture | A | 823K | +359% | brand
Geek bar | Lifestyle & Culture | A | 673K | +106% | brand
Kinder's | Lifestyle & Culture | A | 673K | +671% | brand
Nuuly | Lifestyle & Culture | A | 550K | +1775% | brand
Royal Canin | Lifestyle & Culture | A | 550K | +16% | brand
ScratchJr | Lifestyle & Culture | A | 550K | +555% | brand
Mana | Lifestyle & Culture | A | 510K | +104% | brand
Tala | Lifestyle & Culture | A | 450K | +48% | brand
Speechify | Lifestyle & Culture | A | 368K | +527% | brand
momcozy | Lifestyle & Culture | A | 368K | +6700% | brand
Dispo | Lifestyle & Culture | A | 301K | +74% | brand
Open english | Lifestyle & Culture | A | 301K | +146% | brand
Buzzcast | Lifestyle & Culture | A | 246K | +9000% | brand
Deconstruct | Lifestyle & Culture | A | 246K | +744% | brand
Ttsmaker | Lifestyle & Culture | A | 246K | +99X+ | brand
Vivaia | Lifestyle & Culture | A | 246K | +1017% | brand
Wanderlog | Lifestyle & Culture | A | 246K | +5000% | brand
**Retail** (동일 필터):
govee | Retail | A | 7.48M | +386% | brand
Jellycat | Retail | A | 6.12M | +1150% | brand
Stitched | Retail | A | 4.09M | +109% | brand
buc-ees | Retail | A | 4.09M | +194% | brand
Hoka | Retail | A | 2.74M | +235% | brand
itchio | Retail | A | 2.74M | +567% | brand
Owala | Retail | A | 2.24M | +6600% | brand
Arc'teryx | Retail | A | 1.5M | +225% | brand
Edikted | Retail | A | 1.5M | +1467% | brand
Sol De Janeiro | Retail | A | 1.5M | +1850% | brand
in-n-out | Retail | A | 1.5M | +138% | brand
Whatnot | Retail | A | 1.22M | +4800% | brand
vevor | Retail | A | 1.22M | +3900% | brand
Ube | Retail | A | 1M | +133% | brand
lepro | Retail | A | 1M | +269% | brand
Beauty of joseon | Retail | A | 823K | +6800% | brand
Gumroad | Retail | A | 823K | +293% | brand
Viator | Retail | A | 823K | +359% | brand
Ecoflow | Retail | A | 673K | +1440% | brand
Shiprocket | Retail | A | 673K | +80% | brand
Suitsupply | Retail | A | 673K | +131% | brand
Dreame | Retail | A | 550K | +983% | brand
Kettl | Retail | A | 550K | +175% | brand
Royal Canin | Retail | A | 550K | +16% | brand
upi | Retail | A | 550K | +96% | brand

**Productivity** (동일 필터):
govee | Productivity | A | 7.48M | +386% | brand
Softr | Productivity | A | 5M | +1867% | brand
Protonmail | Productivity | A | 4.09M | +22% | brand
Cloudflare | Productivity | A | 3.35M | +900% | brand
Rocket Lawyer | Productivity | A | 3.35M | +79% | brand
Revolut | Productivity | A | 2.74M | +333% | brand
Stripe, Inc. | Productivity | A | 2.74M | +171% | brand
Vercel | Productivity | A | 2.74M | +3750% | brand
Bandlab | Productivity | A | 2.24M | +422% | brand
Netlify | Productivity | A | 2.24M | +1000% | brand
Obsidian | Productivity | A | 2.24M | +192% | brand
ClickUp | Productivity | A | 1.83M | +222% | brand
Matific | Productivity | A | 1.83M | +520% | brand
Substack | Productivity | A | 1.83M | +1183% | brand
Airalo | Productivity | A | 1.22M | +7300% | brand
Clipchamp | Productivity | A | 1.22M | +822% | brand
PhotoRoom | Productivity | A | 1.22M | +1517% | brand
Preply | Productivity | A | 1.22M | +394% | brand
odoo | Productivity | A | 1.22M | +356% | brand
Sender | Productivity | A | 1M | +100% | brand
Toddle | Productivity | A | 1M | +380% | brand
Zelle | Productivity | A | 1M | +56% | brand
tailscale | Productivity | A | 1M | +7200% | brand
Gumroad | Productivity | A | 823K | +293% | brand
Semrush | Productivity | A | 823K | +283% | brand

**Supply Chain & Logistics** (동일 필터):
Palantir | Supply Chain & Logistics | A | 1.83M | +290% | brand
odoo | Supply Chain & Logistics | A | 1.22M | +356% | brand
VinFast | Supply Chain & Logistics | A | 1M | +224% | brand
Kinder's | Supply Chain & Logistics | A | 673K | +671% | brand
Lalamove | Supply Chain & Logistics | A | 673K | +20% | brand
Shiprocket | Supply Chain & Logistics | A | 673K | +80% | brand
asml | Supply Chain & Logistics | A | 673K | +248% | brand
Bring | Supply Chain & Logistics | A | 450K | +76% | brand
Neoenergia | Supply Chain & Logistics | A | 368K | +527% | brand
Cssbuy | Supply Chain & Logistics | A | 165K | +1075% | brand
Roadie | Supply Chain & Logistics | A | 165K | +143% | brand
catl | Supply Chain & Logistics | A | 165K | +327% | brand
loyverse | Supply Chain & Logistics | A | 165K | +170% | brand
Zero Gravity | Supply Chain & Logistics | A | 135K | +30% | brand
EquipmentShare | Supply Chain & Logistics | A | 110K | +700% | brand
Reebelo | Supply Chain & Logistics | A | 110K | +725% | brand
Air Premia | Supply Chain & Logistics | A | 90.5K | +7300% | brand
EcoVadis | Supply Chain & Logistics | A | 90.5K | +314% | brand
Instabox | Supply Chain & Logistics | A | 90.5K | +89% | brand
Xometry | Supply Chain & Logistics | A | 90.5K | +210% | brand
erpnext | Supply Chain & Logistics | A | 90.5K | +387% | brand
Perfora | Supply Chain & Logistics | A | 74K | +313% | brand
Planet labs | Supply Chain & Logistics | A | 74K | +1800% | brand
CargoX | Supply Chain & Logistics | A | 60.5K | +614% | brand
Edgard & Cooper | Supply Chain & Logistics | A | 60.5K | +224% | brand

**Marketing** (동일 필터):
Jellycat | Marketing | A | 6.12M | +1150% | brand
ClickUp | Marketing | A | 1.83M | +222% | brand
Substack | Marketing | A | 1.83M | +1183% | brand
Clipchamp | Marketing | A | 1.22M | +822% | brand
PhotoRoom | Marketing | A | 1.22M | +1517% | brand
Sender | Marketing | A | 1M | +100% | brand
ManyChat | Marketing | A | 823K | +560% | brand
Semrush | Marketing | A | 823K | +283% | brand
Convertio | Marketing | A | 550K | +156% | brand
ko-fi | Marketing | A | 550K | +285% | brand
Gohighlevel | Marketing | A | 450K | +5100% | brand
LoyalFans | Marketing | A | 450K | +438% | brand
vidIQ | Marketing | A | 450K | +287% | brand
Metricool | Marketing | A | 368K | +1038% | brand
Xiaohongshu | Marketing | A | 368K | +2150% | brand
Invideo | Marketing | A | 301K | +538% | brand
Klaviyo | Marketing | A | 301K | +636% | brand
Pinduoduo | Marketing | A | 301K | +350% | brand
Partiful | Marketing | A | 246K | +99X+ | brand
mailerlite | Marketing | A | 246K | +825% | brand
soundon | Marketing | A | 246K | +1417% | brand
Cando | Marketing | A | 201K | +100% | brand
Frame.io | Marketing | A | 201K | +590% | brand
Product Hunt | Marketing | A | 201K | +875% | brand
Statista | Marketing | A | 201K | +289% | brand

#### Pass B — 기회탐색 (저볼륨·비브랜드·regular growth)

**Lifestyle & Culture** (Growth=regular, Type=non-brands, Sort=Lowest Volume):
Instagram caption service | Lifestyle & Culture | B | 10 | +1400% | non-brand
Counter misinformation | Lifestyle & Culture | B | 20 | +4400% | non-brand
Crate trend | Lifestyle & Culture | B | 20 | +3900% | non-brand
Green crypto mining | Lifestyle & Culture | B | 20 | +227% | non-brand
Earcuff | Lifestyle & Culture | B | 40 | +100% | non-brand
Esg fashion | Lifestyle & Culture | B | 40 | +1167% | non-brand
Alltime | Lifestyle & Culture | B | 50 | +35% | non-brand
Climate fintech | Lifestyle & Culture | B | 70 | +2800% | non-brand
DNA Batteries | Lifestyle & Culture | B | 70 | +2100% | non-brand
Indestructible smartwatch | Lifestyle & Culture | B | 70 | +500% | non-brand
freebirth | Lifestyle & Culture | B | 70 | +254% | non-brand
Boat rental marketplace | Lifestyle & Culture | B | 90 | +336% | non-brand
human norms | Lifestyle & Culture | B | 90 | +364% | non-brand
Live hard challenge | Lifestyle & Culture | B | 110 | +120% | non-brand
Grass seed cat litter | Lifestyle & Culture | B | 120 | +50% | non-brand
Beef heart supplement | Lifestyle & Culture | B | 140 | +5000% | non-brand
BIPOC books | Lifestyle & Culture | B | 170 | +30% | non-brand
Beet root with maca | Lifestyle & Culture | B | 170 | +3500% | non-brand
Cohort based courses | Lifestyle & Culture | B | 170 | +4700% | non-brand
Passive hydroponics | Lifestyle & Culture | B | 210 | +1500% | non-brand
Public bookcase | Lifestyle & Culture | B | 210 | +4000% | non-brand
Compostable underwear | Lifestyle & Culture | B | 260 | +1600% | non-brand
Eco friendly gloves | Lifestyle & Culture | B | 260 | +23% | non-brand
Implicit stereotype | Lifestyle & Culture | B | 260 | +215% | non-brand
Plant based lamb | Lifestyle & Culture | B | 260 | +2900% | non-brand

**Retail** (동일 필터):
Corporate metaverse | Retail | B | 10 | +3300% | non-brand
Enterprise metaverse | Retail | B | 20 | +112% | non-brand
Cashierless checkout | Retail | B | 40 | +1400% | non-brand
Earcuff | Retail | B | 40 | +100% | non-brand
Esg fashion | Retail | B | 40 | +1167% | non-brand
Faded discoloration serum | Retail | B | 40 | +233% | non-brand
Alltime | Retail | B | 50 | +35% | non-brand
scoutly | Retail | B | 50 | +112% | non-brand
Boat rental marketplace | Retail | B | 90 | +336% | non-brand
Martech saas | Retail | B | 90 | +3400% | non-brand
Touchless technology | Retail | B | 110 | +223% | non-brand
Mini inkless printer | Retail | B | 170 | +2000% | non-brand
Nettie Pickleball | Retail | B | 170 | +2500% | non-brand
UBeauty | Retail | B | 170 | +106% | non-brand
Lychee liquor | Retail | B | 180 | +42% | non-brand
Can colander | Retail | B | 210 | +243% | non-brand
Enginstar | Retail | B | 210 | +11% | non-brand
Folding power bank | Retail | B | 210 | +2000% | non-brand
Public bookcase | Retail | B | 210 | +4000% | non-brand
Kdp low content books | Retail | B | 260 | +450% | non-brand
B2B BNPL | Retail | B | 320 | +3600% | non-brand
Virtual styling | Retail | B | 320 | +400% | non-brand
Disruptive marketing | Retail | B | 390 | +54% | non-brand
Plufl bed | Retail | B | 390 | +600% | non-brand
Dog calm bed | Retail | B | 480 | +350% | non-brand

**Productivity** (동일 필터):
Serverless cloud technology | Productivity | B | 10 | +1400% | non-brand
Web syndication | Productivity | B | 10 | +183% | non-brand
Engage your team | Productivity | B | 20 | +213% | non-brand
Ai website analytics | Productivity | B | 30 | +4200% | non-brand
Composable data | Productivity | B | 30 | +4200% | non-brand
Me from Allocate | Productivity | B | 40 | +152% | non-brand
Construction job costing software | Productivity | B | 50 | +4800% | non-brand
Issuer processing | Productivity | B | 50 | +1050% | non-brand
Proptech saas | Productivity | B | 50 | +1500% | non-brand
scoutly | Productivity | B | 50 | +112% | non-brand
Hybrid event technology | Productivity | B | 70 | +233% | non-brand
Influencer search engine | Productivity | B | 70 | +3100% | non-brand
Acrylic magnetic calendar | Productivity | B | 90 | +800% | non-brand
Cloud-based monitoring | Productivity | B | 90 | +3900% | non-brand
Configure, price and quote | Productivity | B | 90 | +88% | non-brand
Five-step model | Productivity | B | 90 | +4600% | non-brand
Martech saas | Productivity | B | 90 | +3400% | non-brand
No code backend | Productivity | B | 110 | +767% | non-brand
Construction saas | Productivity | B | 140 | +4100% | non-brand
Data visualization solution | Productivity | B | 140 | +4100% | non-brand
Cohort based courses | Productivity | B | 170 | +4700% | non-brand
Cybersecurity mesh | Productivity | B | 170 | +4500% | non-brand
Mini inkless printer | Productivity | B | 170 | +2000% | non-brand
Design collaboration tool | Productivity | B | 210 | +5000% | non-brand
Enginstar | Productivity | B | 210 | +11% | non-brand

**Supply Chain & Logistics** (동일 필터):
Esg fashion | Supply Chain & Logistics | B | 40 | +1167% | non-brand
Construction job costing software | Supply Chain & Logistics | B | 50 | +4800% | non-brand
scoutly | Supply Chain & Logistics | B | 50 | +112% | non-brand
Configure, price and quote | Supply Chain & Logistics | B | 90 | +88% | non-brand
Crypto operating system | Supply Chain & Logistics | B | 140 | +1500% | non-brand
Mini inkless printer | Supply Chain & Logistics | B | 170 | +2000% | non-brand
B2B BNPL | Supply Chain & Logistics | B | 320 | +3600% | non-brand
Blockchain certificates | Supply Chain & Logistics | B | 320 | +514% | non-brand
Drone startups | Supply Chain & Logistics | B | 320 | +1333% | non-brand
Enterprise Knowledge Graph | Supply Chain & Logistics | B | 480 | +6100% | non-brand
Decentralized identifier | Supply Chain & Logistics | B | 590 | +2600% | non-brand
Micro-Fulfillment | Supply Chain & Logistics | B | 880 | +2600% | non-brand
Carbon accounting software | Supply Chain & Logistics | B | 1K | +5100% | non-brand
Frozen kimbap | Supply Chain & Logistics | B | 1.9K | +4300% | non-brand
Flywheel effect | Supply Chain & Logistics | B | 3.6K | +171% | non-brand
Duty drawback | Supply Chain & Logistics | B | 4.4K | +36% | non-brand
Vendor-managed inventory | Supply Chain & Logistics | B | 4.4K | +2900% | non-brand
Ai mapping | Supply Chain & Logistics | B | 5.4K | +1900% | non-brand
Ai strategy | Supply Chain & Logistics | B | 5.4K | +3300% | non-brand
Global capability center | Supply Chain & Logistics | B | 8.1K | +7000% | non-brand
Business Process Outsourcing | Supply Chain & Logistics | B | 9.9K | +150% | non-brand
Business process management | Supply Chain & Logistics | B | 12.1K | +116% | non-brand
IIoT | Supply Chain & Logistics | B | 12.1K | +105% | non-brand
Export & import business | Supply Chain & Logistics | B | 14.8K | +533% | non-brand
Wax melter | Supply Chain & Logistics | B | 14.8K | +6% | non-brand

**Marketing** (동일 필터):
Instagram caption service | Marketing | B | 10 | +1400% | non-brand
Performance UGC | Marketing | B | 10 | +4300% | non-brand
Web syndication | Marketing | B | 10 | +183% | non-brand
Ai website analytics | Marketing | B | 30 | +4200% | non-brand
Composable data | Marketing | B | 30 | +4200% | non-brand
Esg advertising | Marketing | B | 40 | +4400% | non-brand
Video game monetization | Marketing | B | 50 | +4900% | non-brand
Influencer search engine | Marketing | B | 70 | +3100% | non-brand
Five-step model | Marketing | B | 90 | +4600% | non-brand
Martech saas | Marketing | B | 90 | +3400% | non-brand
human norms | Marketing | B | 90 | +364% | non-brand
Ai keyword research | Marketing | B | 210 | +4800% | non-brand
Smartphone wireless mic | Marketing | B | 320 | +2200% | non-brand
Disruptive marketing | Marketing | B | 390 | +54% | non-brand
Email funnels | Marketing | B | 390 | +457% | non-brand
Content creation studio | Marketing | B | 480 | +4800% | non-brand
Dog ai images | Marketing | B | 480 | +1800% | non-brand
Ephemeral content | Marketing | B | 480 | +500% | non-brand
Marketing as a service | Marketing | B | 480 | +88% | non-brand
Revenue enablement | Marketing | B | 480 | +2100% | non-brand
Personalization AI | Marketing | B | 590 | +5200% | non-brand
AI copywriting tool | Marketing | B | 720 | +291% | non-brand
Notion website builder | Marketing | B | 720 | +2400% | non-brand
Ai video software | Marketing | B | 1K | +4000% | non-brand
keybert | Marketing | B | 1.3K | +65% | non-brand
### Stage 0 원재료 — 배치4 (Cybersecurity·Human Resources·Legal·Real Estate·Workplace)

형식: 이름 | 카테고리 | Pass | Volume | Growth | Type. 분석·평가 없음(Stage 1 Triage에서 처리).

#### Pass A — 이미 크라우디드된 영역 (회피 참고용)

**Cybersecurity** (Growth=exploding, Type=brands, Sort=Highest Volume):
Protonmail | Cybersecurity | A | 4.09M | +22% | brand
Cloudflare | Cybersecurity | A | 3.35M | +900% | brand
Proton VPN | Cybersecurity | A | 1.5M | +1243% | brand
tailscale | Cybersecurity | A | 1M | +7200% | brand
Terabox | Cybersecurity | A | 823K | +1140% | brand
Tryhackme | Cybersecurity | A | 550K | +355% | brand
adguard | Cybersecurity | A | 550K | +242% | brand
Copyleaks | Cybersecurity | A | 368K | +2500% | brand
Mongodb Atlas | Cybersecurity | A | 368K | +238% | brand
Reolink | Cybersecurity | A | 368K | +315% | brand
Datadog | Cybersecurity | A | 246K | +360% | brand
GrapheneOS | Cybersecurity | A | 246K | +1550% | brand
nextdns | Cybersecurity | A | 246K | +627% | brand
Zerotier | Cybersecurity | A | 201K | +335% | brand
Zscaler | Cybersecurity | A | 201K | +208% | brand
porkbun | Cybersecurity | A | 201K | +1150% | brand
Hack the box | Cybersecurity | A | 165K | +307% | brand
Proton drive | Cybersecurity | A | 165K | +3000% | brand
AntiLand | Cybersecurity | A | 135K | +133% | brand
KnowBe4 | Cybersecurity | A | 135K | +178% | brand
verkada | Cybersecurity | A | 135K | +284% | brand
HackerOne | Cybersecurity | A | 110K | +224% | brand
Imanage | Cybersecurity | A | 110K | +166% | brand
Adspower | Cybersecurity | A | 90.5K | +1950% | brand
Nordpass | Cybersecurity | A | 90.5K | +625% | brand
SentinelOne | Cybersecurity | A | 90.5K | +97% | brand
Wappalyzer | Cybersecurity | A | 90.5K | +514% | brand
Wazuh | Cybersecurity | A | 90.5K | +800% | brand
OPNsense | Cybersecurity | A | 74K | +400% | brand
OneRep | Cybersecurity | A | 74K | +93% | brand

**Human Resources** (Growth=exploding, Type=brands, Sort=Highest Volume):
Rippling | Human Resources | A | 673K | +586% | brand
Happy HR | Human Resources | A | 450K | +167% | brand
Glints | Human Resources | A | 368K | +376% | brand
Agent AI | Human Resources | A | 301K | +7600% | brand
We work remotely | Human Resources | A | 246K | +658% | brand
BambooHR | Human Resources | A | 201K | +130% | brand
rocketreach | Human Resources | A | 201K | +469% | brand
Moniepoint | Human Resources | A | 165K | +800% | brand
Jobscan | Human Resources | A | 135K | +421% | brand
Connecteam | Human Resources | A | 110K | +975% | brand
Levels.fyi | Human Resources | A | 110K | +900% | brand
PeopleStrong | Human Resources | A | 110K | +322% | brand
Remote.co | Human Resources | A | 110K | +514% | brand
Checkr | Human Resources | A | 90.5K | +120% | brand
Zayzoon | Human Resources | A | 90.5K | +400% | brand
youscience | Human Resources | A | 90.5K | +2400% | brand
7shifts | Human Resources | A | 74K | +139% | brand
Attio | Human Resources | A | 74K | +3100% | brand
Teamtailor | Human Resources | A | 60.5K | +446% | brand
instawork | Human Resources | A | 60.5K | +345% | brand
EY-Parthenon | Human Resources | A | 49.5K | +688% | brand
Signalhire | Human Resources | A | 49.5K | +400% | brand
Springpod | Human Resources | A | 49.5K | +52% | brand
Ubits | Human Resources | A | 49.5K | +213% | brand
Codesignal | Human Resources | A | 33.1K | +273% | brand
TestGorilla | Human Resources | A | 33.1K | +563% | brand
Time Doctor | Human Resources | A | 33.1K | +377% | brand
Awardco | Human Resources | A | 27.1K | +515% | brand
Prospeo | Human Resources | A | 27.1K | +8000% | brand
Tapcheck | Human Resources | A | 27.1K | +4900% | brand

**Legal** (Growth=exploding, Type=brands, Sort=Highest Volume):
Stake | Legal | A | 7.48M | +208% | brand
Legora | Legal | A | 165K | +4400% | brand
Pledge | Legal | A | 165K | +72% | brand
Yousign | Legal | A | 110K | +184% | brand
LegalPlace | Legal | A | 74K | +300% | brand
Trust & Will | Legal | A | 74K | +488% | brand
Zenbusiness | Legal | A | 60.5K | +175% | brand
EY-Parthenon | Legal | A | 49.5K | +688% | brand
Proven | Legal | A | 49.5K | +235% | brand
Luminance | Legal | A | 40.5K | +116% | brand
Filevine | Legal | A | 33.1K | +400% | brand
Credgenics | Legal | A | 27.1K | +1114% | brand
Sprinto | Legal | A | 22.2K | +400% | brand
draftable | Legal | A | 22.2K | +172% | brand
Septeo | Legal | A | 18.1K | +2600% | brand
Sourcewell | Legal | A | 18.1K | +950% | brand
Veriff | Legal | A | 18.1K | +686% | brand
Dealcloud | Legal | A | 14.8K | +132% | brand
Upsolve | Legal | A | 14.8K | +467% | brand
ComplyAdvantage | Legal | A | 12.1K | +950% | brand
Everlaw | Legal | A | 12.1K | +543% | brand
Summize | Legal | A | 12.1K | +600% | brand
verifiable | Legal | A | 12.1K | +850% | brand
Lawpath | Legal | A | 9.9K | +121% | brand
Unicourt | Legal | A | 6.6K | +231% | brand
Legal pigeon | Legal | A | 5.4K | +411% | brand
Robin ai | Legal | A | 5.4K | +8300% | brand
ymyl | Legal | A | 5.4K | +427% | brand
Cloudlex | Legal | A | 4.4K | +729% | brand

**Real Estate** (Growth=exploding, Type=brands, Sort=Highest Volume):
Lemonade | Real Estate | A | 550K | +47% | brand
Planner 5D | Real Estate | A | 550K | +222% | brand
AppFolio | Real Estate | A | 135K | +267% | brand
Yousign | Real Estate | A | 110K | +184% | brand
TurboTenant | Real Estate | A | 90.5K | +137% | brand
Blueground | Real Estate | A | 74K | +200% | brand
The Social Hub | Real Estate | A | 74K | +1967% | brand
Flock safety | Real Estate | A | 60.5K | +1300% | brand
GoodLeap | Real Estate | A | 49.5K | +305% | brand
Lodgify | Real Estate | A | 49.5K | +509% | brand
Smoobu | Real Estate | A | 40.5K | +218% | brand
DoorLoop | Real Estate | A | 33.1K | +800% | brand
Hostaway | Real Estate | A | 33.1K | +2567% | brand
Kin Insurance | Real Estate | A | 33.1K | +136% | brand
RentSpree | Real Estate | A | 33.1K | +242% | brand
behome | Real Estate | A | 33.1K | +165% | brand
Chupps | Real Estate | A | 22.2K | +163% | brand
Innago | Real Estate | A | 22.2K | +320% | brand
Proptech | Real Estate | A | 22.2K | +187% | brand
co-living | Real Estate | A | 22.2K | +418% | brand
Amenitiz | Real Estate | A | 18.1K | +329% | brand
DAMAC Properties | Real Estate | A | 18.1K | +120% | brand
Figure lending | Real Estate | A | 18.1K | +613% | brand
Greenix | Real Estate | A | 18.1K | +75% | brand
OwnerRez | Real Estate | A | 18.1K | +325% | brand
Rentredi | Real Estate | A | 18.1K | +438% | brand
Truework | Real Estate | A | 18.1K | +241% | brand
Dealcloud | Real Estate | A | 14.8K | +132% | brand
Huspy | Real Estate | A | 14.8K | +1417% | brand
Habyt | Real Estate | A | 12.1K | +638% | brand

**Workplace** (Growth=exploding, Type=brands, Sort=Highest Volume):
ClickUp | Workplace | A | 1.83M | +222% | brand
Otter ai | Workplace | A | 550K | +1080% | brand
Agent AI | Workplace | A | 301K | +7600% | brand
monday.com | Workplace | A | 301K | +250% | brand
We work remotely | Workplace | A | 246K | +658% | brand
Backlog | Workplace | A | 201K | +206% | brand
FlexiSpot | Workplace | A | 201K | +675% | brand
Locket | Workplace | A | 201K | +71% | brand
Notta | Workplace | A | 201K | +800% | brand
ClickHouse | Workplace | A | 110K | +560% | brand
Connecteam | Workplace | A | 110K | +975% | brand
Imanage | Workplace | A | 110K | +166% | brand
Levels.fyi | Workplace | A | 110K | +900% | brand
Next Insurance | Workplace | A | 110K | +467% | brand
Payactiv | Workplace | A | 110K | +400% | brand
PebblePad | Workplace | A | 110K | +75% | brand
Remote.co | Workplace | A | 110K | +514% | brand
figjam | Workplace | A | 110K | +657% | brand
7shifts | Workplace | A | 74K | +139% | brand
Attio | Workplace | A | 74K | +3100% | brand
Blueground | Workplace | A | 74K | +200% | brand
Working Nomads | Workplace | A | 74K | +1450% | brand
GoodLeap | Workplace | A | 49.5K | +305% | brand
Springpod | Workplace | A | 49.5K | +52% | brand
Stationhead | Workplace | A | 49.5K | +190% | brand
Workato | Workplace | A | 49.5K | +383% | brand
Breakroom | Workplace | A | 40.5K | +114% | brand
Focusmate | Workplace | A | 33.1K | +181% | brand
Iflytek | Workplace | A | 33.1K | +2700% | brand

#### Pass B — 기회탐색 (저볼륨·비브랜드·regular growth)

**Cybersecurity** (Growth=regular, Type=non-brands, Sort=Lowest Volume):
AI Laptop Lock | Cybersecurity | B | 10 | +2500% | non-brand
Quantum app development | Cybersecurity | B | 10 | +179% | non-brand
Serverless cloud technology | Cybersecurity | B | 10 | +1400% | non-brand
Enterprise Forensics | Cybersecurity | B | 20 | +3600% | non-brand
Web3 identity | Cybersecurity | B | 30 | +3300% | non-brand
Key fob signal blocker | Cybersecurity | B | 70 | +2200% | non-brand
Ai email security | Cybersecurity | B | 90 | +2000% | non-brand
Cloud-based monitoring | Cybersecurity | B | 90 | +3900% | non-brand
Web3 email | Cybersecurity | B | 90 | +4100% | non-brand
Cybersecurity mesh | Cybersecurity | B | 170 | +4500% | non-brand
Healthcare data interoperability | Cybersecurity | B | 210 | +950% | non-brand
Multi-cloud solution | Cybersecurity | B | 320 | +3000% | non-brand
Tempest browser | Cybersecurity | B | 390 | +1900% | non-brand
Transaction monitoring software | Cybersecurity | B | 390 | +767% | non-brand
Automated incident response | Cybersecurity | B | 480 | +6400% | non-brand
Cyber threat hunting | Cybersecurity | B | 590 | +76% | non-brand
Decentralized identifier | Cybersecurity | B | 590 | +2600% | non-brand
Cyber defamation law | Cybersecurity | B | 720 | +200% | non-brand
Advance-fee scam | Cybersecurity | B | 1K | +3000% | non-brand
ptaas | Cybersecurity | B | 1K | +2700% | non-brand
Data security posture management | Cybersecurity | B | 1.3K | +3200% | non-brand
Identity and Access Management Tools | Cybersecurity | B | 1.3K | +320% | non-brand
Indicator of compromise | Cybersecurity | B | 1.3K | +13% | non-brand
Self-sovereign identity | Cybersecurity | B | 1.3K | +540% | non-brand
pcileech | Cybersecurity | B | 1.3K | +156% | non-brand
Ai penetration testing | Cybersecurity | B | 1.6K | +3300% | non-brand
Networking as a service | Cybersecurity | B | 1.6K | +39% | non-brand
Data clean rooms | Cybersecurity | B | 1.9K | +4900% | non-brand
kubescape | Cybersecurity | B | 1.9K | +6400% | non-brand

**Human Resources** (Growth=regular, Type=non-brands, Sort=Lowest Volume):
Engage your team | Human Resources | B | 20 | +213% | non-brand
Enterprise Forensics | Human Resources | B | 20 | +3600% | non-brand
Income inequity | Human Resources | B | 110 | +1200% | non-brand
Construction saas | Human Resources | B | 140 | +4100% | non-brand
timekeep | Human Resources | B | 230 | +41% | non-brand
Resume writing software | Human Resources | B | 480 | +550% | non-brand
Early wage access | Human Resources | B | 720 | +300% | non-brand
Cover letter checker | Human Resources | B | 880 | +508% | non-brand
Bossware | Human Resources | B | 1.3K | +4200% | non-brand
Unlimited vacation | Human Resources | B | 1.9K | +18% | non-brand
Ai learning assistant | Human Resources | B | 2.9K | +4600% | non-brand
Gender transitioning | Human Resources | B | 2.9K | +7% | non-brand
Workflow automation platform | Human Resources | B | 2.9K | +5100% | non-brand
dodid | Human Resources | B | 2.9K | +118% | non-brand
Fractional cto | Human Resources | B | 4.4K | +6300% | non-brand
Ai interview practice | Human Resources | B | 5.4K | +6200% | non-brand
Crypto payroll | Human Resources | B | 6.6K | +3500% | non-brand
Team Bonding | Human Resources | B | 6.6K | +167% | non-brand
Unconscious bias training | Human Resources | B | 6.6K | +13% | non-brand
Egocentric bias | Human Resources | B | 6.9K | +87% | non-brand
Global capability center | Human Resources | B | 8.1K | +7000% | non-brand
Business Process Outsourcing | Human Resources | B | 9.9K | +150% | non-brand
Online coaching | Human Resources | B | 9.9K | +109% | non-brand
Cover letter generator | Human Resources | B | 12.1K | +467% | non-brand
UX researcher | Human Resources | B | 12.1K | +122% | non-brand
Culturally responsive teaching | Human Resources | B | 14.8K | +59% | non-brand
overworking | Human Resources | B | 14.8K | +27% | non-brand
Medical coding | Human Resources | B | 18.1K | +69% | non-brand
Contingent worker | Human Resources | B | 22.2K | +51% | non-brand

**Legal** (Growth=regular, Type=non-brands, Sort=Lowest Volume):
Enterprise Forensics | Legal | B | 20 | +3600% | non-brand
human norms | Legal | B | 90 | +364% | non-brand
AI Due Diligence | Legal | B | 480 | +2600% | non-brand
Creditors' rights | Legal | B | 480 | +107% | non-brand
Cyber defamation law | Legal | B | 720 | +200% | non-brand
Law chatgpt | Legal | B | 1K | +2300% | non-brand
Ai legal research | Legal | B | 1.3K | +7300% | non-brand
Thc gummies | Legal | B | 1.3K | +125% | non-brand
Gender transitioning | Legal | B | 2.9K | +7% | non-brand
yakuzas | Legal | B | 4.07K | +66% | non-brand
Criminal defenses | Legal | B | 4.4K | +42% | non-brand
Duty drawback | Legal | B | 4.4K | +36% | non-brand
Unconscious bias training | Legal | B | 6.6K | +13% | non-brand
Racial equity | Legal | B | 8.1K | +48% | non-brand
Banking kyc | Legal | B | 9.9K | +83% | non-brand
Thcp vape | Legal | B | 17K | +5600% | non-brand
Medical coding | Legal | B | 18.1K | +69% | non-brand
Whisper transcription | Legal | B | 18.1K | +5800% | non-brand
lienholder | Legal | B | 18.1K | +80% | non-brand
Regulatory affairs | Legal | B | 22.2K | +49% | non-brand
Victim blaming | Legal | B | 22.2K | +74% | non-brand
Business ethics | Legal | B | 27.1K | +153% | non-brand
Paid Family Leave | Legal | B | 27.1K | +52% | non-brand
Video remote interpreting | Legal | B | 27.1K | +141% | non-brand
Legal ai | Legal | B | 49.5K | +5000% | non-brand
Short term rentals | Legal | B | 49.5K | +13% | non-brand
Social justice | Legal | B | 49.5K | +100% | non-brand
Non-disclosure agreement | Legal | B | 60.5K | +93% | non-brand
Stonewalling | Legal | B | 60.5K | +89% | non-brand
Cbdc | Legal | B | 74K | +82% | non-brand

**Real Estate** (Growth=regular, Type=non-brands, Sort=Lowest Volume — 참고: 실제 테이블 총 20행 뿐, 페이지네이션 없음(파싱 누락 아님)):
Corporate metaverse | Real Estate | B | 10 | +3300% | non-brand
Proptech saas | Real Estate | B | 50 | +1500% | non-brand
Creditors' rights | Real Estate | B | 480 | +107% | non-brand
Ai mapping | Real Estate | B | 5.4K | +1900% | non-brand
hcol | Real Estate | B | 5.4K | +143% | non-brand
quadplex | Real Estate | B | 12.1K | +27% | non-brand
lienholder | Real Estate | B | 18.1K | +80% | non-brand
Interior AI | Real Estate | B | 27.1K | +4600% | non-brand
extra space | Real Estate | B | 33.1K | +55% | non-brand
Earnest payment | Real Estate | B | 40.5K | +107% | non-brand
Short term rentals | Real Estate | B | 49.5K | +13% | non-brand
Vertical Farming | Real Estate | B | 60.5K | +7% | non-brand
Care home | Real Estate | B | 90.5K | +86% | non-brand
Passive income | Real Estate | B | 90.5K | +22% | non-brand
scammer | Real Estate | B | 90.5K | +7% | non-brand
Money supply | Real Estate | B | 201K | +37% | non-brand
reits | Real Estate | B | 201K | +59% | non-brand
Eviction | Real Estate | B | 246K | +12% | non-brand
Roomies | Real Estate | B | 301K | +17% | non-brand
Real estate investing | Real Estate | B | 550K | +56% | non-brand

**Workplace** (Growth=regular, Type=non-brands, Sort=Lowest Volume):
Engage your team | Workplace | B | 20 | +213% | non-brand
Acrylic magnetic calendar | Workplace | B | 90 | +800% | non-brand
Income inequity | Workplace | B | 110 | +1200% | non-brand
Smart Standing Desk | Workplace | B | 260 | +1900% | non-brand
Hybrid event platform | Workplace | B | 390 | +586% | non-brand
Ergonomic mug | Workplace | B | 480 | +2800% | non-brand
Digital nomad insurance | Workplace | B | 590 | +5000% | non-brand
Dual laptop screen extender | Workplace | B | 720 | +4100% | non-brand
Early wage access | Workplace | B | 720 | +300% | non-brand
Keyboard cleaning gel | Workplace | B | 720 | +525% | non-brand
Monitor memo board | Workplace | B | 1K | +1500% | non-brand
Social wellness club | Workplace | B | 1K | +7000% | non-brand
Bossware | Workplace | B | 1.3K | +4200% | non-brand
Knowledge culture | Workplace | B | 1.9K | +292% | non-brand
Unlimited vacation | Workplace | B | 1.9K | +18% | non-brand
AI Recruitment Tools | Workplace | B | 2.4K | +5800% | non-brand
Overemployed | Workplace | B | 3.6K | +5000% | non-brand
Ai meeting assistant | Workplace | B | 4.4K | +4100% | non-brand
Team Bonding | Workplace | B | 6.6K | +167% | non-brand
Nurse burn out | Workplace | B | 8.1K | +184% | non-brand
Stand-up meeting | Workplace | B | 8.1K | +93% | non-brand
remote-first | Workplace | B | 9.9K | +4600% | non-brand
overworking | Workplace | B | 14.8K | +27% | non-brand
Pace Scheduler | Workplace | B | 18.1K | +54% | non-brand
Contingent worker | Workplace | B | 22.2K | +51% | non-brand
Victim mentality | Workplace | B | 22.2K | +36% | non-brand
Business ethics | Workplace | B | 27.1K | +153% | non-brand
Microdose mushroom | Workplace | B | 27.1K | +32% | non-brand
Narcissistic abuse | Workplace | B | 27.1K | +6% | non-brand

### Stage 0 원재료 — Meta Trends 스윕 (9개 섹션)

형식: 메타트렌드명 | 섹션 | 한줄설명. **참고(중요): 라이브러리 뷰(`/pro/meta-trends/library`) 카드는 이름 + "View Analysis" 링크만 제공하고 카드별 설명 텍스트가 없음(상세 딥다이브는 Stage 2/3 몫). 한줄설명 칸은 섹션명으로 대체하거나 비워둠. All Meta Trends 섹션은 카드 221개 중 지시에 따라 상위 15개만 기록(전수 스윕 아님, Stage 0/커버리지 목적).**

**Trending 섹션 개요(카드와 별도로 페이지에 존재하는 유일한 서술형 요약):** Trending 섹션 전체 개요(3문단 요약): 홀리데이 시즌 기술 지출 $142B(+7.5% YoY), 스마트홈 기기 판매 +14%, AI 기기(스마트 어시스턴트·번역 이어버드) +28%, Gen Z/밀레니얼이 주도.

**Trending** (6개 카드):
Futuristic Home Products | Trending | (카드에 설명 텍스트 없음)
Next Gen Face Care | Trending | (카드에 설명 텍스트 없음)
Everything is AI | Trending | (카드에 설명 텍스트 없음)
AI Marketing Tools | Trending | (카드에 설명 텍스트 없음)
AI Infused Products | Trending | (카드에 설명 텍스트 없음)
Travel eSIM | Trending | (카드에 설명 텍스트 없음)

**Technology** (7개 카드):
DevOps Spinoffs | Technology | (카드에 설명 텍스트 없음)
Climate FinTech | Technology | (카드에 설명 텍스트 없음)
Accessible Martech | Technology | (카드에 설명 텍스트 없음)
Workflow Automation Tools | Technology | (카드에 설명 텍스트 없음)
Content Monetization Platforms | Technology | (카드에 설명 텍스트 없음)
Headless CMS | Technology | (카드에 설명 텍스트 없음)
Solar Integration | Technology | (카드에 설명 텍스트 없음)

**Wellness** (6개 카드):
Electrolyte Supplements | Wellness | (카드에 설명 텍스트 없음)
ADHD Products | Wellness | (카드에 설명 텍스트 없음)
Focus Supplements | Wellness | (카드에 설명 텍스트 없음)
Breastfeeding Tech | Wellness | (카드에 설명 텍스트 없음)
Cold Exposure Products | Wellness | (카드에 설명 텍스트 없음)
Sleep Tech | Wellness | (카드에 설명 텍스트 없음)

**AI** (15개 카드):
AI Transcription | AI | (카드에 설명 텍스트 없음)
Blog Post To Video | AI | (카드에 설명 텍스트 없음)
AI Presentation Makers | AI | (카드에 설명 텍스트 없음)
AI-Assisted Coding | AI | (카드에 설명 텍스트 없음)
AI-Enhanced Learning | AI | (카드에 설명 텍스트 없음)
Short-Form Video Editors | AI | (카드에 설명 텍스트 없음)
Enterprise Generative AI | AI | (카드에 설명 텍스트 없음)
MLOps Toolchain | AI | (카드에 설명 텍스트 없음)
AI Attorneys | AI | (카드에 설명 텍스트 없음)
AI-Powered Content Generating Tools | AI | (카드에 설명 텍스트 없음)
AI-Powered Customer Support | AI | (카드에 설명 텍스트 없음)
AI Sales Tools | AI | (카드에 설명 텍스트 없음)
AI Video Enhancers | AI | (카드에 설명 텍스트 없음)
AI Partners | AI | (카드에 설명 텍스트 없음)
Generative Music | AI | (카드에 설명 텍스트 없음)

**Beauty** (13개 카드):
Specialty Lotions | Beauty | (카드에 설명 텍스트 없음)
TikTok Hair Care | Beauty | (카드에 설명 텍스트 없음)
Snail Mucin Skincare | Beauty | (카드에 설명 텍스트 없음)
Rice Water Beauty Routine | Beauty | (카드에 설명 텍스트 없음)
Ceramide Skincare | Beauty | (카드에 설명 텍스트 없음)
Ingredient-Led Skincare | Beauty | (카드에 설명 텍스트 없음)
Acid Skincare | Beauty | (카드에 설명 텍스트 없음)
TikTok Skincare | Beauty | (카드에 설명 텍스트 없음)
Hair Wellness | Beauty | (카드에 설명 텍스트 없음)
Antioxidant Skincare | Beauty | (카드에 설명 텍스트 없음)
Social Media-First Nails | Beauty | (카드에 설명 텍스트 없음)
Face Care Tech | Beauty | (카드에 설명 텍스트 없음)
Gen Alpha Skincare | Beauty | (카드에 설명 텍스트 없음)

**B2B** (5개 카드):
Construction Tech | B2B | (카드에 설명 텍스트 없음)
SaaS Management Platforms | B2B | (카드에 설명 텍스트 없음)
Expertise as a Service | B2B | (카드에 설명 텍스트 없음)
Restaurant Management Software | B2B | (카드에 설명 텍스트 없음)
Cybersecurity Stack | B2B | (카드에 설명 텍스트 없음)

**Food and Beverage** (5개 카드):
Functional Beverages | Food and Beverage | (카드에 설명 텍스트 없음)
Premium Snacks | Food and Beverage | (카드에 설명 텍스트 없음)
Coffee Alternatives | Food and Beverage | (카드에 설명 텍스트 없음)
TikTok Tastes | Food and Beverage | (카드에 설명 텍스트 없음)
Mushrooms Everywhere | Food and Beverage | (카드에 설명 텍스트 없음)

**DTC** (11개 카드):
Social Media-First Jewelry | DTC | (카드에 설명 텍스트 없음)
Physical Product Long Tail | DTC | (카드에 설명 텍스트 없음)
DTC Self-Care Products | DTC | (카드에 설명 텍스트 없음)
Secondhand Ecommerce Platforms | DTC | (카드에 설명 텍스트 없음)
TikTok-First Products | DTC | (카드에 설명 텍스트 없음)
Talent-Led DTC Brands | DTC | (카드에 설명 텍스트 없음)
Premium Deodorant | DTC | (카드에 설명 텍스트 없음)
Comfort-Focused Bras | DTC | (카드에 설명 텍스트 없음)
Sustainable Feminine Care | DTC | (카드에 설명 텍스트 없음)
Digital Nomad Products | DTC | (카드에 설명 텍스트 없음)
Digital Nomad Services | DTC | (카드에 설명 텍스트 없음)

**All Meta Trends** (15개 카드  — 전체 221개 중 상위 15개만):
Trending Car Accessories | All Meta Trends | (카드에 설명 텍스트 없음)
Bike Accessories Trending in 2026 | All Meta Trends | (카드에 설명 텍스트 없음)
The Smart Kitchen Revolution | All Meta Trends | (카드에 설명 텍스트 없음)
Pet Products | All Meta Trends | (카드에 설명 텍스트 없음)
Barrier Repair Skincare | All Meta Trends | (카드에 설명 텍스트 없음)
Doomsday Preparation | All Meta Trends | (카드에 설명 텍스트 없음)
Next Gen Beauty | All Meta Trends | (카드에 설명 텍스트 없음)
Beauty Devices & Hardware | All Meta Trends | (카드에 설명 텍스트 없음)
AI Marketing Tools | All Meta Trends | (카드에 설명 텍스트 없음)
AI Infused Products | All Meta Trends | (카드에 설명 텍스트 없음)
Trending Beverages | All Meta Trends | (카드에 설명 텍스트 없음)
Batteries Everywhere | All Meta Trends | (카드에 설명 텍스트 없음)
Natural Anti Inflammatories | All Meta Trends | (카드에 설명 텍스트 없음)
Docking and Charging | All Meta Trends | (카드에 설명 텍스트 없음)
Travel Gadgets | All Meta Trends | (카드에 설명 텍스트 없음)

## Method E 후보 (부트스트랩 경쟁사 인접 틈새)

10개 부트스트랩 회사(ET Trending Startups, LATEST ROUND=Bootstrapped)를 웹서치로 청중 프로파일링(2026-07-02). raw 파일: `raw/method-e/<company-slug>.md`. duckdb는 근거 부족으로 후보 미등록(0개), 나머지 9개 회사에서 총 10개 인접 틈새 후보 도출.

**⚠️ 표본크기(§4-2-4) 예외 적용 명시**: 이 섹션의 인접 틈새 후보들은 아직 Method D 킬러게이트를 통과하지 않은 정성적 스카우팅 단계이므로, CLAUDE.md §4-2-4 예외 조항("Method D를 통과한 후보의 본격 DP헌팅에만 적용")에 따라 세그먼트당 독립 DP 5개 이상 기준을 이 단계에는 적용하지 않는다. 각 후보는 최소 1~2개의 정성적 근거(출처 URL·인용 포함)로 경량 서술되며, 본격 DP헌팅은 Method D 통과 후보에 대해서만 수행한다.

### 시뮬레이터→실물 전환 디버깅/구매 가이드 툴
- **설명**: Wokwi로 회로 설계를 시뮬레이션 검증한 뒤, 실제 부품 구매·배선·실물 디버깅 단계에서 초보 메이커가 겪는 마찰(시뮬레이터-실물 동작 차이, 배선 오류 등)을 줄여주는 체크리스트/AI 어시스턴트형 서비스.
- **근거 회사**: wokwi (IoT/임베디드 시뮬레이터, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: Wokwi 공식 문서·홈페이지가 "시뮬레이션 후 실물 하드웨어 작업"을 명시적으로 별개 단계로 서술("prototype... before working with real hardware")하지만, 그 전환 단계 자체를 지원하는 기능은 제품에 없음. https://wokwi.com/ , https://docs.wokwi.com/guides/esp32 (확인일 2026-07-02)
- **인디해커 스킬셋 적합도 메모**: 풀스택 웹(체크리스트/가이드 앱) + 엣지LLM(AI 어시스턴트형 디버깅 질의응답)과 맞음.

### Etsy 전용 세금/부기 자동화 SaaS
- **설명**: Etsy 판매수수료·배송비·재료비를 자동 분류해 분기별 예상세금까지 계산해주는 Etsy 특화 부기 툴.
- **근거 회사**: everbee (Etsy 상품리서치·매출분석 SaaS, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: EverBee는 상품 리서치·키워드·매출 데이터에만 집중하고 세금/부기는 전혀 다루지 않음. Etsy 자체도 네이티브 회계기능이 부족해 셀러들이 범용 툴(QuickBooks 등)을 억지로 끌어다 씀. https://everbee.io/ , 검색결과요약(Etsy 세금/부기 어려움) (확인일 2026-07-02). ⚠️ Etsy 세금/부기 불만의 개별 Reddit 원문 URL은 미확보(요약 결과 기반) — gaps.md 기록.
- **인디해커 스킬셋 적합도 메모**: 풀스택 웹(회계 SaaS 대시보드) 위주, LLM에이전트로 영수증/거래 자동분류 가능.

### 레거시/트래픽 없는 프로젝트 전용 테스트 생성 보조 서비스
- **설명**: 실제 트래픽 캡처가 불가능한 신규 프로젝트·레거시 코드베이스를 위한, 코드 정적분석+AI 기반 테스트 생성(트래픽 무관) 서비스.
- **근거 회사**: Keploy (AI 테스트케이스 자동생성, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: Keploy는 명시적으로 "실제 API 트래픽 캡처" 방식으로 테스트를 생성(요구사항/프롬프트 기반이 아님) — 트래픽이 없는 프로젝트는 이 방식으로 커버 불가. https://keploy.io/test-case-generator (확인일 2026-07-02). ⚠️ 이 갭에 대한 직접적 사용자 불만 인용은 미확보 — 제품 설계 설명에서의 논리적 추론 수준.
- **인디해커 스킬셋 적합도 메모**: LLM에이전트(코드 정적분석 기반 테스트 생성)와 맞음.

### AirGradient(및 유사 오픈소스 센서) 데이터용 액션형 분석/알림 앱
- **설명**: 학교·소규모 조직이 보유한 raw PM2.5/CO2 센서 데이터를 "환기 타이밍 알림", "교실별 리포트카드", "학부모용 주간 요약" 등 액션 가능한 형태로 가공하는 경량 SaaS.
- **근거 회사**: airgradient (오픈소스 대기질 모니터링 하드웨어+소프트웨어, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: AirGradient는 하드웨어+원시 데이터 로깅에 집중하고 "데이터를 행동으로 전환"하는 상위 분석/알림 레이어는 기본 대시보드 수준으로만 지원(공식 소개는 "optionally send to cloud backend"까지만 언급). https://www.airgradient.com/ , https://www.airgradient.com/blog/open-source-vision/ (확인일 2026-07-02). ⚠️ 직접 사용자 불만 인용 미확보 — 제품 범위 설명에서의 추론 수준. AirGradient 관련 Reddit/포럼 검색은 결과 0건(gaps.md 기록).
- **인디해커 스킬셋 적합도 메모**: 풀스택 웹(대시보드/알림) + 엣지LLM서빙(로컬 센서 데이터 요약) 가능.

### 비-미국 은행 명세서 특화 OCR/추출 서비스
- **설명**: 유럽/아시아 등 특정 지역 은행 명세서 포맷에 특화된 고정확도 OCR 추출 도구.
- **근거 회사**: DocuClipper (금융문서 OCR SaaS, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: DocuClipper는 미국 은행 포맷 위주로 최적화돼 있고, 국제(유럽/아시아/라틴아메리카) 은행 포맷은 "hit-or-miss"로 명시적으로 확인됨. 글로벌 고객 보유 회계법인은 반복적 수작업 정리 필요. https://www.documentric.com/blog/docuclipper-review-2026 (확인일 2026-07-02)
- **인디해커 스킬셋 적합도 메모**: LLM에이전트(OCR+문서구조 파싱) 위주.

### 회계법인용 시즌별 종량제(pay-as-you-go) OCR 처리
- **설명**: 월간 페이지 캡 대신 세금 시즌 등 물량 급증기에만 유연하게 과금하는 대안 OCR 처리 모델.
- **근거 회사**: DocuClipper (금융문서 OCR SaaS, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: "월간 페이지 한도 초과 시 중도 업그레이드 또는 리셋 대기 필요 — 시즌별 물량 변동이 큰 회계법인에 불리"가 리뷰에서 명시적으로 확인됨. https://www.documentric.com/blog/docuclipper-review-2026 (확인일 2026-07-02)
- **인디해커 스킬셋 적합도 메모**: 풀스택 웹(과금/사용량 시스템) 위주, DocuClipper와 직접 경쟁이라기보다 가격모델 차별화 각도.

### 시끄러운 환경 회의 녹음 품질 개선/전사 후처리(QA) 서비스
- **설명**: AI 녹음기의 전사 결과가 소음 많은 대형 회의실에서 부정확해지는 문제를 겨냥한 오디오 향상·전사 교정·화자 재분류 후처리 레이어.
- **근거 회사**: Plaud ai (AI 음성 녹음기 하드웨어+앱, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: "마이크가 크고 시끄러운 방에서 어려움을 겪는다"는 리뷰가 확인됨. https://www.dapperandgroomed.com/blog/plaud-note-review-this-ai-powered-voice-recorder-might-change-the-way-you-work (확인일 2026-07-02). ⚠️ 리뷰 1건 기반이라 근거 약함 — 반복적/다수 사용자 불만인지 추가 검증 필요.
- **인디해커 스킬셋 적합도 메모**: 엣지LLM서빙(오디오 전처리 모델) + LLM에이전트(전사 교정) 적합.

### 현장/필드 근무자 전용 위치기반 업무관리 SaaS
- **설명**: 데스크 모니터링 툴이 커버하지 못하는 필드세일즈·배달·현장서비스 직원을 위한 경량 지오로케이션+업무보고 앱.
- **근거 회사**: Controlio (업무 PC 직원 감시 SaaS, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: "Controlio does not offer geolocation tracking, which can be useful for monitoring the locations of remote or field-based employees"가 경쟁사 비교글에서 명시적으로 확인됨 — Controlio가 타깃하는 "중소기업 원격팀 관리자" 청중과 겹치되 필드 근무자 관리는 놓침. https://www.teramind.co/blog/controlio/ (확인일 2026-07-02)
- **인디해커 스킬셋 적합도 메모**: 안드로이드(필드근무자용 모바일 앱) + 풀스택 웹(관리자 대시보드) 적합.

### "영구 무료/평생 유효" QR코드 생성기 (인쇄물 특화)
- **설명**: 이력서·청첩장·명함·배너 등 재인쇄 불가능한 인쇄물용 QR코드를 위해, 스캔 추적 등 고급 기능 없이 "코드가 절대 만료되지 않는다"를 핵심 가치로 내세우는 경량/정적 QR 생성기.
- **근거 회사**: Qrfy (QR코드 생성·추적 SaaS, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: "무료 QR코드"라고 광고하지만 7일 후 코드 비활성화 → 유료전환 강요 패턴이 Trustpilot·PissedConsumer·EZQR 등 복수의 독립 출처에서 반복 확인됨. 이력서/청첩장처럼 재인쇄 불가능한 인쇄물에 QR을 넣은 사용자들의 강한 반발이 명확한 신호. https://www.trustpilot.com/review/qrfy.com , https://www.pissedconsumer.com/qrfy/RT-F.html , https://ez-qr.com/blog/qr-code-generator-hidden-costs-2026 (확인일 2026-07-02)
- **인디해커 스킬셋 적합도 메모**: 풀스택 웹(정적 QR 생성, 서버 의존 최소화)으로 가장 가벼운 구현 가능 — MVP 범위 작음.

### VoIP 콜 분석/리포팅 레이어 (멀티 프로바이더 API 연동)
- **설명**: 저가 VoIP 툴들의 얕은 네이티브 분석을 보완해, 여러 VoIP 프로바이더 API에 연동해 세일즈팀에 필요한 콜 분석·리포팅·CRM 연동을 제공하는 별도 SaaS 레이어.
- **근거 회사**: Krispcall (클라우드 전화 VoIP SaaS, LATEST ROUND=Bootstrapped)
- **왜 겹치는데 안 챙기는지**: G2 리뷰 데이터셋에서 "제한적 Analytics", "Missing Features"(20회 언급)가 반복적 불만으로 확인됨 — CRM 연동이 핵심 니즈인 세일즈팀에게 중요한 갭. https://www.g2.com/products/krispcall/reviews (확인일 2026-07-02). ⚠️ 참고: r/VOIP가 KrispCall을 가짜리뷰 의혹으로 블랙리스트 처리한 이력이 있어(2026-07-02 확인), KrispCall 자체에 대한 판단은 신중해야 하나 이 인접 틈새 후보는 "VoIP 업계 전반의 분석 기능 부족"이라는 더 넓은 패턴에 근거함.
- **인디해커 스킬셋 적합도 메모**: 풀스택 웹(멀티 API 연동 대시보드) 위주, LLM에이전트로 콜 인사이트 자동요약 추가 가능.

**duckdb는 근거 부족으로 후보 미등록**: MotherDuck의 "Data Teams" 포지셔닝이 1인 인디해커/솔로 애널리스트에게 과대스펙일 가능성을 검토했으나, 직접적 사용자 불만 인용을 확보하지 못해(Reddit 검색 결과 0건) 등록 보류. raw/method-e/duckdb.md 참고.

## Stage 1 Triage 통과 후보

### 1단계 — 기계적 사전컷 (row-level, Growth% 기준 카테고리당 상위 3개)

이 사전컷은 Key Indicator 조회(다음 단계) 전 물량을 줄이기 위한 순수 기계적 필터다 — Pass B(기회탐색) 행에서만 추출, Pass A는 회피 참고용이므로 후보 풀에서 제외. 카테고리당 Growth% 내림차순 상위 3개. 동률 시 Volume이 낮은 쪽 우선.

| 카테고리 | 순위 | 이름 | Volume | Growth | Type |
|---|---|---|---|---|---|
| Business | 1 | Business sustainability platform | 0-100 | +5000% | non-brand |
| Business | 2 | Esg advertising | 40 | +4400% | non-brand |
| Business | 3 | Performance UGC | 10 | +4300% | non-brand |
| Technology | 1 | Arenti baby monitor | 0-100 | +6500% | non-brand |
| Technology | 2 | Business sustainability platform | 0-100 | +5000% | non-brand |
| Technology | 3 | Health record platform | 0-100 | +4700% | non-brand |
| Beauty | 1 | Pistachio body butter | 390 | +6100% | non-brand |
| Beauty | 2 | Negative ion brush | 110 | +5500% | non-brand |
| Beauty | 3 | Birch toner | 110 | +4300% | non-brand |
| Health & Wellness | 1 | Health record platform | 0-100 | +4700% | non-brand |
| Health & Wellness | 2 | Hidden elixir | 10 | +4500% | non-brand |
| Health & Wellness | 3 | Breastfeeding tech | 10 | +4400% | non-brand |
| Home | 1 | Arenti baby monitor | 0-100 | +6500% | non-brand |
| Home | 2 | Filtered showerhead | 20 | +4000% | non-brand |
| Home | 3 | Water Chiller For Cold Plunge | 480 | +3600% | non-brand |
| Entertainment | 1 | Ai novel writing | 480 | +5300% | non-brand |
| Entertainment | 2 | Video game monetization | 50 | +4900% | non-brand |
| Entertainment | 3 | Content creation studio | 480 | +4800% | non-brand |
| Fashion | 1 | Boho tribal braids | 590 | +5600% | non-brand |
| Fashion | 2 | Non tarnish bracelet | 880 | +4100% | non-brand |
| Fashion | 3 | Maximalist jewelry | 1.9K | +4000% | non-brand |
| Finance | 1 | Stasis euro | 90 | +6100% | non-brand |
| Finance | 2 | Embedded investment | 10 | +4900% | non-brand |
| Finance | 3 | Token gating | 140 | +4700% | non-brand |
| Food & Beverage | 1 | Crescent 9 seltzer | 480 | +5100% | non-brand |
| Food & Beverage | 2 | Healthy indulgence | 260 | +4200% | non-brand |
| Food & Beverage | 3 | True oysters | 90 | +3900% | non-brand |
| Industry | 1 | Thca roll | 0-100 | +6800% | non-brand |
| Industry | 2 | Business sustainability platform | 0-100 | +5000% | non-brand |
| Industry | 3 | Construction job costing software | 50 | +4800% | non-brand |
| Lifestyle & Culture | 1 | Beef heart supplement | 140 | +5000% | non-brand |
| Lifestyle & Culture | 2 | Cohort based courses | 170 | +4700% | non-brand |
| Lifestyle & Culture | 3 | Counter misinformation | 20 | +4400% | non-brand |
| Retail | 1 | Public bookcase | 210 | +4000% | non-brand |
| Retail | 2 | B2B BNPL | 320 | +3600% | non-brand |
| Retail | 3 | Martech saas | 90 | +3400% | non-brand |
| Productivity | 1 | Design collaboration tool | 210 | +5000% | non-brand |
| Productivity | 2 | Construction job costing software | 50 | +4800% | non-brand |
| Productivity | 3 | Cohort based courses | 170 | +4700% | non-brand |
| Supply Chain & Logistics | 1 | Global capability center | 8.1K | +7000% | non-brand |
| Supply Chain & Logistics | 2 | Enterprise Knowledge Graph | 480 | +6100% | non-brand |
| Supply Chain & Logistics | 3 | Carbon accounting software | 1K | +5100% | non-brand |
| Marketing | 1 | Personalization AI | 590 | +5200% | non-brand |
| Marketing | 2 | Video game monetization | 50 | +4900% | non-brand |
| Marketing | 3 | Ai keyword research | 210 | +4800% | non-brand |
| Cybersecurity | 1 | Automated incident response | 480 | +6400% | non-brand |
| Cybersecurity | 2 | kubescape | 1.9K | +6400% | non-brand |
| Cybersecurity | 3 | Data clean rooms | 1.9K | +4900% | non-brand |
| Human Resources | 1 | Global capability center | 8.1K | +7000% | non-brand |
| Human Resources | 2 | Fractional cto | 4.4K | +6300% | non-brand |
| Human Resources | 3 | Ai interview practice | 5.4K | +6200% | non-brand |
| Legal | 1 | Ai legal research | 1.3K | +7300% | non-brand |
| Legal | 2 | Whisper transcription | 18.1K | +5800% | non-brand |
| Legal | 3 | Thcp vape | 17K | +5600% | non-brand |
| Real Estate | 1 | Interior AI | 27.1K | +4600% | non-brand |
| Real Estate | 2 | Corporate metaverse | 10 | +3300% | non-brand |
| Real Estate | 3 | Ai mapping | 5.4K | +1900% | non-brand |
| Workplace | 1 | Social wellness club | 1K | +7000% | non-brand |
| Workplace | 2 | AI Recruitment Tools | 2.4K | +5800% | non-brand |
| Workplace | 3 | Digital nomad insurance | 590 | +5000% | non-brand |

**부족 카테고리**: 없음. 20개 카테고리 전부 Pass B 행이 3개 이상 존재(Real Estate도 총 20행 보유, 상위 3개 추출에 지장 없음). 총 60개(20카테고리 × 3) 전량 추출.

**동률 처리 메모**: Cybersecurity 1~2위(Automated incident response, kubescape 둘 다 +6400%)는 Volume이 더 낮은 Automated incident response(480)를 1위로, kubescape(1.9K)를 2위로 배치.

**Method E 후보 (자동 이월)**: candidates.md의 "## Method E 후보" 섹션에 등록된 10개 인접 틈새 후보는 이미 정성적 청중검증을 거쳤으므로, 이 ET 기반 Key Indicator 사전컷과 무관하게 자동으로 다음 단계(Key Indicator 조회 대상에서는 제외하되 Method D 킬러게이트에는 직행)로 이월한다.

### 2단계 — Key Indicator 조회 결과 (배치A)

담당 18개 후보(Business·Technology·Beauty·Health & Wellness·Home·Entertainment·Fashion 카테고리에서 발췌, 각 토픽 상세페이지 Key Indicators 블록을 스크린샷으로 확인). 기계적 컷 기준: Forecast=Declining → KILL, (Sentiment=Negative 그리고 Volatility=High) → KILL, Growth=Peaked → KILL. 그 외 SURVIVE.

| 토픽 | 카테고리 | Growth | Speed | Seasonality | Volatility | Sentiment | Forecast | 판정 |
|---|---|---|---|---|---|---|---|---|
| Business sustainability platform | Business | Regular | Exponential | Low | High | Positive | Stationary | SURVIVE |
| Esg advertising | Business | Regular | Exponential | Low | High | Positive | Declining | KILL(Forecast=Declining) |
| Performance UGC | Business | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Arenti baby monitor | Technology | Regular | Constant | Low | Average | Neutral | Stationary | SURVIVE |
| Health record platform | Technology | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Pistachio body butter | Beauty | Regular | Constant | Low | High | Positive | Growing | SURVIVE |
| Negative ion brush | Beauty | Regular | Constant | Low | High | Positive | Stationary | SURVIVE |
| Birch toner | Beauty | Regular | Constant | Low | High | Positive | Growing | SURVIVE |
| Hidden elixir | Health & Wellness | Regular | Exponential | Low | High | Neutral | Stationary | SURVIVE |
| Breastfeeding tech | Health & Wellness | Regular | Exponential | Low | High | Positive | Stationary | SURVIVE |
| Filtered showerhead | Home | Regular | Exponential | Low | High | Positive | Stationary | SURVIVE |
| Water Chiller For Cold Plunge | Home | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Ai novel writing | Entertainment | Regular | Exponential | Low | Average | Positive | Growing | SURVIVE |
| Video game monetization | Entertainment | Regular | Exponential | Low | High | Negative | Stationary | KILL(Sentiment=Negative+Volatility=High) |
| Content creation studio | Entertainment | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Boho tribal braids | Fashion | Regular | Constant | Low | High | Positive | Stationary | SURVIVE |
| Non tarnish bracelet | Fashion | Regular | Constant | Low | High | Positive | Growing | SURVIVE |
| Maximalist jewelry | Fashion | Regular | Constant | Low | High | Positive | Growing | SURVIVE |

**결과 요약**: 18개 중 SURVIVE 16개, KILL 2개(Esg advertising — Forecast=Declining; Video game monetization — Sentiment=Negative 그리고 Volatility=High 동시 충족), 접근실패 0건. 모든 판정은 raw 스크린샷(`sessions/2026-07-02-indiehacker-blank-slate/raw/et/stage1-*.png`)으로 백업됨.

**슬러그 주의사항**: Arenti baby monitor(`arenti-baby-monitor-DwZhfXtd`), Pistachio body butter(`pistachio-body-butter-yBzYbnvS`), Maximalist jewelry(`maximalist-jewelry-Gxx4tmrE`)는 원 Pass B raw 파일에서 정규식이 대문자 접미사를 잘라내 트레일링 하이픈으로 잘못 기록되어 있었음 — 원본 raw 파일(technology-passB.md, beauty-passB.md, fashion-passB.md)의 링크 텍스트에서 전체 슬러그를 재확인해 접근함.

### 2단계 — Key Indicator 조회 결과 (배치B)

담당 17개 후보(Finance·Food & Beverage·Industry·Lifestyle & Culture·Retail·Productivity·Supply Chain & Logistics 카테고리에서 발췌, 각 토픽 상세페이지 Key Indicators 블록을 스크린샷으로 확인). 기계적 컷 기준: Forecast=Declining → KILL, (Sentiment=Negative 그리고 Volatility=High) → KILL, Growth=Peaked → KILL. 그 외 SURVIVE.

| 토픽 | 카테고리 | Growth | Speed | Seasonality | Volatility | Sentiment | Forecast | 판정 |
|---|---|---|---|---|---|---|---|---|
| Stasis euro | Finance | Regular | Exponential | Low | High | Neutral | Growing | SURVIVE |
| Embedded investment | Finance | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Token gating | Finance | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| True oysters | Food & Beverage | Regular | Exponential | Medium | High | Neutral | Declining | KILL(Forecast=Declining) |
| Healthy indulgence | Food & Beverage | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Crescent 9 seltzer | Food & Beverage | Regular | Constant | Low | Average | Positive | Stationary | SURVIVE |
| Thca roll | Industry | Regular | Constant | Low | High | Positive | Stationary | SURVIVE |
| Construction job costing software | Industry | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Counter misinformation | Lifestyle & Culture | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Beef heart supplement | Lifestyle & Culture | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Cohort based courses | Lifestyle & Culture | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Martech saas | Retail | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Public bookcase | Retail | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| B2B BNPL | Retail | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Design collaboration tool | Productivity | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Enterprise Knowledge Graph | Supply Chain & Logistics | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Global capability center | Supply Chain & Logistics | Regular | Constant | Low | High | Positive | Growing | SURVIVE |

**결과 요약**: 17개 중 SURVIVE 16개, KILL 1개(True oysters — Forecast=Declining), 접근실패 0건. 모든 판정은 raw 스크린샷(`sessions/2026-07-02-indiehacker-blank-slate/raw/et/stage1-*.png`)으로 백업됨.

**URL 패턴 정정 기록**: 배치B 착수 시 `{slug}-regular-topics-by-lowest-search-volume`(slug 그대로, 예: finance-topics-regular-...)로 접근 시 404. 배치2 Stage 0 기록의 실제 패턴은 `{base}-regular-topics-by-lowest-search-volume`(base=슬러그에서 "-topics" 제거)이며 이 패턴으로 재수정 후 전부 정상 접근. 뷰포트를 1400×1600으로 확장해 fullPage 스크린샷 1장으로 Key Indicators 6개 항목을 모두 캡처하는 방식을 사용(배치A는 여러 장 방식).

### 2단계 — Key Indicator 조회 결과 (배치C)

담당 17개 후보(Supply Chain & Logistics·Marketing·Cybersecurity·Human Resources·Legal·Real Estate·Workplace 카테고리에서 발췌, 각 토픽 상세페이지 Key Indicators 블록을 스크린샷으로 확인). 기계적 컷 기준: Forecast=Declining → KILL, (Sentiment=Negative 그리고 Volatility=High) → KILL, Growth=Peaked → KILL. 그 외 SURVIVE.

| 토픽 | 카테고리 | Growth | Speed | Seasonality | Volatility | Sentiment | Forecast | 판정 |
|---|---|---|---|---|---|---|---|---|
| Carbon accounting software | Supply Chain & Logistics | Regular | Exponential | Low | High | Positive | Declining | KILL(Forecast=Declining) |
| Personalization AI | Marketing | Regular | Exponential | Low | High | Positive | Declining | KILL(Forecast=Declining) |
| Ai keyword research | Marketing | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Automated incident response | Cybersecurity | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| kubescape | Cybersecurity | Regular | Exponential | Low | High | Positive | Declining | KILL(Forecast=Declining) |
| Data clean rooms | Cybersecurity | Regular | Exponential | Low | High | Positive | Declining | KILL(Forecast=Declining) |
| Fractional cto | Human Resources | Regular | Exponential | Low | Average | Positive | Declining | KILL(Forecast=Declining) |
| Ai interview practice | Human Resources | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Ai legal research | Legal | Regular | Exponential | Low | High | Positive | Declining | KILL(Forecast=Declining) |
| Whisper transcription | Legal | Regular | Exponential | Low | High | Positive | Stationary | SURVIVE |
| Thcp vape | Legal | Regular | Stationary | Low | Average | Negative | Growing | SURVIVE(Sentiment=Negative지만 Volatility=Average — KILL조건은 Negative+High 동시충족 필요, 미충족) |
| Interior AI | Real Estate | Regular | Exponential | Low | High | Positive | Declining | KILL(Forecast=Declining) |
| Corporate metaverse | Real Estate | Regular | Exponential | Low | High | Neutral | Growing | SURVIVE |
| Ai mapping | Real Estate | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| Social wellness club | Workplace | Regular | Exponential | Low | High | Positive | Growing | SURVIVE |
| AI Recruitment Tools | Workplace | Regular | Exponential | Low | High | Neutral | Stationary | SURVIVE |
| Digital nomad insurance | Workplace | Regular | Exponential | Low | High | Positive | Stationary | SURVIVE |

**결과 요약**: 17개 중 SURVIVE 10개, KILL 7개(전부 Forecast=Declining: Carbon accounting software, Personalization AI, kubescape, Data clean rooms, Fractional cto, Ai legal research, Interior AI), 접근실패 0건. 모든 판정은 raw 스크린샷(`sessions/2026-07-02-indiehacker-blank-slate/raw/et/stage1-*.png`)으로 백업됨.

**슬러그 해시 주의사항**: 다음 5개 토픽은 직접 슬러그 URL 추측이 404("This Page Does Not Exist")로 실패해, 해당 카테고리 목록 페이지(`{base}-regular-topics-by-lowest-search-volume?brands=false`) 스냅샷에서 실제 링크의 해시 접미사를 확인 후 재접근함: Ai interview practice(`ai-interview-practice-2S8vwxvv`), Ai legal research(`ai-legal-research-oHrLfhFF`), Whisper transcription(`whisper-transcription-oMMzWczA`), Ai mapping(`ai-mapping-wtcst5jF`), Social wellness club(`social-wellness-club-AC99rpZn`). 그 외 12개는 slug 그대로(`{slugified-name}`) 직접 접근 성공.

### Stage 1 최종 결과 요약 (배치A+B+C 전체 합산)

**참고(60→52 전환 사유)**: 1단계 기계적 사전컷은 20개 카테고리 × 상위 3개 = 60행이었으나, 일부 토픽명이 여러 카테고리에 동시 등장해(예: "Business sustainability platform"이 Business·Technology·Industry 3곳에, "Global capability center"가 Supply Chain & Logistics·Human Resources 2곳에 등 총 8건 중복) 고유 토픽 기준으로는 52개였다. Key Indicator 조회(배치A/B/C)는 이 52개 고유 토픽 기준으로 배분됐다(18+17+17=52) — 조회 누락이 아니라 중복 제거에 의한 정상적인 개수 차이다.

| 구분 | 배치A(18) | 배치B(17) | 배치C(17) | 합계(52) |
|---|---|---|---|---|
| SURVIVE | 16 | 16 | 10 | **42** |
| KILL | 2 | 1 | 7 | **10** |
| 접근실패 | 0 | 0 | 0 | **0** |

**KILL 사유별 집계 (총 10건)**:
- Forecast=Declining: 9건 — Esg advertising(배치A), True oysters(배치B), Carbon accounting software·Personalization AI·kubescape·Data clean rooms·Fractional cto·Ai legal research·Interior AI(배치C)
- Sentiment=Negative 그리고 Volatility=High 동시충족: 1건 — Video game monetization(배치A)
- Growth=Peaked 재분류: 0건

**Method D 킬러게이트로 넘어갈 최종 후보 총수**: ET Stage 1 SURVIVE 42개 + Method E 자동이월 10개 = **52개**.

## Method D 킬게이트 결과

### 배치D1 (18개 담당)

| 토픽 | 판정 | 경쟁사/빅테크 근거 | 다른 각도 검토 | 출처 |
|---|---|---|---|---|
| Business sustainability platform | **KILL** (엔터프라이즈 각도) | Plan A $10M Series A(2021)→$27M 추가, 고객 BMW/Deutsche Bank/Visa 1,500+; Microsoft Cloud for Sustainability·SAP Sustainability Control Tower가 동일 기능 ERP/클라우드 번들 | SMB·1인기업 대상 경량 트래킹, 특정 버티컬(소상공인 탄소발자국 계산기)은 $10M+ 경쟁사·빅테크 번들 미확인 | techcrunch.com/2021/11/30, esgtoday.com, microsoft.com/sustainability, sap.com/products/sustainability |
| Performance UGC | PASS | brkfst.io/SideShift/Trend.io/Billo 등 다수 플레이어이나 $10M+ 펀딩 근거 미확보 | 해당없음(킬 아님) | brkfst.io, sideshift.app, cohley.com |
| Arenti baby monitor | **KILL** (하드웨어 모니터 각도) | Nanit 총펀딩 $125M, Owlet 상장사 — 하드웨어 베이비모니터 전체 세그먼트 장악 | 여러 브랜드를 통합하는 소프트웨어 전용 수면코칭/육아인사이트 레이어는 $10M+ 경쟁사 미확인 | tracxn.com/nanit, mobihealthnews.com |
| Health record platform | **KILL** (범용 소비자 PHR 통합 각도) | Apple Health Records가 Epic MyChart와 연동해 무료로 EMR 통합 제공(Johns Hopkins 400,000+ 이용); Almanac Health $10M·Avo $10M(임상워크플로우 인접) | 특정 서브세그먼트(만성질환 보호자 공유 대시보드 등)는 Apple/Epic 범용기능이 커버 못하는 워크플로우 존재, 자동 킬 아님 | computerworld.com, tracxn.com/personal-health-records |
| Pistachio body butter | PASS | Sol de Janeiro는 종합브랜드 SKU일 뿐, 이 좁은 향 니치 전담 $10M+ 스타트업 미확인 | 해당없음 | freeyourself.com |
| Negative ion brush | PASS | 시장이 대형 가전브랜드(GHD·Braun 등) 중심, VC펀딩 스타트업 경쟁사 미확인 | 해당없음 | datainsightsmarket.com |
| Birch toner | PASS | "birch toner" 전담 브랜드/펀딩 미확인 | 해당없음 | growthlist.co |
| Hidden elixir | PASS | 동일명 소규모 브랜드(hiddenelixir.com) 존재하나 펀딩정보 없음, $10M+ 경쟁사 미확인 | 해당없음 | hiddenelixir.com |
| Breastfeeding tech | **PARTIAL** | Willow(웨어러블 유축기) 총펀딩 $282M — 하드웨어 유축기 슬라이스는 장악 | 소프트웨어 전용(수유트래킹/코칭 앱) 각도는 $10M+ 경쟁사 미확인, Stage2서 이 각도로 좁혀 진행 권장 | (Tracxn 기반 요약 인용) |
| Filtered showerhead | PASS (경계) | 직접경쟁 Jolie/Filterbaby는 부트스트랩(VC펀딩 아님); Mitte $10.6M은 카테고리 다름(식수정수기) | 해당없음(킬 아님), 단 Jolie의 강력한 브랜드장악력은 Stage2 리스크로 별도 반영 | beautyindependent.com |
| Water Chiller For Cold Plunge | PASS | Morozko/Renu/Plunge 등 프리미엄 브랜드 다수이나 구체적 $10M+ VC펀딩 미확인; SnowCap $1.84M은 임계값 미달 | 해당없음 | (검색결과 기반 요약) |
| Ai novel writing | PASS | Sudowrite $3M(엔젤, VC아님), NovelAI 비공개; 빅테크(Gemini/ChatGPT)도 전용 장편소설 제품 로드맵 미확인 | 해당없음 | techcrunch.com/2021/11/19 |
| Content creation studio | **KILL** (범용 올인원 각도) | Creao AI $10M(누적$25M)·Cheehoo $10M·Runway $315M; Google Gemini가 Canva/CapCut 통합+Adobe "coming soon"으로 "one-stop creative studio" 로드맵 명시, CapCut 자체도 올인원 전환 중 | 특정 버티컬 전용 콘텐츠 스튜디오는 개별 확인 안 됨, 범용 각도만 킬 | businesswire.com, techcrunch.com/2025/04/28, aixploria.com |
| Boho tribal braids | PASS | Rebundle $1.4M(임계값 미달), 기타 브랜드 펀딩정보 없음 | 해당없음 | shoppeblack.us |
| Non tarnish bracelet | PASS | "non-tarnish" 특화 브랜드의 $10M+ 펀딩 미확인(Automic Gold $6M은 다른 니치) | 해당없음 | seedtable.com |
| Maximalist jewelry | PASS (인접주의) | "맥시멀리스트" 정확 겨냥 $10M+ 경쟁사 없음; Iconery $10M(개인화 네임플레이트, 인접스타일)은 다른 포지셔닝 | 해당없음(킬 아님), Stage2서 Iconery와 포지셔닝 차별화 재확인 | (검색결과 기반 요약) |
| Stasis euro | **KILL** | 토픽명 자체가 기존 사업자 STASIS(2018~, 55억유로+ 거래)의 제품명; 동일카테고리 Velocity $10M 프리시드도 존재; Circle/SocGen 등 대형 규제사업자 이미 시장 채움 | 유로스테이블코인 발행 자체가 아닌 다른 각도(통합지갑 등)는 규제라이선스 불필요하나 스킬셋 적합성 미확인 — "직접발행" 각도만 킬 | bitstamp.net, thefintechtimes.com |
| Embedded investment | **PARTIAL** | "임베디드 파이낸스" 대분류는 Parafin $100M 등으로 붐빔; 단 "투자상품 임베딩"이라는 좁은 서브카테고리의 직접 경쟁사는 미확정(Alpaca/DriveWealth류 확인 누락) | Stage2에서 브로커리지-as-a-service 펀딩 재확인 필요(갭 기록) | fintechfutures.com |

**배치D1 집계(18개 전수)**: PASS 11개(Performance UGC, Pistachio body butter, Negative ion brush, Birch toner, Hidden elixir, Filtered showerhead, Water Chiller For Cold Plunge, Ai novel writing, Boho tribal braids, Non tarnish bracelet, Maximalist jewelry) / PARTIAL 2개(Breastfeeding tech, Embedded investment) / KILL 5개(Business sustainability platform, Arenti baby monitor, Health record platform, Content creation studio, Stasis euro) = 18개.

### 배치D2 (17개 담당)

| 토픽 | 판정 | 경쟁사/빅테크 근거 | 다른 각도 검토 | 출처 |
|---|---|---|---|---|
| Token gating | **PASS** | $10M+ 펀딩 경쟁사 미확인, 빅테크 로드맵 겹침 미확인 | 해당 없음(PASS) | formo.so, medium.com/mintgate |
| Healthy indulgence | **PASS** | 섹터 25개 펀딩사 총 $74.9M(평균 ~$3M), 단일 $10M+ 경쟁사 미확인. Like Air는 매출 $10M 근접이지 펀딩 아님 | 해당 없음(PASS) | bakeryandsnacks.com, tracxn.com |
| Crescent 9 seltzer | **KILL** | Cann $27M Series A가 "THC 인퓨즈드 셀처 브랜드" 각도 전체를 이미 커버(전국 유통) | THC 음료 소매점용 B2B 재고/주문 툴 또는 소비자용 THC음료 비교/평점 앱은 Cann의 제조·유통 사업범위 밖 — 카브아웃 가능성 있으나 별도 검증 필요 | prnewswire.com, businesswire.com |
| Thca roll | **PASS** | $10M+ 펀딩 경쟁사 미확인(브랜드 다수이나 전부 소규모/부트스트랩 추정) | 해당 없음(PASS) | secretnature.com, growthlist.co |
| Construction job costing software | **KILL** | Trayd $10M Series A(specialty trade contractor 잡코스팅/노무비 추적, 정확히 일치)+ Miter $23M Series B | 1~3인 초소형 계약자용 극단순 DIY 툴은 이론상 다르나 Knowify·Tradify·Foundation이 이미 촘촘히 커버해 카브아웃 여지 좁음 | news.crunchbase.com, knowify.com |
| Counter misinformation | **KILL** | Blackbird.AI $10M Series A + ActiveFence $100M + Primer $168M(전부 엔터프라이즈 브랜드리스크 각도) | 개인 소비자용 팩트체크 확장 또는 로컬 커뮤니티 모더레이션 보조 툴은 이들의 B2B 엔터프라이즈 세일즈 모션 밖 — 카브아웃 가능성, 별도 검증 필요 | techcrunch.com, news.crunchbase.com |
| Beef heart supplement | **PASS** | $10M+ 펀딩 경쟁사 미확인(업계 전체 DTC 부트스트랩 성격) | 해당 없음(PASS) | heartandsoil.co |
| Cohort based courses | **KILL** | Maven $20-30M(a16z 등)이 "코호트 코스 제작·판매 플랫폼" 각도 전체를 커버 | 특정 버티컬 자격증 코스 특화 툴이나 완주율 향상 보조기능(과제채점·스터디매칭)은 Maven이 얕게만 지원 — 카브아웃 가능성, 별도 검증 필요 | techcrunch.com, clay.com |
| Public bookcase | **PASS** | 시장 자체가 비영리(501c3) 성격 — VC 펀딩 경쟁사 개념 미적용 | 해당 없음(PASS) | littlefreelibrary.org, wikipedia.org |
| B2B BNPL | **KILL** | Tranch $100M(부채+지분)이 "B2B 인보이스 BNPL" 각도 전체 커버 | 좁은 버티컬 카브아웃 이론상 가능하나 신용인수·자본조달 필요한 핀테크 구조상 1인 인디해커 실행 자체가 부적합 | dealroom.co, parafin.com |
| Martech saas | **PASS(플래그)** | 섹터가 9,460개 펀딩사/$103B로 과광범위 — "제품 각도" 단위가 아니라 산업 전체 카테고리라 킬게이트 적용 자체가 무의미 | 해당 없음 — Stage2 전 구체적 서브니치로 협소화 필요 | tracxn.com, martechcube.com |
| Design collaboration tool | **KILL** | Framer $100M+ + Figma(빅테크급 지배적 사업자) + Miro·Lucid가 범용 디자인협업 각도 포화 | 특정 버티컬 협업(CAD 인접) 또는 비-디자이너팀 async 피드백 경량 툴은 카브아웃 가능성, 별도 검증 필요 | news.crunchbase.com, uxpin.com |
| Enterprise Knowledge Graph | **KILL** | Stardog $32.5M(직접 경쟁) + Glean $765M(인접 엔터프라이즈 지식검색) | 버티컬 특화(규제산업 컴플라이언스) 또는 1인/소규모팀용 경량 개인 KG 툴은 카브아웃 가능성, 별도 검증 필요 | tracxn.com, stardog.com |
| Global capability center | **PASS(플래그)** | GCC는 컨설팅/BPO 시장(Sonata·HCLTech·Deloitte 등 기존 대형 IT서비스사 중심)이라 VC펀딩 스타트업 카테고리 자체가 아님 — $10M+ 경쟁사 미확인 | 해당 없음 — 제품각도 자체가 불명확, Stage2 전 구체화 필요(예: GCC 셋업 체크리스트 SaaS 등) | sonata-software.com, deloitte.com |
| Ai keyword research | **KILL** | Profound $23.5M + Scrunch AI $19M이 "AI검색엔진(ChatGPT/Perplexity) 가시성·프롬프트 키워드 리서치" 각도 커버 | 비영어권/로컬 소상공인 대상 AI키워드리서치는 카브아웃 가능성 있으나, 토픽 정의(전통 SEO vs AI검색) 자체가 모호 — Stage2에서 명확화 필요 | morningstar.com(무관 대조군) |
| Automated incident response | **KILL** | Resolve AI $125M + Traversal $48M(경쟁사펀딩) **그리고** AWS/Google Cloud/Microsoft 네이티브 인시던트대응 기능(빅테크로드맵) — 이중 킬조건 충족 | SMB 대상 초경량 툴은 이론상 카브아웃이나 빅테크 네이티브 기능의 전티어 확산 추세로 지속가능성 낮음 | resolve.ai, aws.amazon.com, cloud.google.com |
| Ai interview practice | **PASS** | 최대 확인 펀딩(Final Round AI $6.88M seed)이 $10M 미만 — 킬조건 미충족(단, PASS-경계 성격, 경쟁 자체는 존재) | 해당 없음(PASS) | thesaasnews.com, tracxn.com |

**배치D2 집계(17개 전수)**: PASS 6개(Token gating, Healthy indulgence, Thca roll, Beef heart supplement, Public bookcase, Ai interview practice) / PASS-플래그 2개(Martech saas, Global capability center — 카테고리 과광범위/제품각도 불명확, Stage2 전 협소화 필요) / KILL 9개(Crescent 9 seltzer, Construction job costing software, Counter misinformation, Cohort based courses, B2B BNPL, Design collaboration tool, Enterprise Knowledge Graph, Ai keyword research, Automated incident response) / PARTIAL 0개 = 17개.

### 배치D3 (17개 담당 — ET 잔여 7 + Method E 10, 세션 마지막 배치)

| 토픽/틈새 | 판정 | 경쟁사/빅테크 근거 | 다른 각도 검토 | 출처 |
|---|---|---|---|---|
| Whisper transcription | **KILL** | Wispr Flow $81M + Otter.ai ~$70M(경쟁사펀딩) **그리고** Microsoft "Fluid Dictation"(Windows 2026-06 업데이트, Copilot+ PC 온디바이스 딕테이션 번들) + MAI-Transcribe-1(빅테크로드맵) — 이중 킬조건 충족 | 일반 딕테이션/회의전사는 완전히 막힘. 특정 전문분야(의료·법률 도메인 전사) 또는 Fluid Dictation 미지원 소수언어는 미검증 카브아웃 후보 | techcrunch.com/2025/11/20, windowsnews.ai, venturebeat.com |
| Thcp vape | **PASS** | Nalu Bio $12M은 합성 칸나비노이드(다른 니치), THCP 전담 브랜드의 $10M+ 펀딩 미확인 | 해당 없음(PASS) | forbes.com/2026/03/13 |
| Corporate metaverse | **KILL** | Microsoft Mesh가 Teams Essentials·대부분 M365 티어에 이미 GA로 무료 번들(빅테크로드맵) — 3D 회의·아바타 기능 무상 제공. Meta는 오히려 Horizon Workrooms 종료(2026-02-16)로 시장 자체 냉각 | 회의/협업 각도는 Microsoft Mesh가 커버. 이벤트·제품런칭·채용박람회용 가상공간 각도는 Mesh의 회의중심 포지셔닝과 다르나 VC자금 이탈 추세 고려 시 매력도 낮음 — 별도 검증 필요 | computerworld.com, techbuzz.ai, news.crunchbase.com |
| Ai mapping | **PASS** | Maket $3.4M CAD, CubiCasa ~$1.7-2M(부동산 AI평면도, 임계값 미달). Emesent $15M+$10M은 광산업 드론매핑으로 각도 불일치 | 해당 없음(PASS) | betakit.com |
| Social wellness club | **KILL** | Bathhouse $35M(런레이트 ~$120M) + Othership 총펀딩 $20.6M — 도시형 소셜사우나/콘트라스트테라피 클럽 각도 전체를 주요 도시에서 이미 공격적 확장 중 | 이들은 전부 자체매장 운영 모델 — 예약/멤버십 SaaS 또는 미진출 중소도시 라이선스 모델은 카브아웃 가능성이나 스킬셋 적합도 낮음, 별도 검증 필요 | beautyindependent.com, healthclubmanagement.co.uk |
| AI Recruitment Tools | **KILL** | Mercor $350M($10B밸류) + Juicebox $36M + Alex $20M + Jack&Jill $20M — AI 후보소싱/매칭 각도 전체 장악, 섹터 2025년 11개월 $208M+ 유입 | Mercor·Juicebox·Alex는 전부 **기술직(엔지니어) 채용** 특화 — 블루칼라·의료직 등 비기술직 버티컬은 이들 사업범위 밖, 카브아웃 가능성 별도 검증 필요 | cnbc.com/2025/10/27, news.crunchbase.com |
| Digital nomad insurance | **KILL** | SafetyWing 총펀딩 $47.1M(Series B $35M 2022 Kinnevik 등) — 디지털노마드용 글로벌 의료보험 각도 장악, 2017년 창업으로 시장 성숙 | SafetyWing은 범용 글로벌 커버리지 — 특정 국가/비자 특화 브로커리지는 카브아웃 가능성이나 보험업 라이선스·자본요건상 1인 인디해커 실행 부적합 가능성 높음 | lifeinsuranceinternational.com, tracxn.com |
| 시뮬레이터→실물 전환 디버깅 툴(wokwi) | **PASS** | Tinkercad(Autodesk 소유, VC펀딩 아님)·Proteus(Labcenter, 전통기업) — "시뮬레이션→실물 전환" 전용 $10M+ 스타트업 미확인 | 해당 없음(PASS) | betakit.com류 검색결과 |
| Etsy 세금/부기 SaaS(everbee) | **PASS** | Craftybase·Seller Ledger·A2X 등 $10M+ 펀딩 미확인. Intuit(QuickBooks Self-Employed for Etsy)는 범용 자영업자 도구 수준으로 "Etsy 특화 세금예측" 심층 기능 커버 여부 불확실 | 해당 없음(PASS, 단 Intuit 파트너십 깊이 갭 기록) | etsy.com/seller-handbook |
| 트래픽없는 AI테스트생성(Keploy) | **KILL** | Qodo(구 CodiumAI) 총펀딩 $51M(Seed $11M+Series A $40M) — "소스코드 정적분석 기반 테스트 생성"(트래픽 캡처 아님) 방식으로 정확히 이 각도와 100% 일치 | 범용 코드베이스 대상 Qodo — 특정 언어/프레임워크(임베디드 C 등) 특화는 카브아웃 가능성이나 명확한 차별화 아니라 전체 킬로 판정 | techcrunch.com/2024/09/30 |
| 센서 raw데이터 알림레이어(airgradient) | **PASS** | BreezoMeter(Google 인수 ~$250M)·Aclima($64M)는 자체 센서망+도시급 계약 기반 엔터프라이즈/정부 시장 — "오픈소스 AirGradient 등 DIY 하드웨어 보유 학교/소규모조직"이라는 좁은 세그먼트와 사업모델·고객군 불일치 | 해당 없음(PASS), 단 Google의 대기질 데이터 통합 확대 추세는 장기 리스크로 Stage2 재확인 권장 | (검색결과 기반 요약) |
| 비-미국 은행명세서 OCR(DocuClipper) | **KILL** | Affinda $22.9M(18개월 누적, $120M 밸류) + Mindee $14M+ — 둘 다 50개국+ 다국어 은행명세서 자동감지·처리를 이미 핵심기능으로 명시 | Affinda/Mindee는 "많은 국가를 범용 지원"하는 방식 — 특정 단일국가(예: 한국) 초정밀 특화는 이들의 범용 접근보다 정확도 우위 가능해 카브아웃 가능성, 별도 검증 필요 | capitalbrief.com, thesaasnews.com |
| 회계법인 시즌별 종량제 OCR(DocuClipper) | **PASS** | Juno $12M은 세금신고 자동화 자체(다른 제품범주)로 "OCR 종량제 가격모델" 각도와 불일치, $10M+ 펀딩 경쟁사 미확인 | 해당 없음(PASS), 단 Mindee의 기존 pay-as-you-go API가 유사 가격모델 이미 제공 — Stage2 차별화 재확인 필요 | news.crunchbase.com |
| 시끄러운환경 회의녹음 QA(Plaud ai) | **KILL** | Otter.ai ~$70M + Krisp(월10억분+ 처리 규모) + Sonix(노이즈강건성 99% 정확도 기 마케팅) — 회의전사 정확도개선을 핵심가치로 이미 삼음. 원 후보 자체가 근거약함(⚠️리뷰1건) 태그 있었음 | Otter/Krisp/Sonix는 전부 클라우드 SaaS — 프라이버시 민감조직(법무·의료)용 온디바이스/엣지 노이즈보정+전사 후처리는 이들 밖일 가능성, 스킬셋(엣지LLM서빙)과 부합해 카브아웃 후보로 유력, 별도 검증 필요 | pitchbook.com, krisp.ai |
| 필드근무자 위치관리(Controlio) | **PASS** | Hubstaff·AllGeo·Hellotracks·TeamTrace 등 $10M+ VC펀딩 미확인(부트스트랩/소규모 추정) | 해당 없음(PASS) | (검색결과 기반 요약) |
| 영구무료 QR생성기(Qrfy) | **PASS** | Uniqode $30.1M + Bitly $92.9M 존재하나, 이들의 핵심 수익모델(동적QR+스캔추적+유료만료)이 정확히 이 후보가 반대하는 지점 — 정적/영구무료/추적없음 각도는 이들이 잠식할 유인이 없는 각도, 기술적 구현비용도 매우 낮음 | 해당 없음(PASS), 단 대형경쟁사의 "무료 정적생성" 사이드기능 존재 여부는 Stage2 재확인 | uniqode.com, getlatka.com |
| VoIP콜분석레이어(Krispcall) | **PASS** | Avoca $125M은 "AI 자율응대" 다른 제품범주. Dialpad·RingCentral·Nextiva·Aircall은 각자 자사 플랫폼 내 분석기능뿐 — "멀티 프로바이더 통합 분석레이어"라는 정확한 각도의 $10M+ 경쟁사 미확인 | 해당 없음(PASS). Krispcall 자체의 r/VOIP 블랙리스트 평판이슈는 이미 별도 플래그됨 | goodmunity.com, respond.io |

**배치D3 집계(17개 전수)**: PASS 9개(Thcp vape, Ai mapping, 시뮬레이터→실물 전환 디버깅 툴, Etsy 세금/부기 SaaS, 센서 raw데이터 알림레이어, 회계법인 시즌별 종량제 OCR, 필드근무자 위치관리, 영구무료 QR생성기, VoIP콜분석레이어) / PARTIAL 0개 / KILL 8개(Whisper transcription, Corporate metaverse, Social wellness club, AI Recruitment Tools, Digital nomad insurance, 트래픽없는 AI테스트생성, 비-미국 은행명세서 OCR, 시끄러운환경 회의녹음 QA) = 17개.

### Method D 최종 결과 요약 (배치D1+D2+D3 전체 합산, 52개)

| 구분 | 배치D1(18) | 배치D2(17) | 배치D3(17) | 합계(52) |
|---|---|---|---|---|
| PASS | 11 | 6 | 9 | **26** |
| PASS-플래그(과광범위/각도불명확) | 0 | 2 | 0 | **2** |
| PARTIAL | 2 | 0 | 0 | **2** |
| KILL | 5 | 9 | 8 | **22** |

- PASS 26개 + PASS-플래그 2개 + PARTIAL 2개 = **Stage 2 Mid-dive로 이월할 최종 후보 30개**, KILL 22개는 제외.

**Stage 2로 이월할 최종 후보 30개 목록**:

배치D1 유래(13개): Performance UGC, Pistachio body butter, Negative ion brush, Birch toner, Hidden elixir, Filtered showerhead, Water Chiller For Cold Plunge, Ai novel writing, Boho tribal braids, Non tarnish bracelet, Maximalist jewelry, Breastfeeding tech(PARTIAL), Embedded investment(PARTIAL)

배치D2 유래(8개): Token gating, Healthy indulgence, Thca roll, Beef heart supplement, Public bookcase, Ai interview practice, Martech saas(플래그), Global capability center(플래그)

배치D3 유래(9개): Thcp vape, Ai mapping, 시뮬레이터→실물 전환 디버깅 툴(wokwi), Etsy 세금/부기 SaaS(everbee), 센서 raw데이터 알림레이어(airgradient), 회계법인 시즌별 종량제 OCR(DocuClipper), 필드근무자 위치관리(Controlio), 영구무료 QR생성기(Qrfy), VoIP콜분석레이어(Krispcall)

## Stage 2 Mid-dive + 상호역검증 결과

**공통 한계(전 배치 공통, 중요)**: 시장규모 데스크추정은 10개 전부 report-mill(SkyQuest, Mordor Intelligence, GrandView Research, Fortune Business Insights, VerifiedMarketReports, BusinessResearchInsights 등) 소스로만 확보됨. 규칙4 §4-2-6이 요구하는 Statista/IBISWorld/Census/업계협회 1차 소스는 WebSearch 툴로 접근 불가(페이월). 다수 report-mill이 근사 자릿수로 수렴하는 경우 참고치로 채택하되 신뢰도는 "부분확인" 상한으로 제한함(gaps.md 1차조사 필요 항목 기록).

### 배치1 (10개)

| 토픽 | 역검증 판정 | 오디언스 근거 | 시장규모 추정 | Channel Breakdown 요약 | 장기트렌드(15yr) | 경쟁사 1차 |
|---|---|---|---|---|---|---|
| Performance UGC | 부분확인 | 실제 UGC 에이전시 생태계 확인(Brighter Click·Savannah Sanchez팀·Minisocial 등, dataally.ai 2026); ET Related Topics Ugc creator +7400% 135K 등 대규모 클러스터 | UGC Platform Market $8~12.6B(2026, report-mill 수렴) — 1차 소스 미확보 | LinkedIn·TikTok·YouTube·Instagram·X·Facebook·Reddit·Pinterest 순 막대(LinkedIn 최장) | 15yr 그래프상 2024년 이전 완전 평탄, 2024년부터 급상승 — 최근 신생 트렌드(장기 반복 사이클 아님) | brkfst.io/SideShift/Trend.io/Billo/Cohley(Method D 기존 확인, $10M+ 펀딩 미확인) |
| Pistachio body butter | 부분확인 | Sol de Janeiro Bum Bum Cream 캐러멜-피스타치오 향 dupe 기사(Grazia Daily) — **단일 대형브랜드 SKU 종속 리스크**; ET 관련검색 1위가 "brazilian sol body butter pistachio and caramel +6900%"로 이를 재확인 | Body Butter Market $0.76~3.8B(2026, report-mill, 니치 세부수치 없음) | (채널 막대 확인, 스크린샷 저장) | 15yr 확인, 최근 급상승형 | Sol de Janeiro(대형 브랜드, SKU 하나가 트렌드 원천) — Method D PASS 유지하되 브랜드종속 리스크 상향 플래그 |
| Negative ion brush | 부분확인 | Amazon MiroPure 9,000+ 리뷰·4.5점 — 실구매 강한 증거; ET Ionic Thermal Brush +4700% 인접클러스터 | Hair Styling Tools(상위) $14~66B(2026, report-mill 편차 3배 이상, 세부니치 수치 없음) | (채널 막대 확인, 스크린샷 저장) | 15yr 확인 | GHD·Braun 등 대형가전, MiroPure/Wavytalk/BIO IONIC 등 다수 브랜드 |
| Birch toner | 부분확인 | Anua Birch Juice Moisturizing Toner가 r/skincare 등에서 "holy grail" 취급된다는 요약 확인(원문 스레드 미확보, gaps.md) — **Anua 단일 SKU 종속 리스크** | 한국 토너시장 $145M(2026, report-mill 단일) / K-beauty 전체 $11.9~129B(편차 10배+, 신뢰 낮음) | (채널 막대 확인, 스크린샷 저장) | 15yr 확인 | Anua(K-beauty 브랜드, 사실상 트렌드 원천) |
| Hidden elixir | 부분확인 | Turkesterone(성분) 단위로 Reddit/보디빌딩 포럼 혼재된 실사용 후기 확인; "Hidden elixir" 제품명 단위 검증은 미확인 | Turkesterone Market $115M~1.5B(2025/35, report-mill 편차 3배+) | (채널 막대 확인, 스크린샷 저장) | 15yr 확인 | 특정 대형 경쟁사 미확인(Method D PASS 유지) |
| Filtered showerhead | 부분확인 | 직접 Reddit 원문 확보 실패(2건 접근실패, gaps.md) — 단 ET Related Topics 검색량이 매우 강함(Filtered shower head 135K, Shower filter 110K) | Shower Filter Market $0.6~2.2B(2026, report-mill 편차 3배+) | (채널 막대 확인, 스크린샷 저장) | 15yr 확인 | Jolie/Filterbaby(부트스트랩), Mitte(다른카테고리) — Method D 경계 PASS 유지 |
| Water Chiller For Cold Plunge | 부분확인(확인에 근접) | r/coldplunge 실사용자 인용 확보(Renu Therapy "clean water, low maintenance" 긍정 + 냉각속도 불만도 확인, Morozko Forge "over-engineered" "phenomenal") — 10개 중 가장 강한 실사용자 근거 | Cold Plunge Tub Market $390~415M(2026, report-mill) — 칠러 자체(액세서리)만의 세부수치는 없음 | (채널 막대 확인, 스크린샷 저장) | 15yr 확인 | Morozko/Renu/Plunge 프리미엄 브랜드 다수(Method D PASS 유지) |
| Ai novel writing | **확인** | Sudowrite/NovelAI/SidekickWriter 등 실서비스 생태계 확인 + 비교블로그 다수; ET Related "Novel" 55만 검색량 | Publishers Weekly(신뢰 가능한 업계매체) 인용 — 미국 자가출판 신간 420만종(2025), 중위소득 $13,500(개별작가 구매력은 낮음, 리스크 플래그) — 10개 후보 중 유일하게 report-mill 아닌 근거로 바텀업 저자수 확보 | (채널 막대 확인, 스크린샷 저장) | 15yr 확인 | Sudowrite($3M 엔젤)/NovelAI(비공개)(Method D PASS 유지) |
| Boho tribal braids | 부분확인 | Facebook 스타일리스트 그룹 실제 가격문의 게시물 확인 + Unruly 기사로 실거래가($170~500, NYC $200~450+) 확인 — 실거래 강한 증거 | Hair Braiding Market $575M~2.93B(2026, 동일카테고리인데 소스간 5배+ 편차 — 사실상 신뢰불가 수준) | (채널 막대 확인, 스크린샷 저장) | 15yr 확인 | Rebundle($1.4M, 임계값 미달, Method D 기존확인) |
| Non tarnish bracelet | 부분확인 | Hey Harper(ET 검색량 49.5K)·Ellie Vail(2014~)·Mai Désirée·Beautiful Earth·SaltyCali 등 **이미 확립된 DTC 마이크로산업** — 오디언스는 확실하나 **크라우디드 리스크** 상향 플래그 | Waterproof Jewelry Market $1.34~2.62B(2026-33, report-mill) | (채널 막대 확인, 스크린샷 저장) | 15yr 확인 | Hey Harper/Ellie Vail 등 다수 부트스트랩 브랜드 기존 확인(Method D PASS는 VC$10M+ 기준만, 실제 경쟁강도는 더 높을 수 있음) |

**배치1 집계(10개 전수)**: 확인 1개(Ai novel writing) / 부분확인(확인근접) 1개(Water Chiller For Cold Plunge) / 부분확인 8개 / 미확인 0개. 공통 리스크 플래그: Pistachio body butter·Birch toner(단일 브랜드 SKU 종속), Non tarnish bracelet(크라우디드 마이크로산업). raw 백업: sessions/2026-07-02-indiehacker-blank-slate/raw/stage2/ 하위 10개 토픽 × 4파일(channelbreakdown.png, relatedtrends.md, 15yr.png, crossval.md) = 40개 파일.

### 배치2 (10개)

| 토픽 | 역검증 판정 | 오디언스 근거 | 시장규모 추정 | Channel Breakdown 요약 | 장기트렌드(15yr) | 경쟁사 1차 |
|---|---|---|---|---|---|---|
| Maximalist jewelry | 부분확인 | 정확한 용어 단위 원문 미확보(WebSearch 0건). 인접 카테고리(statement/chunky jewelry)에서 Urban Outfitters/Etsy/Mejuri/Catbird/BaubleBar/Jennifer Fisher 등 반복 추천되는 실구매 커뮤니티 확인(합성 답변). Fashionista 등 2026 트렌드 기사에서 "organic maximalism" 업계 반복 언급 | IBISWorld(1차): Jewelry & Watch Wholesaling $102.6B(2026, 상위산업). Costume Jewelry Market $42.16B(2026)→$78.76B(2034, report-mill, 소스간 편차) | LinkedIn 최장, TikTok·YouTube·Instagram 순, X·Facebook·Reddit·Pinterest 낮음 | 15yr 확인, 2024년 이전 평탄·최근 급상승형(신생 트렌드) | Iconery($10M Series A, 다른 각도-네임플레이트). Stone and Strand($8M)/Automic Gold($6M) 임계값 미달 |
| Breastfeeding tech(SW각도) | **미확인(→사실상 KILL)** | 신생아 부모 오디언스는 실존(Huckleberry Baby Tracker가 Reddit·육아 커뮤니티에서 반복 추천, 합성답변) | Grand View Research(하드웨어 중심, report-mill)/IBISWorld US Telehealth $36.1B(2026, 상위카테고리) — 니치 자체 bottom-up 불가 | Volume 10(최저 수준). 8개 Related Trends 중 교육콘텐츠 검색 다수+"Nursing Tech Schools" 토픽오염+"Breastfeeding Gadgets +1011%"(하드웨어 방향 신호) | 2026년 급상승 후 급락(단명 스파이크형) | **Huckleberry $12.5M(Morningside Ventures)** — Method D가 "미확인"으로 남긴 SW각도에도 $10M+ 경쟁사 실재 확인, PARTIAL→KILL 반증 |
| Embedded investment | **미확인(→사실상 KILL)** | 오디언스 자명(Alpaca/DriveWealth 존재 자체가 수요 증거)이나 이미 거대자본이 충족 | 이미 KILL 확정으로 5DP 수준 본조사 생략(CLAUDE.md 6-3 §2) | Volume 10(낮음). Related Trends 다수가 "Embedded Id Jpa"(Java 기술용어)·일반 투자계산기 검색으로 오염 | (KILL 확정으로 세부 스크린샷 분석 생략, 파일은 확보) | **Alpaca $150M(Series D, $1.15B밸류)+DriveWealth $542M 누적** — "투자상품 임베딩" 정확히 동일 각도. Method D 갭(gaps.md) 확정적 해소, PARTIAL→KILL |
| Token gating | 부분확인 | Collab.Land·MEE6·Miniorange·Nas.io·BlockSurvey·Venly 등 다수 실제 서비스형 가이드 확인. Collab.Land "2백만 멤버, 수천 커뮤니티"(2023 보도, 오래됨) | NFT시장 $42B(2026, report-mill, 상위카테고리). Web3 커뮤니티관리 에이전시 요금 $4,000~12,000/월(WTP 근사) | LinkedIn·X·Reddit 순 고른 분포 | 2025~2026 급상승형 | Collab.Land 총펀딩 $6.75M — Method D PASS 유지(임계값 미달) |
| Healthy indulgence | 부분확인 | Reddit 원문 미확보. Pnuff Crunch 등 브랜드/미디어 콘텐츠 위주 확인 | **Statista(1차, 통계시리즈 보유 확인)+IBISWorld(1차) US Snack Food Production $46.1B(2026)**. Report-mill(광의) $42.1~121.6B(편차) | LinkedIn·TikTok·YouTube·Instagram·Pinterest 고른 분포 | 2026년 급상승 후 변동성 큼 | 특정 $10M+ 경쟁사 미확인(Method D PASS 유지) |
| Thca roll | 부분확인(§4-2-4 예외후보) | Reddit 원문 미확보하나 Pilgrim Soul Creative 등 브랜드 리뷰(Wav·Helena Farms·Dizzies·Bay Smokes) 상세 확보. ET Related Trends가 실제 소비자 질문 클러스터로 코히런트 | **Statista(1차)**: 전세계 카나비스 $79.5B, 미국 $53.78B, 헴프유래 카나비노이드 $47B(2026). THCA 세부 bottom-up 미확보 | **Channel Breakdown 거의 완전히 비어있음**(Reddit만 미세) — 검색 활발·소셜 침묵 패턴, 법적 회색지대 특성상 발언 회피 가능성 | 2022년 이후 꾸준한 우상향 | 특정 브랜드 $10M+ 펀딩 미확인(Method D PASS 유지) |
| Beef heart supplement | 부분확인(시장규모 개선) | Reddit 원문 미확보하나 "Heart And Soil" 브랜드가 Related Trends에 직접 2회 등장할 만큼 인지도 확보 | **Beef Organ Supplements Market $658.16M(2025)→$694.89M(2026)→$979.88M(2032)** — 니치 자체 bottom-up 수치(report-mill 3개+ 수렴) | **Channel Breakdown 거의 완전히 비어있음**(Thca roll과 유사) — 유튜브 장문·팟캐스트 중심 소비, 단문소셜 부재 가능성 | 2026년 스파이크 후 우상향 지속 | Heart and Soil 사실상 카테고리 리더이나 벤처펀딩 미확인(DTC 추정, Method D PASS 유지) |
| Public bookcase | 부분확인(오염위험 플래그) | **확인 강함**: Little Free Library(비영리 501c3, 128개국 20만+개 등록, 5억+권 공유) — 압도적 규모의 공식 조직. Reddit 원문은 미확보 | 비영리 임팩트 지표만 존재, 상업적 TAM 통계 없음(갭) | **Related Trends 8개 중 6개가 "책장 가구 쇼핑" 검색어**(Bookcase Clearance/Shopping 등) — 오디언스 해석 자체가 오염됐을 위험 높음 | 2026년 이후 급상승 예측(가구쇼핑 수요와 혼재 가능) | Little Free Library가 비영리로 카테고리 사실상 선점(VC펀딩 대상 아니나 실질 지배력 포화) |
| **Ai interview practice** | **확인** | **강함**: r/cscareerquestions·r/jobsearchhacks·r/recruitinghell 등 구체적 서브레딧명 언급되며 Pramp·Interviewing.io·Final Round AI·Cluely·OphyAI 등 실제 서비스명+사용패턴("AI툴 매일연습+주1회 Pramp") 확보. ET Related Trends 14개 전부 코히런트(노이즈 0건, 배치2 최상 데이터품질) | **IBISWorld(1차) US Job Training & Career Counseling $16.9B(2024)/$19.8B(2026)**. **바텀업: 인터뷰코칭이 커리어서비스 세션의 22%(글로벌 374만시간), 72만+명 모의면접 시뮬레이션 사용**. BLS(1차, 정부): 구직자 55%+ 커리어코칭 이용 | LinkedIn 최장, X·Instagram·Reddit·TikTok·YouTube 고른 분산(다채널) | 2023년 이전 평탄, 2023~24부터 지수성장(Volume 5.4K, 배치2 최고) | **Final Round AI $6.88M(Seed, Uncork Capital, 2025-01) 재확인, Series A 없음, 직원 10명 수준** — Method D PASS 유지, 경쟁 자체는 존재하나 소규모 |
| **Martech saas** (좁힌 각도: 장례식장/데스케어 서비스 전용 마케팅 자동화 SaaS) | **미확인(→사실상 KILL)** | **확인**: G2 Funeral Home Software 카테고리 실재, Prospect(SRS Computing)·Frazer Consultants(FrazerGO)·DISRUPT Media 등 실제 유료 벤더 생태계 확인(WTP 증거). Reddit 원문은 미확보(업계 특성상 소셜 조용 가능성) | **NFDA(업계협회 1차 소스, 2026)**: 미국 **15,401개 장례식장**, 업계매출 **$16.3B**, 75% 가족/개인소유. Report-mill: Funeral Home Software Market $13.98B(2025)→$26.58B(2035) | 원 "martech saas" 검색어 Related Trends 14개 전부 "what is martech"·"b2b saas definition" 등 **정의성 검색어/범용 SaaS 카테고리**로 특정 버티컬 신호 0개 — ET 데이터가 Method D의 "과광범위" 플래그를 재확인 | 2026년 이후 급상승 예측 | **🚨 Tribute Technology(Frazer+SRS Computing+FrontRunner 롤업) — 2020년 Carlyle Group+Vista Equity Partners에 $1B+(EBITDA 18-20배)매각, 2021년 MKJ Marketing 인수로 마케팅 서비스 부문 별도 강화.** PE $1B+ 자본이 이미 이 좁힌 각도를 통합·장악 |

**배치2 집계(10개 전수)**: 확인 1개(Ai interview practice) / 부분확인 6개(Maximalist jewelry, Token gating, Healthy indulgence, Thca roll, Beef heart supplement, Public bookcase) / 미확인 3개(Breastfeeding tech SW각도, Embedded investment, Martech saas 좁힌각도) / 미확인 0건 추가 없음. **Stage 2에서 신규 발견된 KILL급 반증 신호 3건**(Huckleberry $12.5M, Alpaca $150M/DriveWealth $542M, Tribute Technology $1B+ PE롤업) — 전부 gaps.md/candidates.md에 Method D 재검토 권고로 기록됨. raw 백업: sessions/2026-07-02-indiehacker-blank-slate/raw/stage2/ 하위 10개 토픽 × 4파일 = 40개 파일.

### 배치3 (10개 — ET 잔여3 + Method E 7, 세션 마지막 배치)

| 토픽/틈새 | 역검증 판정 | 오디언스 근거 | 시장규모 추정 | Channel Breakdown/유통채널 요약 | 장기트렌드(15yr, ET만 해당) | 경쟁사 1차 |
|---|---|---|---|---|---|---|
| **Global capability center** — 구체화된 제품 각도: **"GCC 벤치마킹/역할설계 데이터베이스 SaaS"**(GCC 설립 검토 중인 기업 담당자용 도시비교·조직템플릿 셀프서브 툴, 기존 컨설팅사와 비경쟁) | 부분확인 | GCC 자체는 방대(인도 2,117개, 2.36M 고용, Zinnov-nasscom 2026). "GCC 설립검토 담당자"라는 좁힌 타깃의 커뮤니티 발화는 미확인(B2B 엔터프라이즈 특성상 조용할 가능성, §4-2-4 예외후보) | **India GCC 시장 ~$100B**(Zinnov-nasscom, 업계애널리스트 1차급) + GCCaaS $20.95B(2025)→$73.85B(2035, report-mill) | LinkedIn 압도적 최장(B2B신호), TikTok 최소. Related Trends 14개 전부 "GCC란/설립절차/도시/정책" 클러스터 — 소프트웨어 검색신호 0건 | 2020년 이전 평탄, 2020년부터 완만 우상향, 2025+ 급상승(신생트렌드) | Accenture/LTIMindtree/ANSR/Zinnov/Alcor 등 컨설팅·서비스 대기업(제안 SaaS각도 전용 경쟁사 미확인, Method D 유지) |
| Thcp vape | 부분확인(강한 리스크 플래그) | Reddit 채널 최장(소비자 발화 활발), 브랜드·효과지속시간·주별합법성 검색 코히런트 | 헴프유래 칸나비노이드 시장 $47.3~64.1B(2025, **Whitney Economics** — 업계전문 애널리스트) | Reddit≫Youtube≈Pinterest>Instagram, LinkedIn/TikTok/FB 거의 0(광고정책 회피 패턴) | 2022이전 낮음→2023-24 급상승→2024피크 후 조정/횡보 | THCP특화 $10M+ 펀딩 미확인(Method D 유지). **🚨2026-11-12 연방 "total THC" 기준 전환으로 현 제품 대부분이 합법헴프 카테고리 이탈 예정 — 니치 존속 위협 규제리스크(신규 발견)** |
| Ai mapping(부동산 각도) | **미확인(→하향 재평가)** | ET토픽 자체 데이터 오염(아래 참고) 확인 안 됨. 좁힌 각도(CubiCasa)는 G2 리뷰 12건으로 실존 확인되나 크라우디드 | Floor Plan Software $7.2B(2025)→$16.8B(2034, report-mill) | **ET Related Trends 데이터 오염 심각(신규 발견)**: 14개 중 대부분이 눈썹매핑·UV매핑·뇌매핑·로블록스맵 등 완전 무관 동음이의어 — "Ai mapping" ET토픽이 부동산 오디언스 증거로 부적합. Categories 태그도 Real Estate 미포함 | 2023이전 평탄, 2024+ 급상승, High Volatility(스파이크-급락) | Maket $3.4M/CubiCasa ~$2M(기존) + 신규 확인 Roomio·RoomSketcher·Matterport(대기업) — 경쟁 크라우디드 재확인 |
| 시뮬레이터→실물 전환 디버깅 툴(wokwi) | **미확인** | r/arduino 186,357명(대형 커뮤니티 실존)이나 "시뮬레이터-실물 전환 마찰" 구체 불만은 2회 검색 모두 0건 | 데스크 추정 불가(니치 과소 세분화, 보고서 자체 없음) | r/arduino, r/esp32, Hackaday, Instructables(추정, 무료텍스트 커뮤니티, WTP신호 미확인) | 해당없음(ET아님) | 별도 경쟁사 확인 안 됨(Method D PASS 유지하되 수요신호 자체가 약함) |
| Etsy 전용 세금/부기 SaaS(everbee) | 부분확인 | Etsy 셀러 니즈는 다수 툴비교 콘텐츠로 확인, Reddit 원문 미확보 | 데스크 bottom-up 미실시(갭) | Etsy 셀러 커뮤니티/블로그(추정) | 해당없음 | **QBSE-Solopreneur 전환갭 재확인(강화)** + **신규발견: Craftybase(TinySeed펀딩)·Taxomate·A2X가 이미 Etsy부기 상당부분 커버** — 경쟁밀도 상향, "세금예측" 좁은 차별화만 남음 |
| 센서 raw데이터 알림레이어(airgradient) | **미확인(→하향 재평가)** | AirGradient 커뮤니티 실존하나 Reddit 불만 재시도도 0건(배치D3 갭 재확인 실패 확정) | IAQ 모니터링기기 $695M(2025)→$734M(2026, report-mill) | 학교대상 공식페이지 존재(schools/stem, schools/solutions), SAMHE Project 센서공급 확인 | 해당없음 | **🚨신규 반증: AirGradient가 이미 alert기능+일간/주간리포트+학교파트너십 자체 제공 — "안 챙기는 갭" 주장 약화** |
| 회계법인용 시즌별종량제 OCR(DocuClipper) | 부분확인 | 페이지캡 초과 불만 DocuClipper 자체문서+G2로 강하게 확인 | 세부 bottom-up 미실시(갭, 상위카테고리 통계만 존재) | 회계업계 블로그/비교사이트(추정) | 해당없음 | **신규발견: AutoEntry가 이미 크레딧기반 종량제 제공(인보이스OCR 한정)** — "은행명세서OCR×종량제" 교집합만 여전히 공백 가능성 |
| 필드근무자 위치관리(Controlio) | 부분확인(크라우디드 리스크 상향) | Controlio 지오로케이션 미지원 3자비교(teramind)로 재확인 | FSM 소프트웨어 미국 $3.1B(2026, **IBISWorld 1차소스**) / 글로벌 $5.37~6.14B(report-mill) | 추정(ServiceTitan/Jobber/Housecall Pro 등 일반지식, 별도 확인 안함) | 해당없음 | **FSM 카테고리 자체가 이미 성숙한 레드오션** — Controlio 단일회사 갭이지 시장전체 공백 아님 |
| "영구무료"QR생성기(Qrfy) | **확인** | **Trustpilot 10,808건 리뷰, 반복 패턴 확인(배치3 최고 볼륨)** | QR생성기 소프트웨어 $1.5B(2024)→$4.2B(2033, report-mill 세부세그먼트) + 인쇄QR 전환율 8-12%(vs 디지털배너 1-3%) | 추정(Trustpilot/PissedConsumer/EZQR 등 리뷰사이트 중심) | 해당없음 | Flowcode(펀딩액 상충 갭 유지) 외 신규 없음 |
| VoIP콜분석레이어(Krispcall) | 부분확인 | Krispcall G2 "제한적Analytics"불만 기존확인(신규원문 추가없음) | **Conversation Intelligence 시장 $1.6B~$32B로 10배+ 편차 — 카테고리정의 상이, 신뢰도 낮음(신규 발견)** | 추정(별도 확인 안함) | 해당없음 | **Krispcall 무펀딩 재확인**(Tracxn) — Method D PASS 근거 강화. (참고: Krisp[별도회사,노이즈캔슬링]은 $15.5-16M로 확인, 이미 KILL된 타 후보 근거였음을 사후검증) |

**배치3 집계(10개 전수)**: 확인 1개(영구무료QR생성기) / 부분확인 6개(Global capability center, Thcp vape, Etsy세금부기, 회계법인종량제OCR, 필드근무자위치관리, VoIP콜분석레이어) / 미확인 3개(Ai mapping부동산각도, wokwi시뮬레이터→실물, 센서알림레이어) = 10개. **신규 발견 반증/경쟁신호 5건**: THCP vape 연방규제전환 실존위협(2026-11), Ai mapping ET데이터오염, AirGradient 자체alert기능 기존제공, Craftybase등 Etsy부기 기존커버, AutoEntry 종량제OCR 기존제공. raw 백업: sessions/2026-07-02-indiehacker-blank-slate/raw/stage2/ 하위 10개 토픽 × 3~4파일.

## Stage 2/3 통과 후보 (최종)

배치1·배치2·배치3(전체 30개) 완료. 최종 통과 판정은 규칙4 적대적 검증 게이트 통과 후 기록.

### Stage 3 배치A (8개 — Business/Beauty/Health & Wellness/Home, Stage2 배치1 이월분)

**적용 방법론**: `.claude/skills/exploding-topics/references/opportunity-evaluation.md` §1(가중스코어링: WTP25%·유통접근성20%·경쟁공백20%·1인적합성15%·타이밍10%·고통빈도×강도10%, SUBTRACT 랜드마인당 −10~−20) / §5(리스크게이트, 부분히트 구분) / §6(수요크로스체크) / §7(시장규모 신뢰출처). 물리제품 후보(뷰티/헬스/홈)는 "1인개발적합성"을 "1인 DTC 브랜드 운영 적합성"(코딩이 아닌 소싱·화이트라벨·풀필먼트 1인 운영 가능 여부)으로 재해석해 적용. raw 백업: `raw/stage3/<slug>.md` 8개 파일 전부 확인됨.

| 토픽 | 점수(0-100) | 밴드 | 리스크게이트 | 수요크로스체크 요약 | bottom-up 시장규모 | top-down 정합(±15%) | 1차소스 확보여부 |
|---|---|---|---|---|---|---|---|
| Performance UGC | 56 | HOLD | PASS (단일플랫폼/빅테크 히트 없음; 크리에이터 단가상승 시 마진압박은 caution) | 구인공고 활발(ZipRecruiter 1,000+, Glassdoor 683건 2026-05, LinkedIn 361 US/3,000+ 글로벌); Crunchbase로 Billo $2.3M시드만 확인($10M+ 경쟁사 없음, Method D 재확인); Reddit VOC 검색 3회 전부 0건(gaps.md) | $212/영상(inBeat 2026) × 200고객 × 4편/월 ≈ $2.0M/yr(소규모 니치 플레이어 SOM) | **미수렴** — top-down은 산업전체($33B) 수준, 니치 특화 수치 없음 | **YES** — Statista Influencer Marketing topic page(2025) |
| Pistachio body butter | 21 | **REJECT(리스크게이트 FULL HIT — 자동기각)** | **FULL HIT**: 이 각도 수요의 70%+가 Sol de Janeiro Bum Bum Cream 피스타치오-캐러멜 향 1개 SKU 문화적 인기에 의존(Grazia/Stylecaster 확인) — 게이트#1·#5 동시 해당. 오리지널 향 개발 등 대체 각도는 후보 범위 밖(듀프-체이싱으로 명시 스코핑됨) | 2026 TikTok 콘텐츠 다수 확인되나 조회수/참여 지표 미확보; Reddit 검색 미실시(리스크 결과가 지배적이라 한계효용 낮음 판단) | 실증 앵커 없음(5,000단위×$15=$75K는 예시일 뿐) | **미수렴/데이터부족** | **부분 YES** — Statista B&PC Worldwide(2026, 카테고리 수준, 니치 특화 아님) |
| Negative ion brush | 62.5 | HOLD | **PARTIAL HIT** — Amazon 단일채널 판매 시 게이트#1 노출(70%+ 의존), Shopify+TikTok Shop 등 멀티채널 운영 시 절연 가능(이 카테고리 표준 관행). 전기안전인증(UL/ETL/CE) 표준 준수 필요, FDA화장품 규제 아님 | MiroPure 9,000+리뷰·4.3★를 huntaprice.com/yourbestdigs.com 2차 출처로 교차확인(Amazon 직접 WebFetch는 HTTP 500 차단); Reddit VOC 검색 실패 | 9,000리뷰 ÷ 1-2%리뷰율 = 45만~90만 누적판매 × ~$35 ≈ 단일 경쟁 브랜드 $21M 누적(연 ~$5.25M) | **미수렴/데이터부족** — top-down은 IBISWorld 화장품제조업 전체($40.4B, 2024 노후화)만 확보, 헤어툴 세부수치 없음 | **부분 YES** — IBISWorld US Cosmetic & Beauty Products Manufacturing(2024, 노후화 플래그) |
| Birch toner | 38.5 | REJECT | PASS(원료 단위 공급자 집중 없음 — 자작나무 추출물은 범용 화장품 원료) — 단, **경쟁공백 재평가**: Anua 외 Round Lab·Then I Met You도 자작나무 토너 판매 확인되어 단일 SKU 종속이 아닌 다브랜드 트렌드로 하향 재평가 | Ulta에서 Round Lab 제품 4.9★이나 리뷰 55건에 불과(WebFetch 확인) — "홀리그레일" 과장 완화; r/AsianBeauty 370만회원 확인되나 원문 스레드 3연속 미확보(gaps.md) | 미국 K뷰티 수입 ~$1.87B/yr → 토너 카테고리 $150~225M → 자작나무 특화 $8~34M(추정) | **미수렴**(카테고리 세분화 수준 상이) | **부분 YES** — Statista 한국 뷰티 거시 전망(토너 세그먼트 특화 아님) |
| Hidden elixir | 61 | HOLD | **PARTIAL HIT** — 터키스테론이 WADA Monitoring List(2020~) 등재, 경쟁·피검사 대상 운동선수 서브셋만 노출, 일반 레크리에이션 구매자는 절연 | Amazon 116개 경쟁 ASIN·주간검색 9,562회·최상위 ASIN 2026-03 한달 2만+건 주문 확인 — 배치A 중 가장 강한 실구매 신호 | 최상위 ASIN 단독 $7.2~8.4M/yr; 카테고리 전체 미국-Amazon $25~40M/yr | **방향성 수렴** — report-mill 전세계 $115M 대비 미국 25~35% 점유 가정 시 타당 | **부분 YES** — CRN(Council for Responsible Nutrition, 일반 보충제 이용현황, 터키스테론 특화 아님) |
| Filtered showerhead | 48.5 | REJECT(경계선) | **PARTIAL HIT** — NSF/ANSI 177 인증 없이 중금속/디톡스 클레임 시 FTC 노출; 염소/침전물 등 NSF-177 검증가능 클레임만 하는 브랜드는 절연. 공급자 의존도는 PASS(복수 필터소재 공급사 존재) | **신규발견**: AquaBliss(2014~ 부트스트랩, 무펀딩 확인)가 Amazon 리뷰 1만+건 확보 — Stage2의 Jolie/Mitte 중심 그림보다 훨씬 크라우디드; Reddit 검색 3연속 실패(r/HydroHomies·r/SkincareAddiction·r/PlumbingBasics 전부 0건) | 미국 카테고리 연 $350~500M(신규유닛+정기카트리지 교체) 추정 | **미수렴** — top-down 3.7배 편차, 지리적 스코프 상이 | **부분 YES** — WQA(Water Quality Association, 가정용 정수 전반, 샤워필터 세그먼트 특화 아님) |
| Water Chiller For Cold Plunge | 38.5 | REJECT | **PARTIAL HIT** — 중국 OEM 냉각압축기 제조사(Coldchiller/OMNI/NEWTIDE 등) 화이트라벨 소싱에 전체 비즈니스모델이 노출(관세/가격변동 리스크); UL/ETL 인증이 칠러·펌프·전기부품 각각 별도 필요해 실질 진입장벽 확인 | Renu Cold Stoic 2.0 냉각속도 불만(~1°F/시간) 확인하나 칠러 특정 Reddit 검색은 0건; Morozko Forge $300K 부채(비-VC), Plunge 부트스트랩 $80M+매출·$90M캡 SAFE 진행중(Wefunder) — 배치A 최강 트랙션 데이터 | Plunge 매출 $80M 기준 카테고리 점유 15-25% 가정 시 칠러 세그먼트 $320~530M/yr(단, report-mill 범위와 순환논리 — 독립 확인 아님) | **미수렴/데이터부족** — 칠러 전용 1차소스 5개 기관(Statista/IBISWorld/Census/Gartner-McKinsey/Sauna협회) 전부 재검색 시도했으나 전부 실패 | **NO(재시도했으나 실패)** — 회사수준 데이터(Crunchbase: Morozko Forge/Plunge)는 확보했으나 카테고리 세그먼트 수치는 미확보 |
| Ai novel writing | 56 | HOLD | **PARTIAL HIT** — Google Gemini Storybook(2025-08)·ChatGPT Canvas가 캐주얼/단편 창작 인접영역 침투(장편소설 연속성 툴은 아직 비겹침); Authors Guild v. OpenAI 소송 미해결(장편픽션 특정 타겟, 2026-03 기준) — caution으로 반영 | Sudowrite Trustpilot 25건/3.2★, NovelAI 1건/3.4★(둘 다 얇은 신호); G2 접근 차단(403); r/writingwithai·r/selfpublish 검색 0건 | 자가출판 350만종(Bowker, 배치1 원수치 420만→보정)×50%픽션×저자당2종≈87.5만 픽션저자 × 5-10% $25/mo 구독 = 카테고리상한 $13~26M/yr | **자릿수 수준 수렴**(±15% 아님) — Sudowrite $1.8M ARR+NovelAI $5M ARR=$6.8M(상한의 26~52% 포착, 타당) | **YES** — Publishers Weekly/Bowker(자가출판종수)·BLS·ALLi(저자소득 서베이) — 배치A 유일 3중 1차소스 |

**배치A 집계(8개 전수)**: HOLD 4개(Performance UGC 56 / Negative ion brush 62.5 / Hidden elixir 61 / Ai novel writing 56) / REJECT 4개(Pistachio body butter 21 — 리스크게이트 FULL HIT 자동기각 / Birch toner 38.5 / Filtered showerhead 48.5 경계선 / Water Chiller For Cold Plunge 38.5). **70+ 딥다이브우선 후보 0개** — Stage2에서 가장 강했던 두 후보(Ai novel writing 확인, Water Chiller 확인근접)조차 Stage3 정밀 스코어링·리스크게이트·시장규모 재검증을 거치며 각각 56(HOLD)·38.5(REJECT)로 하향됨. 새로 발견된 핵심 반증: Pistachio 단일SKU 리스크게이트 FULL HIT 확정, Birch toner 경쟁공백 재평가(다브랜드화), Filtered showerhead AquaBliss 1만+리뷰 크라우디드 재확인, Water Chiller 칠러세그먼트 시장규모 1차소스 전부 실패 + 중국OEM 공급망 집중 리스크. 시장규모 1차소스는 8개 전부 최소 "부분 YES"(거시/카테고리 수준) 달성했으나 니치 세그먼트 전용 1차 소스는 0개 확보(공통 한계로 재확인). raw 백업: `raw/stage3/{performance-ugc,pistachio-body-butter,negative-ion-brush,birch-toner,hidden-elixir,filtered-showerhead,water-chiller-cold-plunge,ai-novel-writing}.md` (8개 파일).

### Stage 3 배치B (8개 — Fashion/Finance/Food&Beverage/Industry/Lifestyle&Culture/Retail, Stage2 배치2 이월분)

**적용 방법론**: §1(가중스코어링) / §5(리스크게이트, 5B API의존도·5C규제분류·5D방어가능성 신규 확인 포함) / §6(수요크로스체크, Reddit 재시도 2회 이상/후보) / §7(시장규모 신뢰출처, report-mill 단독소스 배제). 물리제품 후보(Fashion 3종·Healthy indulgence·Thca roll·Beef heart supplement·Public bookcase)는 "1인개발적합성"을 "1인 DTC 브랜드 운영 적합성"으로 재해석. Method D는 Stage2에서 8개 전부 PASS 기확보(경쟁사 펀딩 $10M+ 미확인) — 이번 배치는 그 PASS를 베이스라인으로 재사용하되 신규 리스크게이트(5B/5C/5D)를 추가 적용. raw 백업: `raw/stage3/<slug>.md` 8개 파일 전부 확인됨. 3개 병렬 서브에이전트(Fashion 3종 / Token gating·Healthy indulgence·Thca roll / Beef heart supplement·Public bookcase)로 조사, 각 에이전트는 progress.md/gaps.md/candidates.md를 직접 수정하지 않고 결과만 반환 — 오케스트레이터가 중앙에서 통합 기록.

| 토픽 | 점수(0-100) | 밴드 | 리스크게이트 | 수요크로스체크 요약 | bottom-up 시장규모 | top-down 정합(±15%) | 1차소스 확보여부 |
|---|---|---|---|---|---|---|---|
| Boho tribal braids | 24 | **REJECT** | PASS(바이너리 게이트) + PARTIAL HIT 주의 2건 — 5C: 사람모발 수입 공급망(CBP 강제노동 WRO 전례) + 문화적 전유 브랜드리스크; 5D: 순수 커머디티 드롭십(AliExpress 단일셀러 고객 11,660+, SHEIN 동일SKU 직판) | Reddit 재시도(신규 쿼리 3개) 전부 실패(누적 6회 실패) — ET Channel Breakdown Reddit 비중 ≈0%로 설명됨(TikTok/Instagram 중심). Etsy 5,000+ 리스팅 확인 — 크라우디드 재확인, 화이트스페이스 아님 | 서비스 기준 $840M~$1.14B(추정) | **산출 불가** — top-down report-mill 범위 $575M~$6.8B(5배+ 편차) | **NO** |
| Non tarnish bracelet | 35 | **REJECT** | PASS + PARTIAL HIT 주의 2건 — 5C: FTC 16 CFR Part 23 "non-tarnish"/"hypoallergenic" 클레임 미입증 리스크; 5D: 10년차 기존 브랜드(Hey Harper·Ellie Vail 2014~) 독점 니치 — 신규진입 모트 전무 | Reddit 재시도(신규 쿼리 3개) 전부 실패(1건은 미인용 합성요약으로 증거 기각). Amazon 경쟁리스팅 129개·최상위SKU 월 1만+주문; AliExpress 공급사 고객 9,267명 — 수요는 실재하나 완전 포화 | ≈$330M | **미수렴**(bottom-up이 top-down $1.34B의 ~25% 수준, ±15% 밖) | **NO** |
| Maximalist jewelry | 33 | **REJECT** | PASS + PARTIAL HIT 주의 1건 — 5D: "맥시멀리스트"가 실제 소비자 검색/구매어가 아닌 언론 트렌드 라벨일 가능성(Method D는 각도 자체는 비어있음을 확인 — 배치B 중 유일한 긍정 신호) | Reddit 재시도(신규 쿼리 2개) 실패하나 ET Channel Breakdown에 non-zero Reddit 막대 존재 — **미해소 갭**(browsermcp 직접조사 필요, 이번 세션 미가용). TikTok Shop 전용 스토어프론트 존재, Etsy 5,000+ 리스팅 | ≈$360M | **미수렴**(top-down 프록시 $2~4.5B) | **부분 YES** — IBISWorld Jewelry & Watch Wholesaling $102.6B(상위산업, 니치특화 아님) |
| Token gating | 30 | **REJECT** | **PARTIAL HIT** — 5B API의존도 FULL HIT: Discord API(하드 레이트리밋)+블록체인데이터API(Alchemy 2년간 778+회 장애기록, Moralis 벤더락인 플래그) 이중의존; 5A#2 부분/주의: Discord 자체 네이티브 수익화 기능 확장 시 번들링 리스크 | Reddit 재시도(신규 쿼리 3개) 전부 실패. Web3 커뮤니티매니저 구인공고 실재·성장(+45% YoY, 1,412건)이나 이는 인력수요이지 유료SW수요 아님. **WTP 자체가 붕괴**: 선두 경쟁사 Collab.Land·Guild.xyz 둘 다 무료 — "$15/월 이하로 크립토서버 요구사항 90% 커버 가능"이 업계 권장스택 | ~$5K~500K/yr(추정) | **미수렴** — 인접 상위시장(Web3 Marketing $3.33B/Web3 Customer Engagement $2.91B, 2026)만 확보, 니치 1차소스 없음 | **NO**(재시도했으나 실패) |
| Healthy indulgence | 40 | **REJECT(경계선)** | PASS + 주의 2건(게이트 아님) — 5C: FTC 건강클레임 준수부담 중간수준; 5D: 자연 모트 약함 — **Halo Top 자체가 반증 사례**(피크 $350M매출→$29.5M 붕괴, 확증편향 점검에서 실제로 발견된 반대신호) | Reddit 재시도(신규 쿼리 3개) 전부 실패 — 오디언스가 Instagram/TikTok 중심 채널 거주로 판단(§4-2-4 예외 아닌 진짜 조용한 채널로 처리) | $0.9~3.0B(니치 세분화 추정) | **미수렴**(top-down $11.5~13.8B, 자릿수 차이) | **부분 YES** — Statista+IBISWorld 1차확보(카테고리 수준 $46.1B, 2026), 니치 세분화는 GrandView 프록시 사용(1차 아님) |
| Thca roll | 56.5(사전) → **REJECT(규제 자동기각 오버라이드)** | **REJECT** | **FULL HIT — §5C 규제, 배치B 최우선 플래그**: H.R. 5371 "total THC" 헴프 재정의가 **2026-11-12** 발효 — THCA 25~35% 함유 꽃/프리롤이 신규 0.3% total-THC 기준 초과로 대마초 재분류, 완제품당 0.4mg total-THC 상한(현재 대비 ~500배 하향). 4개+ 독립소스 교차확인(Herb.co/Cannabis Business Times/Congress.gov CRS/법무법인 분석). 카테고리 전체에 적용 — 부분히트 카브아웃 불가(THCP vape 자매후보보다 오히려 더 취약, THCA 농도가 신규기준 대비 더 높음) | Reddit 재시도(신규 쿼리 2개, 누적 3회 실패) — §4-2-4 조용한 규제산업 예외 재적용(검색량+리뷰생태계 대체증거) | ~$10.8~14.7B(헴프카나비노이드 상위시장 대비 THCA ~23% 비중 추정, 독립 bottom-up 아님) | **부분 수렴**(상위시장 Statista+Whitney Economics 확보, $47~64.1B) — 단 규제기각으로 무의미 | **부분 YES** — Statista, Whitney Economics(상위시장 수준) |
| Beef heart supplement | 30 | **REJECT** | **PARTIAL HIT — §5C 규제**: Heart and Soil 특정 경고장은 없으나, FDA가 2024년 심혈관질환 클레임 관련 보충제 7개사에 실제 집행 — "심장" 보충제는 이 집행패턴의 사정권. 5D: 커머디티 냉동건조 장기분말, 모트=창업자 개인브랜드뿐(제품 자체 아님) | Reddit 재시도(신규 쿼리 2개) 전부 실패(누적 3~4회 실패). 대체신호: Amazon "Bone Matrix" SKU 190+리뷰/4.7★; Trustpilot 10건뿐(얇음) | report-mill only | 해당없음(1차소스 미확보로 정합 판단 불가) | **NO — $694.89M 수치 재검증 결과 report-mill 단독소스로 확정**(researchandmarkets.com/360iresearch.com/globalinforesearch.com/**datainsightsmarket.com — §7 명시적 거부목록 등재**). "3개+ 소스 수렴"은 동일장르 report-mill간 수렴일 뿐 신뢰수렴 아님 — §7 미충족 확정(이전 배치2 "확보"판정 정정) |
| Public bookcase | 18 | **REJECT(명확)** | **FULL HIT — §5D 방어가능성, 배치B 헤드라인 발견**: Little Free Library 비영리 네트워크효과(등록박스 15~20만개, 115~128개국— 소스간 수치불일치 존재, 해소 못함)로 "퍼블릭 북케이스" 프레이밍 자체가 사실상 상업화 불가로 확인. 유일한 인접각도(키트/설계도 판매)도 Etsy 활성리스팅 1,000+로 이미 크라우디드 — Method D 각도검토 절차(오디언스 전체 폐기 전 대체각도 확인) 수행 결과 **생존 각도 없음, 솔직히 확정**. 5C 부분히트: 지역별 조닝/허가 마찰 실재(시카고 허가제안, HOA승인마찰) | Reddit 재시도(신규 쿼리 2개) 전부 실패 — LFL 자체 설문/Quora HOA콘텐츠 등 2차조직 자료만 확보(4연속 원문 미확보). Nextdoor 블로그가 유기적 커뮤니티 수요 확인하나 전부 기존사업자(LFL)로 유입 | 상업적 TAM 부재 확인(ALA/Census 검색 결과 비영리 임팩트지표만 존재) | 해당없음 | **N/A**(상업시장 자체 부재 — 1차소스로 확인할 대상 없음) |

**배치B 집계(8개 전수)**: REJECT 8개 / HOLD 0개 / 70+ 딥다이브우선 0개 — **배치A(HOLD 4개)와 대조적으로 배치B는 전원 REJECT**. 핵심 원인: (1) Fashion 3종(Boho tribal braids·Non tarnish bracelet·Maximalist jewelry) 전부 AliExpress/SHEIN 등 이미 커머디티화된 해외공급망 + TikTok/Instagram 채널 의존 — 블랭크슬레이트 인디해커가 우위를 가질 수 없는 구조; (2) Thca roll이 새로운 규제 자동기각 발견(2026-11-12 연방 total-THC 재정의, §5C FULL HIT) — 이전 배치 "PASS" 판정을 규제심화조사로 뒤집음; (3) Public bookcase는 Little Free Library 비영리 네트워크효과로 §5D FULL HIT — 대체각도 검토 절차까지 거쳤으나 생존각도 없음 확정; (4) Beef heart supplement는 $694.89M 수치를 재검증한 결과 §7 명시적 거부목록(datainsightsmarket.com 등) 단독소스로 확정되어 이전 배치2 "부분확인" 판정이 정정됨; (5) Token gating은 WTP 자체가 붕괴(선두 경쟁사 전원 무료) + 신규 5B API의존도 FULL HIT(이중 벤더 의존); (6) Healthy indulgence는 경계선(40)이나 자연모트 부재를 Halo Top 붕괴 사례로 실증. Reddit 다크퍼널 검증은 8개 전부 신규 쿼리로 재시도했으나 성공은 0건(누적 실패 지속, gaps.md 기록) — 단, Healthy indulgence·Thca roll·Beef heart supplement는 §4-2-4의 "원래 조용한 채널/조용한 규제산업" 예외로 처리(대체 근거로 판정 진행), Maximalist jewelry는 ET Channel Breakdown의 non-zero Reddit 신호와 모순되어 미해소 갭으로 유지. raw 백업: `raw/stage3/{boho-tribal-braids,non-tarnish-bracelet,maximalist-jewelry,token-gating,healthy-indulgence,thca-roll,beef-heart-supplement,public-bookcase}.md` (8개 파일).

### Stage 3 배치C (8개 — Human Resources/Supply Chain & Logistics/Legal/Method E 5종, 세션 마지막 Stage3 배치)

**적용 방법론**: §1(가중스코어링) / §5(리스크게이트, 5B API의존도·5C규제분류·5D방어가능성 신규 확인 포함) / §6(수요크로스체크, B2B 후보는 구인공고 트렌드 특히 중요) / §7(시장규모 신뢰출처, report-mill 단독소스 배제). Method E 발굴 5종(Etsy세금부기·회계법인OCR·필드근무자위치관리·QR생성기·VoIP콜분석)은 이미 실제 경쟁사가 존재하므로 경쟁사 리뷰수·가격과 현실적으로 비교해 경쟁공백 점수를 매김. Thcp vape는 배치B의 Thca roll이 §5C FULL HIT로 자동기각된 것과 동일한 2026-11-12 연방 total-THC 규제전환 대상인지 최우선 확인. raw 백업: `raw/stage3/<slug>.md` 8개 파일 전부 확인됨. 3개 병렬 서브에이전트(HR·SupplyChain·Legal 3종 / Etsy세금·OCR·필드근무자 3종 / QR생성기·VoIP콜분석 2종)로 조사, 각 에이전트는 progress.md/gaps.md/candidates.md를 직접 수정하지 않고 결과만 반환 — 오케스트레이터가 중앙에서 통합 기록.

| 토픽 | 점수(0-100) | 밴드 | 리스크게이트 | 수요크로스체크 요약 | bottom-up 시장규모 | top-down 정합(±15%) | 1차소스 확보여부 |
|---|---|---|---|---|---|---|---|
| Ai interview practice | 55 | **HOLD**(원 Stage2 "확인"에서 하향) | **PARTIAL HIT** — 노출세그먼트: LinkedIn Premium 보유+LinkedIn 채용공고 지원자의 일반 행동면접 연습(LinkedIn이 "LinkedIn Interview Prep AI" 정식 출시, 빅테크로드맵 겹침 신규확인); 보호세그먼트: 기술/코딩면접(Pramp/Interviewing.io 영역), 라이브 코파일럿(Cluely/OphyAI 영역). **Method D 재검토 필요**: Cluely($20.3M, a16z Series A)·Interviewing.io(누적 $13M, 2021)도 $10M+ 문턱 초과 신규확인 — 원래 Final Round AI($6.88M)만 확인하고 종결한 Method D가 불완전했음 | Reddit(r/cscareerquestions 등) 기존 강한 확인 유지, G2 리뷰수는 403 차단으로 미확보 | 이론상한 $130M(개별저자/유저 추정) | **미수렴**(단위 상이) — top-down 하위시장 추정 $4.4B | **YES** — IBISWorld $19.8B+BLS(기존 재사용) |
| Global capability center | 24.5 | **REJECT**(원 Stage2 "부분확인"에서 하향) | 5B/5C PASS(낮은 API의존·규제리스크, 단 국가별 데이터 재배포 라이선스 미검증 갭), 5D 조건부(장기 모트 가능하나 초기 데이터 구축 부담이 1인 개발자에 과중) | G2/Capterra에 GCC벤치마킹 카테고리 자체 부재. 구인공고에 "GCC설립담당" 전담 buyer 역할 미확인(부정적 신호 — B2B셀프서브 궁합 갭이 실제로 "궁합 없음"으로 해소됨). 커뮤니티 발화 0건 유지 | 분모(잠재고객수) 추정 불가로 계산 자체 불성립 | 해당없음 | **부분YES** — Zinnov-nasscom $100B(기존 재사용, top-down만) |
| Thcp vape | 사전 57.5 → **REJECT(확정, §5C FULL HIT 오버라이드)** | **REJECT** | **FULL HIT — §5C 규제**: 6개 독립소스 교차확인(직접 WebFetch 2건 포함: frierlevitt.com/thehazeconnect.com) 결과 THCP가 두 경로 모두로 비준수 귀결 — (A) 합성/전환 칸나비노이드 전면배제 조항, (B) FDA "유사효과" 캐치올+0.4mg 상한. **Thca roll과 완전히 동일한 2026-11-12 연방 total-THC 재정의 대상, 카브아웃 없음** | Reddit 채널 최장(기존 확인 유지) | 규제기각으로 무의미 | 규제기각으로 무의미 | **부분YES** — Whitney Economics $47.3~64.1B(상위시장만) |
| Etsy 전용 세금/부기 SaaS | 38.5 | **REJECT** | PASS(단 경쟁공백 랜드마인 강함) — A2X(287리뷰·4.9점, 최신리뷰 2026-04)·Craftybase(TinySeed펀딩, 190~245리뷰)·Taxomate(21리뷰)가 이미 니치 장악. QB Solopreneur Etsy 미지원은 재확인됐으나, "세금예측" 좁은 차별화도 FlyFin/Everlance 등 범용 gig-tax 앱이 이미 커버해 무력화됨 | Reddit r/Etsy 원문 미확보(검색 0건) | Etsy 활성셀러 5.6M × 1%침투 가정 ≈ $2.52M/yr | **오더 일치**(top-down $10~15M) — 단 정밀대조는 desk 가정 의존 | **부분YES** — Etsy 공식 셀러수(확실), 침투율은 가정 |
| 회계법인용 시즌별 종량제 OCR | 23 | **REJECT** | PASS(단 경쟁공백 사실상 폐쇄) — **결정적 반증**: AutoEntry가 은행명세서 OCR도 이미 크레딧 종량제(3크레딧/페이지, 90일 이월)로 완전 커버 — 가설이 겨냥한 "은행명세서×종량제" 교집합 공백이 존재하지 않음 확정 | DocuClipper 페이지캡 초과 불만 기존 확인 유지, 회계업계 계절성 불만 원문 미확보 | 미국 회계법인 85,412개(IBISWorld 1차) × 낮은 침투 가정 ≈ $192K/yr | 해당없음(니치 과소 규모 자체가 SUBTRACT 사유) | **부분YES** — IBISWorld 회계법인수(1차), 세부 세그먼트 시장규모는 없음 |
| 필드근무자 위치기반 업무관리 | 사전 36.5 → **REJECT(리스크게이트 FULL HIT로 Method D 킬 확정)** | **REJECT** | **FULL HIT**: ServiceTitan($1.1B 누적펀딩)·Housecall Pro($175M)가 이미 실시간 GPS+경로최적화를 표준 상용화 — Controlio 단일회사 갭이 아니라 **FSM 카테고리 전체가 이미 이 기능을 기본 탑재**. CLAUDE.md 6-3 각도검토 절차 수행 결과 GPS위치추적 각도는 확정 폐쇄, 벤치마킹/커뮤니티 큐레이션 등 다른 각도는 이번 조사 범위 밖으로 명시적 미검토(오디언스 전체 폐기 미확정) | Controlio 지오로케이션 미지원 기존 확인 유지, 구인공고 "GPS tracking" 명시 채용공고 직접 미확인 | 시도 안 함(리스크게이트 FULL HIT로 한계효용 낮음) | 해당없음 | **YES** — IBISWorld US FSM $3.1B(1차, 기존 재사용) |
| "영구 무료" QR생성기(인쇄물 특화) | 35.5 | **REJECT** | **PARTIAL HIT** — Canva 무료QR 내장(DIY 디자인 세그먼트 노출, 트래킹 필요 비즈니스 세그먼트는 덜 노출) | Trustpilot 10,900~11,112건(증가추세 확인). 다크퍼널(Reddit) 미확인. **신규 핵심발견**: QRLynx·Hovercode·QRCodeKIT·TQRCG·MakeBranded 등 5-6개 소규모 경쟁자가 이미 "영구 무료·비만료 동적QR"을 정확히 동일하게 실행 중 — 이미 레드오션. Flowcode 펀딩액은 여전히 미해소(PitchBook/Wellfound $30M vs Tracxn $500K)이나 기관투자자 리스트(T.Rowe Price 등)로 볼 때 $10M+ 가능성 높음(중간~높은 신뢰도, 미확정) | 순수 가정치(원 소스 없음) | **미수렴** — top-down report-mill만(GlobalGrowthInsights 포함 — §7 명시 거부 소스) | **NO** |
| VoIP 콜 분석/리포팅 레이어 | 18 | **REJECT** | **PARTIAL HIT** — Aircall(Analytics+/AI Assist)·CloudTalk(네이티브 Conversation Intelligence)·Dialpad(AI 네이티브)·JustCall(전 플랜 고급분석 기본포함) 대부분이 이미 통화분석/AI인사이트 자체 제공 — "제3자 분석 레이어" 공백이 애초 가정보다 훨씬 좁음 + API의존도 중간(주요 VoIP 플랫폼 네이티브 번들링 리스크) | Krispcall G2 356건(4.5점)/Capterra 3.8점 확인, 리뷰 증가추세·타사 불만 반복성은 미확인 | "SMB VoIP콜분석"으로 좁혀 재추정 — 잠재고객 4~5만개 × 가정단가 ≈ $288K~$900K/yr(가정 다수) | **구조적 갭 재확인** — "Conversation Intelligence" $1.6B~$32B 10배 편차는 카테고리 자체가 조사기관 분류표에 없어 해소 불가로 확정 | **NO**(구조적 갭) |

**배치C 집계(8개 전수)**: HOLD 1개(Ai interview practice 55) / REJECT 7개(Global capability center 24.5, Thcp vape 규제기각확정, Etsy세금부기SaaS 38.5, 회계법인종량제OCR 23, 필드근무자위치관리 리스크게이트FULL HIT확정, 영구무료QR생성기 35.5, VoIP콜분석레이어 18) / 70+ 딥다이브우선 0개. **핵심 원인**: (1) Thcp vape는 Thca roll과 완전히 동일한 2026-11-12 연방 total-THC 재정의로 §5C FULL HIT 확정 — 배치B 발견이 자매후보에도 그대로 적용됨(예상대로); (2) Method E 발굴 5종 전부 "이미 경쟁사가 있는 인접틈새"라는 태생적 한계가 재확인됨 — Etsy(A2X·Craftybase·Taxomate)·회계법인OCR(AutoEntry가 정확히 동일 기능 이미 제공)·필드근무자(ServiceTitan/Housecall Pro가 GPS를 FSM 표준기능화)·QR생성기(QRLynx 등 5-6개 소규모 경쟁자가 동일 "영구무료" 포지셔닝 선점)·VoIP콜분석(Aircall/CloudTalk/Dialpad가 네이티브 분석 이미 제공) 전부 "제3자 틈새"라 여겼던 공백이 실사 결과 이미 메워져 있거나 애초 가정보다 훨씬 좁음; (3) Global capability center는 B2B셀프서브 궁합 미해결 갭(gaps.md)이 이번 조사로 명시적으로 해소됨 — 구인공고에 전담 buyer role 부재로 "궁합 없음" 확정, 갭이 유리하게도 불리하게도 아닌 명확한 REJECT 근거로 종결; (4) Ai interview practice만 유일하게 HOLD 유지하나, LinkedIn 자체 AI인터뷰코칭 기능 출시(빅테크로드맵 부분히트)로 Stage2 "확인" 대비 하향— Method D가 Final Round AI만 확인하고 Cluely($20.3M)·Interviewing.io($13M)의 $10M+ 초과를 놓쳤던 절차 결함도 이번에 재확인·시정됨. raw 백업: `raw/stage3/{ai-interview-practice,global-capability-center,thcp-vape,etsy-tax-bookkeeping-saas,accounting-firm-seasonal-ocr,field-worker-location-management,permanent-free-qr-generator,voip-call-analytics-layer}.md` (8개 파일).

### Stage 3 전체 요약 (배치A+B+C, 24개)

**밴드별 개수(24개 전수)**:
- **70+ (딥다이브우선)**: **0개** — 세션 전체를 통틀어 단 하나도 이 밴드에 도달하지 못함.
- **50~70 (HOLD)**: **5개** — Performance UGC(56, 배치A) / Negative ion brush(62.5, 배치A) / Hidden elixir(61, 배치A) / Ai novel writing(56, 배치A) / Ai interview practice(55, 배치C).
- **<50 (REJECT)**: **19개** — 배치A 4개(Pistachio body butter 21, Birch toner 38.5, Filtered showerhead 48.5, Water Chiller For Cold Plunge 38.5) + 배치B 8개 전수(Boho tribal braids 24, Non tarnish bracelet 35, Maximalist jewelry 33, Token gating 30, Healthy indulgence 40, Thca roll 규제기각, Beef heart supplement 30, Public bookcase 18) + 배치C 7개(Global capability center 24.5, Thcp vape 규제기각, Etsy세금부기SaaS 38.5, 회계법인종량제OCR 23, 필드근무자위치관리 리스크게이트기각, 영구무료QR생성기 35.5, VoIP콜분석레이어 18).

**리스크게이트 FULL HIT 자동기각 총 개수**: **5개** — Pistachio body butter(§5A#1/#5, 단일SKU종속) / Thca roll(§5C, 2026-11-12 연방 total-THC 재정의) / Public bookcase(§5D, Little Free Library 비영리 네트워크효과) / Thcp vape(§5C, Thca roll과 동일 규제전환) / 필드근무자 위치기반 업무관리(Method D 킬 확정, ServiceTitan/Housecall Pro가 GPS를 FSM 표준기능화).

**최종 딥다이브우선(70+) 또는 HOLD(50~70) 후보 전체 목록**:
1. **Negative ion brush** — 62.5 (HOLD, PARTIAL HIT — Amazon단일채널 의존 시 노출, 멀티채널 운영 시 절연 가능)
2. **Hidden elixir** — 61 (HOLD, PARTIAL HIT — WADA Monitoring List 등재로 경쟁운동선수 서브셋만 노출)
3. **Performance UGC** — 56 (HOLD, PASS)
4. **Ai novel writing** — 56 (HOLD, PARTIAL HIT — Gemini Storybook/ChatGPT Canvas 인접침투 caution, Authors Guild v. OpenAI 소송 미해결)
5. **Ai interview practice** — 55 (HOLD, PARTIAL HIT — LinkedIn 자체 AI인터뷰코칭 기능 출시로 부분노출, 단 기술면접·라이브코파일럿 서브세그먼트는 보호됨)

**70+ 딥다이브우선 후보는 0개로 최종 확정** — 세션 전체(Stage0 스윕부터 Stage3까지) 결과, 인디해커 블랭크슬레이트 탐색은 명확한 "지금 당장 빌드" 후보를 산출하지 못했다. 위 5개 HOLD 후보는 "보류/1차조사 필요" 등급이며, 각자 최소 1개의 리스크게이트 PARTIAL HIT 또는 미해소 반증 신호를 안고 있어 무조건적 GO 신호가 아니다. 규칙4 적대적 검증 게이트를 통과해야 사용자에게 이 결론(및 5개 HOLD 후보 중 1차조사 우선순위)을 다음 단계로 제시할 수 있다.

## 전체 요약 (배치1+2+3, 30개)

**판정 총수 집계**:
- **확인**: 3개 — Ai novel writing(배치1), Ai interview practice(배치2), "영구무료"QR생성기(배치3)
- **부분확인**: 21개 — Performance UGC·Pistachio body butter·Negative ion brush·Birch toner·Hidden elixir·Filtered showerhead·Water Chiller For Cold Plunge·Boho tribal braids·Non tarnish bracelet(배치1, 9개) + Maximalist jewelry·Token gating·Healthy indulgence·Thca roll·Beef heart supplement·Public bookcase(배치2, 6개) + Global capability center·Thcp vape·Etsy세금부기SaaS·회계법인종량제OCR·필드근무자위치관리·VoIP콜분석레이어(배치3, 6개)
- **미확인**: 6개 — Breastfeeding tech(SW각도)·Embedded investment·Martech saas좁힌각도(배치2, 3개) + Ai mapping부동산각도·wokwi시뮬레이터→실물·센서알림레이어(배치3, 3개)

**이번 단계에서 새로 발견된 반증신호(재검토 필요 후보 목록)**:
1. **Huckleberry Baby Tracker $12.5M**(배치2) — Breastfeeding tech(SW각도) KILL급 반증
2. **Alpaca $150M/DriveWealth $542M**(배치2) — Embedded investment KILL급 반증(gaps.md 갭 확정 해소)
3. **Tribute Technology $1B+ PE롤업**(배치2) — Martech saas(장례식장 좁힌각도) KILL급 반증
4. **THCP vape 2026-11-12 연방 total-THC 규제전환**(배치3) — 니치 존속 자체를 위협하는 신규 실존적 리스크, Stage3 최우선 재검토 필요
5. **Ai mapping ET데이터 오염**(배치3) — "Ai mapping" 토픽이 눈썹매핑/UV매핑/로블록스맵 등과 뒤섞여 부동산 오디언스 증거로 부적합, Real Estate 카테고리 배정 자체가 느슨했음을 시사
6. **AirGradient 자체 alert기능+학교파트너십 기존 제공**(배치3) — 센서알림레이어 후보의 "안 챙기는 갭" 주장 약화
7. **Craftybase(TinySeed펀딩)·Taxomate·A2X 기존 Etsy부기 커버**(배치3) — Etsy세금부기SaaS 경쟁밀도 상향, "세금예측" 좁은 각도만 차별화 여지
8. **AutoEntry 크레딧기반 종량제 기존 제공**(배치3) — 회계법인종량제OCR의 "종량제 모델 자체는 백지 아님" 재확인, "은행명세서×종량제" 교집합으로 재정의 필요
9. **FSM 소프트웨어 카테고리 자체가 이미 성숙한 레드오션**(배치3) — 필드근무자위치관리 후보의 "경쟁공백" 프레이밍이 "이미 다른 카테고리로 존재"에 가까움을 재확인

**공통 한계(전 배치)**: 시장규모 데스크추정 대부분이 report-mill 소스에 의존(1차 소스 확보한 항목: Ai novel writing의 Publishers Weekly, Ai interview practice의 IBISWorld+BLS, Healthy indulgence의 Statista+IBISWorld, Thca roll의 Statista, Martech saas의 NFDA, Global capability center의 Zinnov-nasscom, 필드근무자위치관리의 IBISWorld — 총 7개 항목만 1차 소스 확보, 나머지 23개는 report-mill 수렴에 의존).
