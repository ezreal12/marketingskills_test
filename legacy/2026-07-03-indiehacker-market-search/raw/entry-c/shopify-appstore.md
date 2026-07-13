# Shopify App Store — Raw Review Backup (Entry C 서브태스크)

목적: AI/LLM Shopify 앱의 1~3점 리뷰 원문을 직접 읽고 반복 불만 패턴을 검증 가능한 형태로 기록한다. 순수 소싱 — 스코어링/시장규모 판단 없음.

---

## [참고용 — 미채택] Rep AI: AI Chat & Live Chat

- URL: https://apps.shopify.com/rep-ai-sales-associate (정확 슬러그, 사용자가 준 `rep-ai`는 오슬러그)
- 전체 평점/리뷰수 (확인일 2026-07-03): 4.7점, 112개 리뷰. 분포: 5점 107 / 4점 1 / 3점 2 / 2점 0 / 1점 2
- **채택 불가 사유**: 1~3점 리뷰 합계가 4개뿐 — CRITICAL MINIMUM DEPTH RULE(10개 이상 실독)을 물리적으로 충족 불가. gaps 파일에 기록 후 App 1 후보에서 제외, Chatty로 대체.
- 확보한 4개 리뷰 (참고용, 패턴분석 대상 아님 — 표본 부족):
  1. ★1 — American Hospital Supply (2026-02-25, 9개월 사용) — "paid for annual subscription - shut me off after 8 months and a certain number of views. I couldn't view billing history or anything in the app. One button was available 'upgrade' for $500 per month. Good app but definitely not worth $550 per month for a basic LLM."
  2. ★1 — Unicorn Snot (2026-01-27, 6개월 사용) — "I wanted to love it but when I go in and look at the chat records, it seems like most people are leaving them feeling kind of annoyed and frustrated. It's very much what you would expect from talking to AI... Lots of confident-sounding answers that often don't actually address the question the customer is asking and lead to circular conversations... For this reason I'm pulling the plug for now."
  3. ★3 — FromPicToArt (2024-08-12, 26일 사용, 12개월 초과 — 오래됨) — "First of all, the customer service was friendly and helpful. However, the app didn't impress me much. Several training sessions were necessary to get the app on track, and I still noticed incorrect communication between the app and my customers... After the trial period, the app counted one sale, but when I checked the details in my backend, it was doubtful that this single sale came through this app."
  4. (평점 미상, 편집됨) — Mia Belle Girls (2025-12-10 수정, 1년 이상 사용) — 전체 텍스트 미표시(WebFetch 렌더링 한계)

