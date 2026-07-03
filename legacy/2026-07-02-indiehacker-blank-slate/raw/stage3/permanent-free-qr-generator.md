# Stage 3 Deep-dive — "영구 무료" QR생성기(인쇄물 특화, Qrfy 기반)

조사일: 2026-07-03 | 조사자: Stage3 서브에이전트

## (a) Flowcode 총펀딩액 확정 시도

**결론: 출처 간 불일치 완전 해소 실패 — 최선추정만 가능(신뢰도 중간)**

- PitchBook / Wellfound: "Flowcode has raised $30M" (1 round) — https://pitchbook.com/profiles/company/265270-60 , https://wellfound.com/company/flow-code/funding (확인일 2026-07-03)
- Tracxn (funding-and-investors 페이지 직접 fetch): "Flowcode has raised a total of $500K from 1 Seed round on 2024 from Y Combinator" — https://tracxn.com/d/companies/flowcode/__BnQ1AUmUy9Z5M98S4sXhol-hPAr-QmsxL3pM0XMxR9U/funding-and-investors (WebFetch 성공, 확인일 2026-07-03)
- GetLatka: "Flowcode has grown to $15.7M in revenue without raising any venture capital or outside funding" + "Flowcode Revenue 2025: $15.7M ARR, $47.2M Valuation" — https://getlatka.com/companies/flowcode.com (상충되는 제3의 주장: 아예 무펀딩)
- PRNewswire 2023-02 보도자료: "Flowcode... backed by investors including funds and accounts advised by T. Rowe Price Associates Inc., Durable Capital Partners LP, Foxhaven Asset Management LP, Allen & Company LLC, David Adelman, James Pallotta, Quad, NBA Equity" — https://www.prnewswire.com/news-releases/flowcode-the-direct-to-consumer-tool-suite-launches-omnichannel-qr-and-data-platform-for-global-brands-agencies-sports-and-web3-301744377.html (확인일 2026-07-03)
- Crunchbase company_financials 페이지: WebFetch 시도 → **HTTP 403 (접근 실패)**

**판단(최선추정, ⚠️가정)**: T. Rowe Price Associates·Durable Capital Partners·Foxhaven Asset Management 같은 기관/그로스 투자자가 $500K 규모 시드에 참여한다는 것은 투자업계 관행상 개연성이 낮음(이들은 통상 수백만~수천만 달러 단위 그로스/후기 라운드에 참여). Tracxn의 "$500K, 2024, YC 단독"은 Tracxn이 후속·비공개 라운드를 포착하지 못한 데이터 공백일 가능성이 높다(Tracxn은 비상장사 후기 라운드 누락이 잦은 것으로 알려짐). PitchBook/Wellfound의 "$30M"과 2023 PR의 기관투자자 리스트가 서로 정합적이므로, **Flowcode는 $10M+ 펀딩 임계값을 넘겼을 가능성이 높다(중간~높은 신뢰도)**고 잠정 결론. 단, 단일 권위 출처로 최종 확정은 못함 — 이 부분은 미해소 갭으로 유지.

**Method D 판정에 미치는 영향**: 기존 PASS 판정은 유지. 이유: Flowcode가 설사 $30M+ 펀딩을 받았더라도, Flowcode의 포지셔닝은 "브랜드 전용 엔터프라이즈 QR 플랫폼"(Fortune 1000의 70%가 고객)이며 동적QR+스캔데이터+브랜드 커스터마이징이 핵심 수익모델 — 이 후보가 정면으로 반대하는 지점(추적 없는 영구 무료 정적/동적 QR)과 정확히 반대 방향이라 Flowcode가 이 각도를 잠식할 유인이 없음. CLAUDE.md 6-3 "킬 대상은 오디언스 전체가 아니라 이 각도"에 해당 — Flowcode 펀딩액이 얼마든 이 특정 "무료·비엔터프라이즈" 각도에는 위협이 되지 않음.

## (b) "영구 무료" 모델 실제 차별화 포인트

