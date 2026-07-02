# Ai Interview Practice — Stage 3 수요 크로스체크 raw (WebSearch)

- 조사일: 2026-07-02 (규칙3 기준일 `date +%F` 확인)
- 도구: WebSearch (외부 웹 조사, ET 밖)
- 목적: (1) 빅테크 로드맵 겹침(Google Interview Warmup) 실측, (2) G2/Capterra 유료 경쟁자 가격·트랙션, (3) 다크퍼널(Reddit) 논의 확인

---

## (1) 블랙스완 게이트 ② — Google Interview Warmup 실측 확인

**검색**: "Google Interview Warmup free tool 2026"

**핵심 발견 — Google Interview Warmup은 2026년 4월에 단종(archive)됨.**
- 출처: [interview warmup archived](https://grow.google/interview-warmup-archived) (Google 공식, 2026-04, 최신) — "We're doing a little spring cleaning and have decided to retire Interview Warmup."
- 출처: [Google Interview Warmup Discontinued (2026)](https://www.aceround.app/blog/google-interview-warmup-review/) (2026, 최신) — 단종 확인 + 대체 도구 목록.
- 출처: [Google Interview Warmup Is Gone: 8 Best Alternatives (2026)](https://skillora.ai/blog/interview-warmup-alternatives) (2026, 최신)
- 2022년 Grow with Google 이니셔티브 일환으로 출시, 무료·브라우저 기반·로그인 불필요, 음성 답변을 ML로 전사·패턴 하이라이트.
- **단종 후 Google의 방향**: 공식 URL이 일반 인터뷰 준비 아티클로 리다이렉트되며, "Google appears to be steering job seekers toward Gemini and tools like Career Dreamer instead."
- **대체재로 언급된 무료 도구**: AceRound AI 무료티어, **Gemini Live**, **ChatGPT voice mode**, Yoodli.

**해석**: Stage1/2에서 플래그한 "특정 빅테크 전용 무료 제품과의 겹침"은 문자 그대로는 더 이상 유효하지 않다(그 제품이 죽었다). 그러나 Google이 전용 제품을 접고 **범용 무료 어시스턴트(Gemini)로 흡수**시켰고, 제3자들이 "ChatGPT voice mode"도 동급 무료 대체재로 꼽는다는 점은 — 이 니치가 "전용 앱"이 아니라 "기존 무료 챗봇의 프롬프트 한 줄"로 대체 가능하다는 더 구조적인 문제를 드러낸다. 사용자가 원한다면 지금 이 순간 ChatGPT/Gemini 무료 티어로 사실상 동일 기능(음성 모의면접+피드백)을 즉시 쓸 수 있다.

---

## (2) 유료 경쟁자 가격·펀딩·트랙션

### Yoodli
- 검색: "Yoodli AI interview practice pricing funding 2026"
- 가격: [Pricing & Plans | Yoodli](https://yoodli.ai/pricing) — Starter(5 lifetime sessions, 무료) · **Pro $8/mo**(연 결제, 주 10회 롤플레이) · **Advanced $20/mo**(연 결제, 무제한 롤플레이) · Enterprise 비공개(업계 관행상 연 $5K-50K 추정, 비공식).
- 펀딩: [Ex-Googler's Yoodli triples valuation to $300M+](https://techcrunch.com/2025/12/05/ex-googlers-yoodli-triples-valuation-to-300m-with-ai-built-to-assist-not-replace-people/) (TechCrunch, 2025-12, 최신) — Series B $40M(WestBridge Capital 주도, Neotribe·Madrona 참여), Series A $13.7M(2025-05) 이후 누적 총 펀딩 약 $60M, 밸류에이션 $300M+(6개월 전 대비 3배 이상). ARR 성장률 900%(최근 12개월, 구체 수치는 비공개).
- G2: [Yoodli Reviews | G2](https://www.g2.com/products/yoodli-inc-yoodli/reviews) — 4.7/5, 8건 리뷰(소규모 리뷰 풀).

### Final Round AI
- 검색: "Final Round AI pricing funding valuation 2026"
- 가격: **$149/month**([SaaSworthy](https://www.saasworthy.com/product/final-round-ai/pricing), 2026-05) + 무료체험 + 커스텀 엔터프라이즈. (라이브 인터뷰 중 실시간 답변 제안 등 "치팅형" 포지셔닝에 가까움 — 순수 "연습" 툴과는 결이 다름.)
- 펀딩: [PitchBook](https://pitchbook.com/profiles/company/552639-34) — 누적 $6.88M, 투자자 23곳(AltaIR Capital, Goodwater Capital 등). 밸류에이션 비공개.
- 리뷰: Product Hunt 4.9/5(72건), Trustpilot 3.9/5(255건 — 1-star에 정기결제 관련 불만 다수).

### LockedIn AI
- 검색: "LockedIn AI pricing funding traction 2026"
- 가격: [LockedIn AI Pricing](https://www.lockedinai.com/pricing) — $35-70/user/month(크레딧제/무제한 혼합), 무료체험(카드 불필요).
- 펀딩: [Crunchbase](https://www.crunchbase.com/organization/lockedin-ai) — 펀딩 라운드 없음(무펀딩). 2024년 창업, 직원 수 21명([Tracxn](https://tracxn.com/d/companies/lockedin-ai/__d8PPo3NimRqL-9zhBSH-_MhvSqUgeNoncqCjTksv8n4), 2026-04-30 기준).

### 시장 구조 관찰
- 검색: "G2 mock interview software category 2026", "11 Best AI Mock Interview Tools 2026" 등
- **"연습(practice)" 세그먼트**(Yoodli, Pramp, Exponent, Huru, InterviewBuddy, CleverPrep)는 **$8-20/mo** 저가 구독으로 수렴.
- **"실시간 어시스트(live-assist, 사실상 커닝)" 세그먼트**(Final Round AI $149/mo, LockedIn AI $35-70/mo)는 훨씬 높은 가격대 — 실제 면접 합격 여부가 걸려 있어 WTP가 급격히 상승하는 별도 메커니즘(윤리적으로 회색지대·일부 기업은 적발 시 실격 처리).
- 이 니치를 리뷰/비교하는 **SEO 콘텐츠 파밍 사이트가 최소 10곳 이상 확인됨**(favtutor, interviewsidekick, shadecoder, prospeo, saasworthy, articuler, techshark, groupify, resumehog, aceround, skillora, knoka 등) — "best AI interview tool" 키워드 자체가 이미 과포화된 SEO 레드오션.
- 출처: [11 Best AI Mock Interview Tools in 2026](https://favtutor.com/best-ai-mock-interview-tools-2026/), [Best AI Interview Prep Tools 2026](https://www.cleverprep.com/blog/best-ai-interview-prep-tools), [7 Best AI Mock Interview Platforms (2026 Ranked)](https://prachub.com/resources/7-best-ai-mock-interview-platforms-in-2026-ranked-by-real-engineers) (모두 2026, 최신)

---

## (3) 다크퍼널 — Reddit 등 커뮤니티 논의

**⚠️ Rule 1 접근 실패 — 아래 항목은 synthesis.md Rule1 체크리스트에도 등록됨:**
- `WebSearch(allowed_domains=["reddit.com"])` → API 400 에러: "The following domains are not accessible to our user agent" (reddit.com이 크롤러를 차단) — 2026-07-02
- `WebFetch("https://www.reddit.com/search/?q=...")` → "Claude Code is unable to fetch from www.reddit.com" — 2026-07-02
- `site:reddit.com` 쿼리형 WebSearch(2회, 서로 다른 문구) → 실제 reddit.com 링크 0건 반환(제목만 스치듯 언급되거나 무관한 결과) — 2026-07-02

**대체 확보한 2차 출처** (신뢰도 낮음 — Reddit 원문이 아닌 마케팅 블로그의 "Reddit이 이렇게 말한다" 요약이므로 인용 시 반드시 "2차 출처, 미검증" 표기):
- [AI Interview Assistant: What Reddit Actually Says in 2026 | OphyAI Blog](https://ophyai.com/blog/interview-tips/ai-interview-assistant-reddit) (2026, 날짜 불명확 — "오래됨" 아니나 발행일 미상)
  - 주장: "1회성 용도라면 ChatGPT로 충분(one-off use ChatGPT is fine); 진지한 준비라면 전용 툴이 돈값을 한다(dedicated tools pay for themselves)."
  - 언급된 추천 툴: Yoodli(연습용, "필러워드·페이싱·아이컨택 코칭에 특화"로 추천됨), Pramp(사람과 병행), Huru(2만+ 문제은행), Exponent(FAANG PM/SWE 특화).
- 이 출처는 OphyAI(자사 제품)의 마케팅 블로그이므로 **자사 제품 우호적 편향 가능성 있음** — 독립 데이터포인트로 카운트하지 않음(정성적 참고로만 사용).

**결론**: 다크퍼널 자발적 논의는 **직접 검증 실패**. 확보한 2차 정보는 "무료로 충분하다는 반응"과 "전용 툴이 가치있다는 반응"이 공존한다는 정도만 시사하며, 독립 데이터포인트 5개 요건을 충족하지 못함(§4-2 체크4). WTP 결론은 이 갭을 반영해 보수적으로 유지.

---

## (4) 구직시장 규모(다음 파일 `ai-interview-practice-market-sizing.md`에서 계산에 사용)

- [BLS Employment Situation Summary](https://www.bls.gov/news.release/empsit.nr0.htm) (2026-05/06 발표분, 최신) — 실업자 수 7.3-7.6M(월별 변동, Feb 2026 기준 7.6M), 채용공고(JOLTS) 6.9M(Feb 2026).
- [Job Search Statistics Report 2026 | Resume Genius](https://resumegenius.com/blog/job-hunting/job-search-statistics) (2026, 최신이나 일부 통계는 2023년치 인용 — 표기) — "In any given month during 2023 there will be an average of 12.4 million people searching for a job in the US, which includes 4.9 million unemployed Americans and 7.5 million currently employed job seekers." 평균 구직 소요기간 5개월.

## (5) 규제(참고, §5C)
- 검색: "EU AI Act job seeker interview practice tool candidate self-practice high risk classification"
- [Annex III: High-Risk AI Systems | artificialintelligenceact.eu](https://artificialintelligenceact.eu/annex/3/) — 고위험 분류는 **채용측(고용주)이 지원자를 스크리닝·순위·평가**하는 AI 시스템에 적용(Annex III Point 4). 후보자 자기 연습용 도구가 이 범주에 명시적으로 포함되는지는 검색 결과에서 직접 확인되지 않음 — **⚠️ 추론(가정)**: 본 제품은 후보자 본인이 자발적으로 사용하는 자기연습 도구이므로 "고용주의 채용 의사결정 도구"와는 별개로 저위험 취급될 가능성이 높으나, 이는 법률 자문으로 확정된 사실이 아님. 고위험 조항 적용 시점은 2026-08-02.