**Pattern analysis (표본 부족으로 패턴 확정 불가)**: 4개 중 2개(#1 American Hospital Supply, #2 Unicorn Snot)가 각각 다른 이슈(과금/구독 문제 vs AI 응답 품질·고객 좌절)를 제기해 동일 패턴 3건 이상 반복 요건을 충족하지 못함. "반복 불만 확인됨"으로 기록하지 않음. 흥미로운 개별 신호로만 남김: Unicorn Snot 리뷰는 "AI 응답이 confident-sounding이지만 실제 질문에 안 맞음 → 고객 좌절/이탈"이라는 신뢰 이슈를 제기하나 독립 사례 1건뿐.

---

## [참고용 — 미채택, 볼륨 부족] Gobot ‑ AI Chatbot + Quiz

- URL: https://apps.shopify.com/gobot-1
- 전체 평점/리뷰수 (확인일 2026-07-03): 3.3점(사이트 표시), 20개 리뷰. 분포: 5점 14 / 4점 1 / 3점 0 / 2점 0 / 1점 5
- **채택 불가 사유**: 1~3점 리뷰 합계 5개뿐 — 10개 미달. App 2 후보에서 제외, SmartBot으로 대체.
- 확보한 5개 1점 리뷰 (참고용, 패턴분석 대상 아님 — 표본 부족):
  1. ★1 — Blackwell's Wines & Spirits (US, 2025-12-14, 11개월 사용) — "The product basically doesn't work, and all Max and Emanuel try to do is sell more non-existent vaporware."
  2. ★1 — Fc Sports (US, 수정 2025-01-06, 4년 이상 사용) — 지원팀 무응답, 셋업 불친절, 문의 후 몇 주간 미해결
  3. ★1 — ネコソダテ®日本で唯一のまじめな首輪®専門店 (JP, 수정 2023-02-24, 약 3년 사용) — "Since the end of 2022 it has not worked properly due to a problem" (지속적 지원 커뮤니케이션에도 불구)
  4. ★1 — Classyglassies (US, 2018-03-08, 2일 사용, 12개월 초과 — 오래됨) — "Tried writing this app company 3 times and never received a reply. Terrible experience."
  5. ★1 — bimbetti (AT, 수정 2021-10-01, 약 2시간 사용, 12개월 초과 — 오래됨) — "Nothing but troubles"; 무료플랜에서 퀴즈 기능 사용불가; 삭제 후 예기치 않은 유료전환

**Pattern analysis (표본 부족으로 패턴 확정 불가)**: 5개 중 3개(#1, #2, #3)가 "지원팀 무응답/미해결"을 언급하나 리뷰 총량 자체가 CRITICAL MINIMUM DEPTH RULE 미달(10개 필요, 5개만 존재)이라 이 앱은 App 2 후보에서 완전히 제외. 패턴이 있어 보여도 "10개 이상 실독" 전제 조건 자체가 안 되므로 후보로 기록하지 않음.

---

## App 1 (채택): Chatty AI Chatbot & Live Chat

- URL: https://apps.shopify.com/chatty (리뷰: https://apps.shopify.com/chatty/reviews)
- 전체 평점/리뷰수 (확인일 2026-07-03): 4.9점, 1,807개 리뷰. 1~3점 분포: 1점 11 / 2점 7 / 3점 5 (합계 23개 저평점 리뷰 존재 — 10개 이상 확보 가능)
- 아래는 실제로 원문을 읽은 18개의 1~2점 리뷰 (3점 리뷰는 필터 페이지에 개별 텍스트가 렌더링되지 않아 접근 실패 — gaps 파일 기록):

1. ★1 — Chic Marine (Canada, 2026-06-12, 약 1년 사용) — "App bugging. We lost 1 day of customer support. We lost many customer requests. Customer support was not hurry to fix the problem. As a small company, we cannot afford to lose customer trust."
2. ★1 — Cubica (Mexico, 2026-04-14, 4개월 사용) — "DO NOT INSTALL — Unauthorized charges. Terrible experience. This app charges you without your consent and without any prior notification. I never authorized any payment, yet charges appeared on my Shopify billing. It is completely unacceptable for an app listed on the Shopify App Store to operate this way..."
3. ★1 — AgozTech (United States, 2026-02-10, 5개월 사용) — "This app changes the exact URL I paste into the AI chat responses (my 'Start a Return' link gets rewritten to a different link). I need the chatbot to send customers the same link I provide, without modifications."
4. ★1 — Nyche Hair (United States, 2025-11-10, 4개월 사용) — "So many issues with this app. I can never get into it anymore. Every time I click on it it will be a blank white screen or it will say my website is blocked??? The AI is very unhelpful..."
5. ★2 (편집됨, 2025-03-10 당시 2점, 이후 3점으로 수정 표시됨 — 원 리뷰는 저평점 시점 기준으로 채록) — Hydbond™️ (United States, 약 1년 사용) — "Does not send you instant notifications, help was not useful through support. Stay away from this if you want to offer the best customer support. We have missed multiple conversations because of the lack of notifications/delays."
6. ★1 — VivaVoss (Germany, 2025-08-28, 3개월 사용) — "You have to babysit this tool daily, wasting 20–30 minutes fixing endless errors. Even then, it still fails. Support is a really bad for $49—they only blame you for not 'feeding it' enough."
7. ★1 — eVolt.si (Slovenia, 2025-11-26, 6일 사용) — "We chose this app because of the overwhelmingly positive reviews, but our experience has been extremely disappointing. After installing and setting it up, the app significantly slowed down our entire website..."
8. ★1 — Nova Pets Store (Canada, 2025-08-06 편집됨, 약 2개월 사용) — "Poor performance overall. Been letting it run for about a month or 2 and so far, lots of issues with performance, AI response, assigning, etc. Will give one more try and return"
9. ★1 — Auto Addict USA (United States, 2025-01-23, 약 1개월 사용) — "At first glance you may say 'wow look at this cool app it has a ton of great reviews and features', but do not be fooled. The features pick and choose when they want to work and the support is mediocre at best."
10. ★1 — AEDShop (Canada, 2024-07-08, 18일 사용, 12개월 초과 — 오래됨) — "Disappointing, - only one user at a time, no logout option, no 'after shop hours' customer messaging. Not a good option for a large e-commerce business."
11. ★1 — AquaDoc (United States, 2025-05-12) — "HUGE UPDATE.. I posted a negative review (seen below) and hours later our site was contacted by multiple employees of theirs saying that we had a garbage site, etc. All of the employees were based in Vietnam. I'm reporting this to Shopify as I'm sure it's against their app terms in some way. This app is terrible. How do they have all these fake reviews? It has so many glitches. You can't have it not show for certain hours. It glitches when you're trying to talk to anyone. Please don't waste your time. This positive feedback is BS."
12. ★1 — Desechables Chiguayante (Chile, 2026-01-20, 9분 사용) — "los planes y son precios y condiciones muy diferentes" (앱 리스팅과 실제 플랜/가격조건이 매우 다르다는 가격 불일치 불만, 스페인어 원문)
13. ★1 — Kinkly Shop (Canada, 2025-04-30, 약 1시간 사용) — "the App it has overwritten our FAQ page - don't use it" (기본 AI 성능 우려 포함)
14. ★1 — Blanda Beauty (Germany, 2025-07-04, 11일 사용) — AI 챗봇이 남성용 페이셜 오일 문의에 립스틱·네일폴리시 등 무관한 제품을 추천
15. ★1 — Nad Yut (France, 2024-05-28, 6일 사용, 12개월 초과 — 오래됨) — "La page suivi de commande est catastrophique" (주문 추적 페이지가 엉망이라는 불만, 직접 문의 채널 부재)
16. ★1 — The Golden Bros (United States, 2024-09-02, 5개월 사용, 12개월 초과 — 오래됨) — "I would give NO stars if I could! I had a page on my website and then it was gone because the app wasn't working properly. Now my website looks like a mess bc this dumb app! Stay away do NOT download this!"
17. ★1 — Majos (India, 2025-11-01, 8일 사용) — "Hi Null" 메시지 오류 및 과거 채팅 기록 로딩 이슈
18. ★1 — GS (United Kingdom, 2024-06-16, 6일 사용, 12개월 초과 — 오래됨) — "pretty useless tbf, very limited features, better off using the Shopify Inbox"

**Pattern analysis:**

- **패턴 A — 앱 기술적 결함(버그/글리치/빈 화면)으로 인한 고객 응대 유실 및 신뢰 손상 ("반복 불만 확인됨" — 6건 독립 확인, 3건 기준 충족):**
  - #1 Chic Marine: "**App bugging**. We lost 1 day of customer support. We lost many customer requests... we cannot afford to lose customer trust."
  - #4 Nyche Hair: "So many issues with this app... it will be a **blank white screen** or it will say my website is blocked??? The AI is very unhelpful"
  - #11 AquaDoc: "It has **so many glitches**. You can't have it not show for certain hours. **It glitches** when you're trying to talk to anyone."
  - #16 The Golden Bros: "I had a page on my website and then it was gone **because the app wasn't working properly**. Now my website looks like a mess"
  - #17 Majos: "Hi Null" 메시지 오류 및 과거 채팅 기록 로딩 이슈 (기술적 결함)
  - #8 Nova Pets Store: "lots of **issues with performance**, AI response, assigning, etc."
  - → 6개 독립 리뷰(서로 다른 매장·시점)에서 "앱이 기술적으로 깨져서 고객 응대를 놓친다"는 동일 패턴이 반복됨. 이는 넓은 스킬(버그 수정/안정성 엔지니어링) 영역에 가깝고, 특정 프라이버시·엣지서빙 앵커와 직접 연결은 약함 — 다만 "클라우드 API 왕복 실패/지연이 UI 프리징·blank screen을 유발"할 가능성은 있어(예: 3rd-party AI API 타임아웃), 온디바이스 서빙이 구조적으로 회피 가능한 실패모드일 수 있다는 점은 명세 단계에서 검토할 가치가 있음(단, 이 리뷰들만으로는 원인이 API 왕복인지 프론트엔드 버그인지 확정 불가 — 근거 부족, 추정으로 표기).

- **패턴 B — AI가 부정확/무관한 응답 제공 (탐색됨, 그러나 "반복 불만 확인됨" 기준 미달 — 2건뿐, 3건 미만):**
  - #3 AgozTech: "This app **changes the exact URL** I paste into the AI chat responses... I need the chatbot to send customers the **same link I provide, without modifications**."
  - #14 Blanda Beauty: AI가 남성용 페이셜 오일 문의에 립스틱·네일폴리시 등 **무관한 제품 추천**
  - → 2건만 확인되어 §4-2-4/CRITICAL MINIMUM DEPTH RULE의 "3건 이상" 기준 미달. "반복 불만 확인됨"으로 기록하지 않음 — 개별 신호로만 남김. narrow-skill(AI 정확성/신뢰성)과 방향은 맞으나 표본 부족.

- **패턴 C — 예상치 못한 과금/가격 불일치 (탐색됨, 기준 미달 — 2건):**
  - #2 Cubica: "This app **charges you without your consent and without any prior notification**. I never authorized any payment, yet charges appeared on my Shopify billing."
  - #12 Desechables Chiguayante: "los planes y son precios y condiciones **muy diferentes**" (리스팅과 실제 조건 불일치)
  - → 2건뿐, 3건 미달. 기록하지 않음 (참고용 개별신호).

- **프라이버시/데이터 보안 관련 불만**: 18개 리뷰 중 **명시적으로 고객 데이터가 제3자 AI API로 전송되는 것에 대한 우려, 데이터 유출, GDPR 등 프라이버시 언급은 0건**. WebSearch로 별도 확인해도 Chatty의 프라이버시 관련 부정적 리뷰 스레드는 발견되지 않음(Chatty 자체 문서상 "고객이 명시적으로 제공하지 않는 한 이메일/전화번호 등 개인정보를 수집하지 않는다"는 자체 주장만 있음, 리뷰 근거 아님). 이 앱에서는 narrow-skill(프라이버시/온디바이스) 직결 불만이 확인되지 않았음을 명시적으로 기록.

---

## App 2 (채택): SmartBot: Leading AI Chatbot

- URL: https://apps.shopify.com/smartbot (리뷰: https://apps.shopify.com/smartbot/reviews)
- 전체 평점/리뷰수 (확인일 2026-07-03): 4.7점, 410개 리뷰. 1~3점 분포: 1점 6 / 2점 5 / 3점 14 (합계 25개 저평점 리뷰 존재)
- 개발사: BestChat. "Built for Shopify" 인증 앱.
- 아래는 실제로 원문을 읽은 12개의 1~3점 리뷰:

1. ★불확정(1~2점 필터 URL에서 확보됐으나 WebFetch 추출 결과가 모순적으로 "5 stars"로 표시 — 정확 별점 재확인 실패, gaps 참조) — Clovermead (Canada, 2024-07-27, 12일 사용) — "This SmartBot demonstrates impressive intelligence, as it was able to access and share internal information from our Shopify account. While this showcases its capabilities, it also raises significant privacy concerns." (WebSearch로 리뷰 실재 및 SmartBot 개발사 대응 답변 확인됨: "SmartBot accesses and processes necessary data with permission through the Shopify API... does not access or store unauthorized data, all data interactions are encrypted")
2. ★1 — Maxx Volts (United States, 2024-01-28, 3개월 사용) — "I've lost countless prospects by using this app. They never collect any contact information upfront from the prospect. So once the chat is complete they are lost forever with no way to contact them."
3. ★1 — WISUALARM EU (China, 2025-08-05, 20일 사용) — "This app does have great features. However, please note that if you cancel your subscription immediately, you will not receive a refund. I contacted them repeatedly but received no response."
4. ★1 — Kinkly Shop (Canada, 2025-04-30, 27분 사용) — "Unfortunately the bot is not very smart. It gave wrong answers regarding our Shipping Cost even though it's stated in the Shipping Policy."
5. ★1 — War Battle Games (United States, 2024-11-16, 4개월 사용) — "LIMITED. GIVES WRONG RECOMENDATIONS"
6. ★2 — The Gundam Place Store (United States, 2024-02-01, 약 7시간 사용) — "Poor customer service no phone number for support"
7. ★2 — SAN QI Space Configuration (Fiji, 2025-09-25, 19분 사용) — "Don't indicate it's free, it's actually a 7-day free trial after installation."
8. ★2 — PaxerPeace (China, 2024-11-24, 2일 사용) — "not good"
9. ★2 — Wakeshopes (Guadeloupe, 2024-09-22, 3개월 사용) — "Nul"
10. ★1 — Mori Film Lab (Belgium, 2024-08-27, 28분 사용) — "Honestly pretty bad. It's great that it links to your shopify store but the training options are way too limited which makes it impossible to use this AI bot for anything above tracking orders, making very basic (and often wrong) suggestions and redirecting customers to store policies. Also note that these developers offer 30% off the plan if you leave a good review which makes this review page completely erroneous."
11. ★3 — NishLady (South Africa, 2026-06-08, 약 1시간 사용) — "too early to tell, but ux and ui is easy enough to navigate" (실질적 불만 아님, 중립적)
12. ★3 — Clothier Exclusive Menswear (United States, 2025-01-13, 2분 사용) — "I wouldn't know I haven't used it yet" (실질적 불만 아님, 중립적)

**Pattern analysis:**

- **패턴 A — AI가 부정확한 답변·추천 제공 ("반복 불만 확인됨" — 3건 독립 확인, 3건 기준 충족):**
  - #4 Kinkly Shop: "the bot is not very smart. It **gave wrong answers regarding our Shipping Cost** even though it's stated in the Shipping Policy."
  - #5 War Battle Games: "LIMITED. **GIVES WRONG RECOMENDATIONS**"
  - #10 Mori Film Lab: "making very basic (and **often wrong) suggestions**"
  - → 3개 독립 리뷰(서로 다른 매장·시점)에서 "AI가 매장 자체 정책/재고 정보를 정확히 반영 못 하고 틀린 답을 준다"는 동일 패턴이 반복 확인됨. narrow-skill(파인튜닝/모델 정확도 제어) 방향과 일부 연결 가능하나, 이 불만의 근본 원인이 "온디바이스냐 클라우드냐"의 배포방식 문제가 아니라 "매장별 데이터로 충분히 파인튜닝/그라운딩이 안 됨"이라는 범용 RAG/파인튜닝 품질 문제에 가까움 — 반드시 narrow anchor(엣지서빙/프라이버시)와 동일시하지 않도록 주의.

- **패턴 B — 프라이버시/데이터 접근 우려 (개별신호, "반복 불만 확인됨" 기준 미달 — 1건뿐):**
  - #1 Clovermead: "it was able to **access and share internal information** from our Shopify account... this also **raises significant privacy concerns**."
  - → narrow-skill(온디바이스/프라이버시) 앵커와 가장 직접적으로 연결되는 리뷰이나, 독립 사례가 1건뿐이라 §4-2-4/CRITICAL MINIMUM DEPTH RULE의 "3건 이상" 기준에 미달. **"반복 불만 확인됨"으로 기록하지 않음** — 강한 개별 신호로만 표기. (SmartBot 개발사 자체 대응에서 "Shopify API 권한 기반 접근, 데이터는 암호화됨"이라고 해명한 점은, 역으로 "고객이 이 접근 범위·암호화 여부를 스스로는 확인할 길이 없어 불안해한다"는 근본 문제를 시사 — 온디바이스 처리라면 데이터가 매장 인프라 밖으로 안 나간다는 점을 마케팅 앵글로 쓸 수 있는 잠재적 방향이나, 표본 1건으로는 "반복 불만"이 아님을 명확히 함.)
  - 별점 확정 불가 이슈: 이 리뷰는 `ratings[]=1&2` 필터 URL 결과에 포함되어 나타났으나 WebFetch 추출 도구가 모순적으로 "5 stars"라고 라벨링함 — Shopify 서버사이드 필터가 실제로 1~2점만 반환한다고 가정하면 실제 별점은 1~2점일 개연성이 높으나, 재시도(taranker.com 403, shopify-spy.com 개별리뷰 미표시, sort_by=oldest 재탐색 실패)로도 확정 못함. gaps 파일 참조.

- **패턴 C — 환불 거부/오해 소지 있는 무료체험 표시 (탐색됨, 기준 미달 — 2건):**
  - #3 WISUALARM EU: "if you cancel your subscription immediately, you **will not receive a refund**. I contacted them repeatedly but **received no response**."
  - #7 SAN QI: "Don't indicate it's free, **it's actually a 7-day free trial** after installation."
  - → 2건뿐, 3건 미달. 기록하지 않음 (참고용 개별신호).

- **기타 (패턴 미형성)**: #2 Maxx Volts(선제적 연락처 미수집으로 인한 리드 유실), #6 The Gundam Place Store(전화지원 부재), #8/#9(PaxerPeace·Wakeshopes — "not good"/"Nul" 등 너무 짧아 구체적 패턴 매칭 불가), #10 Mori Film Lab의 "리뷰 조작(할인 대가로 좋은 리뷰 요청)" 의혹은 별도 이슈로 패턴화 안 함(1건뿐).

---

## [참고용 — 미채택, 볼륨 부족] ShopAI Assistant

- URL: https://apps.shopify.com/shopai-assistant
- 전체 평점/리뷰수 (확인일 2026-07-03): 5.0점, 리뷰 3개뿐 (전부 5점)
- **채택 불가 사유**: 리뷰 총량이 3개뿐 — 저평점 리뷰 자체가 0개. App 2 후보에서 제외.

---