**Qrfy 실제 정책** (imqrscan.com, mobiqode.com, ez-qr.com 블로그, qrfy.com/pricing 확인, 2026-07-03):
- 무료는 사실상 "7일 체험"(신용카드 요구) — 동적 QR은 7일 후 자동 일시정지(리다이렉트 중단), 재구독해야 복구
- 무료 시 QR 10개/월 생성 제한, 스캔 100회/월 제한
- 유료 연 결제 시 약 $20/월로 무제한 동적 QR
- 광고가 유료 플랜에도 남아있다는 불만 존재
- 스타터 플랜 스캔 상한 연 1,000회 — SNS 바이럴 시 하루 만에 소진 가능한 설계 결함으로 지적됨

**⚠️핵심 신규 발견 — 경쟁 구도가 예상보다 훨씬 붐빈다(반증 신호)**:
"진짜 영구 무료(never expire) 동적 QR"을 표방하는 부트스트랩 소규모 경쟁자가 **이미 다수 존재**함:
- **QRLynx** (Jorbox LLC) — "100% free forever", 무료 동적 QR 5개(무제한 스캔, 90일 분석 데이터), 정적 QR 무제한/무만료. 유료 Starter+ $7/월(동적50개), Pro $14/월(동적300개) — https://qrlynx.com/pricing (확인일 2026-07-03)
- **Hovercode** — 동적 QR 3개 무료, 만료 없음, 스캔상한 없음
- **QRCodeKIT** — 동적 QR 2개 무료, 평생 편집·추적·재사용 가능
- **The QR Code Generator(TQRCG)** — "유일하게 만료 안 되는 무료 동적 QR" 표방(자사 주장), 2개 무료
- **MakeBranded** — 완전 무료, 무제한 스캔, 시간 제한 없음
- **QRTRAC** — 영구 정적 QR, 가입/이메일/카드 불필요
- 출처: https://qrlynx.com/blog/best-free-qr-code-generator-no-expiration , https://hovercode.com/free-qr-code-generator/ , https://qrcodekit.com/free-dynamic-qr-codes/ , https://makebranded.com/blogs/free-qr-code-generator-no-expiration/ (확인일 2026-07-03)

→ **"영구 무료·비만료 동적QR"이라는 제안 각도 자체가 이미 최소 5~6개의 소규모 부트스트랩 경쟁자가 실행 중인 레드오션**이다. 이들은 $10M+ 펀딩이 없어(추정, 미검증) Method D는 여전히 PASS지만, §1 ADD "경쟁공백" 차원 점수는 크게 낮춰야 한다 — "지배적 플레이어 없음"은 맞지만 "누구나 무료로 이미 하고 있어 차별화가 거의 없는 상태"다.

**경쟁사 무료/유료 정책 비교(제3자 확인)**:
- Uniqode(구 Beaconstac): 무료=정적 QR 무제한이나 동적 QR 0개. Essential $9/월(동적50개+기본분석), Core $49/월(스마트리다이렉트+랜딩페이지). 2026-03 r/SaaS 스레드에서 갱신 시 가격 40-60% 인상·그랜드파더링 없음 이슈 제기됨(2차 출처, 원문 미확보) — https://www.qr-code-generator.com/blog/qr-code-generator-vs-uniqode/ , https://www.g2.com/products/uniqode/pricing (확인일 2026-07-03)
- QR Code Generator(the-qrcode-generator 계열): 정적 QR 완전 무료, 만료 없는 장기 분석 접근 제공 주장

## (c) 인쇄물 특화 페인포인트 검증

리뷰·기사 다수에서 확인(WebSearch, 2026-07-03):
- North Penn Now 기사(2026-04): "Your QR Code Stops Working the Moment You Stop Paying" — 동적 QR이 트라이얼 만료 시 인쇄물 전체(제품 패키징, 이벤트 프로그램, 레스토랑 메뉴, 부동산 야드사인, 청첩장)가 무효화됨을 명시
- 52%의 소비자가 막다른 QR코드를 만난 경험이 있고, 그 중 절반 가까이가 같은 브랜드의 QR을 다시 스캔하길 주저한다는 통계(qrcodebetter.com/free-qr.medium.com, 출처 불명확/2차 통계 — 원 조사기관 미상, 신뢰도 보통)
- 재인쇄 비용 언급: "레스토랑 메뉴 재인쇄는 수백 달러+수일 소요, 제품 패키징은 통상 수만 장 단위로 발주, 트레이드쇼 배너·옥외광고·리테일 디스플레이는 물리적 수명이 수년" — https://northpennnow.com/news/2026/apr/02/your-qr-code-stops-working-the-moment-you-stop-paying/ , https://free-qr.medium.com/your-qr-code-didnt-expire-someone-turned-it-off-ca1aca953a1e (확인일 2026-07-03)
- Qrfy Trustpilot 리뷰(기존 확인 10,808건 → 본 조사 재확인 시 10,900~11,112건으로 리뷰수 계속 증가 확인, 페이지네이션에 따라 380~389 표기 상이) — 부정 리뷰 패턴: "무료 QR생성기라고 유인해놓고 7일 후 아무 경고 없이 코드 비활성화" 반복 확인. https://www.trustpilot.com/review/qrfy.com (확인일 2026-07-03)

→ 페인포인트 자체는 **실재하며 반복 확인됨**(리뷰 규모·기사·통계 모두 정합). 단, (b)에서 확인했듯 이 페인을 해결하겠다는 경쟁자가 이미 다수 존재하므로 "문제는 진짜인데 이미 여러 명이 풀고 있다"는 조합.

## (d) 인쇄QR 시장 bottom-up 계산

- 시도한 1차 소스: Statista, IBISWorld — **검색으로 QR라벨/패키징 세그먼트 전용 데이터 확보 실패**(일반 QR 시장 거시 수치만 존재, 인쇄 특화 세그먼트 자료 없음)
- 확보된 수치는 전부 report-mill류(§7 신뢰 화이트리스트 미충족):
  - Mordor Intelligence: QR코드 시장 $13.04B(2025)→$33.14B(2031), CAGR 16.82%
  - Future Market Insights: QR코드 라벨 시장 $1.8B(2025)→$4.1B(2035), CAGR 8.7%
  - 또 다른 소스(발행사 불명): QR코드 라벨 시장 $2,017.96M(2024)→$2,392.83M(2033), CAGR 1.91% — 위 수치와 자체 모순(1.91% vs 8.7% CAGR, 동일 카테고리인데 5배 차이)
  - **market.us, GlobalGrowthInsights 언급 확인 — GlobalGrowthInsights는 §7 명시적 거부 리스트에 포함된 소스** — 신뢰 불가
- 리테일 채택률: "60% 이상의 브랜드가 패키징에 QR코드 사용"(출처 불명확, 2차 통계)
- 인쇄QR 전환율 8-12% vs 디지털배너 1-3%(기존확인, Stage2, 원 출처 재확인 못함 — 이번 조사에서 재검증 시도했으나 동일 report-mill류 재순환만 확인)

**Bottom-up 자체 추정(⚠️가정, 데스크 추정치)**: 미국 내 QR을 반복적으로 인쇄물에 사용하는 소상공인·이벤트기획사·부동산업자 등 잠재 사용자 수를 수백만 단위로 가정(1차 소스 미확보, 순수 추정). 무료 사용자 기반에서 프리미엄 업셀(브랜딩·고급분석) 전환율 1~2%, $5~10/월 단가 가정 시 연 매출 잠재력은 수십만~수백만 달러 규모로 추정되나 이는 실측 근거가 전혀 없는 순수 가정이며, top-down과의 ±15% 수렴 검증은 애초에 불가능(top-down 자체가 신뢰소스 미충족).

**시장규모 1차소스 확보여부: NO** — Statista/IBISWorld/업계협회 전부 실패, report-mill(그 중 하나는 §7 명시적 거부 소스)만 확보.

## 접근 실패 목록 (규칙 1)

- [ ] WebFetch https://www.crunchbase.com/organization/flowcode/company_financials — Flowcode 펀딩 상세 확인 — HTTP 403 — 2026-07-03
- [ ] WebSearch Statista/IBISWorld "QR code packaging label market size" 세그먼트 전용 — 인쇄QR 시장 1차 소스 확보 — 거시 QR시장 수치만 확보, 인쇄 세그먼트 전용 데이터 부재, report-mill(Mordor/FutureMarketInsights/market.us/GlobalGrowthInsights)만 반환 — 2026-07-03
- [ ] WebSearch "QR code dead" reddit r/smallbusiness OR r/printing 원문 다크퍼널 확인 — 페인포인트 커뮤니티 자발적 논의 확인 — Reddit 원문 미확보, 블로그/기사 요약만 확보 — 2026-07-03
- [ ] QRLynx/Hovercode/QRCodeKIT/MakeBranded 펀딩상태(Crunchbase/Tracxn) — 이 소규모 경쟁자들이 정말 $10M+ 미만인지 확정 — 이번 조사 범위에서 개별 검증 안 함(시간상 생략, Method D 판정에 영향 줄 수 있어 재조사 필요) — 2026-07-03
- [ ] "52% 소비자가 막다른 QR 경험" 통계 원 조사기관 확인 — 통계 신뢰도 검증 — 2차 출처(qrcodebetter.com, medium.com)에서만 확인, 원 조사 미상 — 2026-07-03

## §1 가중치 스코어링 (요약, 본문 참조)

| 차원 | 점수(1-10) | 가중치 | 근거 |
|---|---|---|---|
| WTP | 5 | 25% | 프리미엄 업셀 WTP는 Uniqode($9-49)/Qrfy($20) 유료전환으로 입증되나, "영구무료" 포지셔닝 자체는 자기잠식적 |
| 유통접근성 | 7 | 20% | "QR 만료" 검색어·인쇄QR SEO로 상시 유입 가능, 리뷰사이트가 이미 이 쿼리로 트래픽 확보 중 |
| 경쟁공백 | 3 | 20% | **신규 발견: QRLynx/Hovercode/QRCodeKIT 등 5-6개 소규모 경쟁자가 이미 정확히 동일 포지셔닝 실행 중 — 레드오션** |
| 1인적합성 | 8 | 15% | 기술 구현 난이도 낮음, MVP 2-8주 내 가능 |
| 타이밍 | 5 | 10% | 성숙 시장, exploding 아님 |
| 고통빈도×강도 | 6 | 10% | 페인 실재·강함(재인쇄 손실) 하나 개인 기준 발생빈도는 낮음(인쇄 시점에만) |

가중합 = 5.55/10 → 정규화 55.5/100
SUBTRACT: 크라우디드 무료경쟁(-15), 인프라(스캔 트래픽 리다이렉트 안정성, -5)
**최종 점수: 약 35.5/100 → REJECT 밴드** (§1 기준 <50)

※ 이 점수는 Stage2 "PASS(Method D)"와 모순되지 않음 — Method D는 $10M+ 펀딩 경쟁사 유무만 스크리닝하는 게이트이고, 본 §1 점수는 소규모 경쟁자 크라우딩까지 반영한 종합 판단이다. 게이트 통과 후에도 종합점수는 REJECT일 수 있다.

## 리스크게이트(§5)

- 5A-1(단일플랫폼 70%+ 의존): 해당없음(자체 리다이렉트 인프라 가정 시)
- 5A-2(빅테크 로드맵 겹침): **PARTIAL HIT** — Canva가 무료 QR생성기를 디자인툴에 내장 제공(대규모 사용자 기반, 인쇄물 디자인과 겹침). DIY 디자인 세그먼트는 노출, 트래킹·다이나믹리다이렉트가 필요한 비즈니스/패키징 세그먼트는 상대적으로 덜 노출(Canva는 정적 QR 중심 추정, 미검증)
- 5A-3(EU AI Act): 해당없음
- 5A-4(API의존 마진 붕괴): 해당없음(자체 인프라)
- 5A-5(AI모델 폐기 리스크): 해당없음(AI 미사용)
- 5B: 낮음
- 5C: 최소 리스크(규제 무관 카테고리)
- 5D 방어가능성: **낮음** — 코드 복제 난이도 낮음(이미 5-6개 클론 존재가 방증), 모트는 인쇄업체/이커머스 플랫폼과의 파트너십 등 생태계 결합에서만 가능

**리스크게이트 종합판정: PARTIAL HIT** (Canva 겹침, 세그먼트 한정) — 전체 킬 아님, 그러나 §5D 방어가능성 취약은 §1 SUBTRACT에 이미 반영됨.

## 수요크로스체크(§6)

- G2/Capterra: 별도 확인 안 함(Qrfy는 리뷰사이트 중심 확인, G2 리스팅 검색 안 함 — 갭)
- Trustpilot 10,808→10,900~11,112건, 계속 증가 추세 확인(강한 신호, 배치3 최고 볼륨 재확인)
- 다크퍼널(Reddit 등 커뮤니티 자발적 논의): **미확인** — 검색 시도했으나 원문 확보 실패(위 접근실패 목록 참조)
