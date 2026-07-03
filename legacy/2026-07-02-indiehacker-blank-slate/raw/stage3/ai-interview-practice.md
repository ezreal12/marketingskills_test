# Stage 3 Deep-Dive — Ai interview practice (Human Resources) — 2026-07-03

## 임무: $10M 미달 판정 재확인 + 빅테크 로드맵 겹침(§5A#2) 확인

### 1. Method D 재확인 — Final Round AI $10M 미달 여전히 유효한가

**WebSearch 확인 (접근일 2026-07-03):**
- Final Round AI: "총 $6.88M 1 Seed round, 2025-01-30, Soma Capital·Level One Fund 등 23개 투자자 중 5개 확인(AltaIR Capital, Goodwater Capital, Hacker Fellowship Zero, Hico Ventures, Level One Fund)." (출처: [PitchBook](https://pitchbook.com/profiles/company/552639-34), [Tracxn](https://tracxn.com/d/companies/finalroundai/__jExsq_yeYZhlcwnffrolaaPsPaK8ZXTi3dPNjZJHLJE/funding-and-investors))
- **2026-07-03 기준 Series A 없음** — Seed 이후 추가 라운드 확인 안 됨. → **$10M 미달 판정 유효, Method D PASS 유지**.

**경쟁사 전체 재점검:**
| 경쟁사 | 펀딩 | 판정 |
|---|---|---|
| Final Round AI | $6.88M Seed (2025-01) | $10M 미달 |
| Cluely | **$20.3M 누적(Seed $5.3M + Series A $15M from a16z, 2025)**, 밸류 $120M | **$10M+ 돌파 확인** — 단, Cluely는 실시간 화면/오디오 캡처 기반 "라이브 인터뷰 컨닝" 포지셔닝(Whisper Mode 유사)이라 "면접 사전연습(practice)" 각도와는 제품 각도가 다름(연습 vs 실전 실시간 어시스트) |
| Interviewing.io | 총 $13M (Seed $3M + Series A $10M, 2021-10) | **$10M+ 돌파했으나 2021년 라운드로 오래됨(5년 전)**, 이후 추가 펀딩 미확인 — 기술면접(코딩) 전담, 일반 행동면접 연습과 각도 다름 |
| Pramp | Exponent(TryExponent.com)에 2021-11-18 인수됨, 이후 Exponent 산하 운영 | 인수 후 별도 펀딩 라운드 불명확 |
| OphyAI | **부트스트랩(자체자금), VC펀딩 없음** 확인 — "$9/mo, no credit card" 저가 포지셔닝 | $10M 미달 |

**출처**: [Tracxn Cluely](https://tracxn.com/d/companies/cluely/), [Yahoo Finance Cluely $15M a16z](https://finance.yahoo.com/news/cheat-everything-viral-ai-startup-084635471.html), [VC Journal interviewing.io $10M Series A](https://www.venturecapitaljournal.com/interviewing-io-procures-10m-series-a/), [Exponent Pramp acquisition](https://www.tryexponent.com/blog/pramp-joining-exponent), [OphyAI vs Final Round AI 비교](https://ophyai.com/blog/career-advice/ophyai-vs-final-round-ai-comparison)

**Method D 재판정**: Cluely($20.3M)와 Interviewing.io(누적 $13M, 단 2021년)가 $10M 문턱을 넘는 것으로 **신규 확인됨**. 그러나:
- Cluely는 "연습(practice)"이 아닌 "실전 라이브 컨닝 어시스트" 각도 — 원래 후보가 겨냥한 "면접 연습/시뮬레이션" 세그먼트와 **다른 제품 각도**(§4-2B 원칙: 펀딩받은 경쟁사는 그 경쟁사가 점유한 좁은 각도만 막는다).
- Interviewing.io의 $10M은 5년 전(2021) 라운드로, 이후 신규 대형 펀딩 없이 기술면접(코딩) 니치에 정체된 것으로 보임 — "면접 연습" 전체 시장에 대한 최근 자본 유입 신호로 보기 어려움.
- **결론: Method D는 "PASS-경계"로 하향 조정** — 원 판정("Final Round AI만 확인, PASS 유지")은 **불완전했음**(Cluely·Interviewing.io의 $10M+ 이력을 놓침). 그러나 두 경쟁사 모두 "사전 연습" 핵심 각도가 아닌 인접 각도(라이브 어시스트/기술면접 전담)를 점유하고 있어 **"일반 행동면접 연습(behavioral mock interview practice)" 각도 자체는 여전히 $10M+ 전담 경쟁사 미점유** — 조건부 PASS 유지하되 경쟁 강도는 원래 판정보다 높게 재평가.

### 2. §5A#2 빅테크 로드맵 겹침 — LinkedIn AI 인터뷰 코칭 기능 확인

**신규 발견 (매우 중요)**: LinkedIn은 이미 소비자 대상 AI 인터뷰 연습 기능을 **정식 출시**했다.

- **LinkedIn Interview Prep AI** (공식 제품 페이지: https://www.linkedin.com/products/linkedin-interview-prep-ai/) — "LinkedIn's AI interview prep is a new generative AI feature that uses existing LinkedIn job postings to create a short, personalized mock interview." 특정 채용공고 기반 맞춤 모의면접 생성 + 답변 후 AI 피드백(속도/분당 단어수/filler words/민감 표현 분석).
- **가용 범위**: "rolling out soon in English to all premium subscribers" — LinkedIn **Premium 구독자 대상 번들 제공**(별도 결제 아님), 데스크톱 우선.
- 별도로 **LinkedIn Hiring Pro의 AI 스크리닝 인터뷰**(2026-03-12부터 테스트, 채용담당자용, 지원자용 아님)와 **LinkedIn 자체 채용 루프에 AI 코딩 라운드 도입**(리크루팅 담당 관점)도 확인됐으나 이는 채용사(고용주) 대상 기능이라 "면접 연습(jobseeker practice)" 세그먼트와는 별개.

**출처**: [LinkedIn Interview Prep AI 제품페이지](https://www.linkedin.com/products/linkedin-interview-prep-ai/), [LinkedIn Help - Get instant AI feedback](https://www.linkedin.com/help/linkedin/answer/a549539), [aiandyou.org 체험기](https://aiandyou.org/workforce/i_got_an_early_look_at_linkedins_new_ai_job_interviewer_it_told_me_how_to_stop_rambling/), [LinkedIn Help - AI interviews on LinkedIn](https://www.linkedin.com/help/linkedin/answer/a10376002)

### §5A 판정: **PARTIAL HIT** (전체 오디언스 아닌 세그먼트 한정)

opportunity-evaluation.md §5A의 "Partial vs. full hit" 원칙 적용:
- **노출된 세그먼트**: "LinkedIn에 지원한 특정 채용공고에 대한 일반/행동 면접 연습을 원하고, LinkedIn Premium(유료 구독, $29.99~39.99/mo 수준)을 이미 보유한 사용자" — 이들에게는 LinkedIn 자체 기능이 무료(번들)로 제공되므로 별도 유료 도구의 WTP가 잠식됨.
- **비노출(보호된) 세그먼트**:
  1. **기술/코딩 면접 연습** — LinkedIn 소비자용 기능은 일반 행동면접 중심이며, 코딩 모의면접은 Pramp/Interviewing.io/Final Round AI의 핵심 영역으로 남음(LinkedIn의 AI코딩 라운드는 LinkedIn 자체 채용에만 적용, 일반 소비자 연습 도구 아님).
  2. **라이브 실전 어시스트(코파일럿)** — Cluely·OphyAI Whisper Mode 같은 "실시간 답변 힌트" 각도는 LinkedIn 기능(사전 연습·녹화 후 피드백)과 다름.
  3. **LinkedIn 미가입/비Premium 사용자, LinkedIn 외부 채용공고 지원자** — LinkedIn 기능은 LinkedIn 채용공고에 한정, 타 채용플랫폼(Indeed 등) 지원자는 커버 안 됨.
- **판정**: PARTIAL HIT — 전체 오디언스 폐기 사유 아님. SUBTRACT 랜드마인으로 반영(−10, "일반 행동면접 연습 + LinkedIn Premium 사용자" 서브세그먼트가 크게 잠식되나 기술면접·라이브어시스트·비LinkedIn 사용자 세그먼트는 보호됨).

### ADD/SUBTRACT 스코어링

| 차원 | 가중치 | 점수(1-10) | 근거 |
|---|---|---|---|
| WTP | 25% | 8 | Final Round AI $148/mo(OphyAI 비교), OphyAI $9/mo, Interviewing.io 유료, Cluely $20.3M 조달 — 상업적 지불의사 다수 확인 |
| 유통접근성 | 20% | 8 | LinkedIn 최장, r/cscareerquestions·r/jobsearchhacks·r/recruitinghell 등 다수 서브레딧(수백만 멤버) 활발 |
| 경쟁공백 | 20% | 4 | Pramp/Interviewing.io/Final Round AI/Cluely/OphyAI 5개 실제 경쟁사 확인 + LinkedIn 신규 진입 — 크라우디드, 원판정보다 하향 |
| 1인적합성 | 15% | 6 | LLM API 래핑 가능(음성/영상 파이프라인 필요, 중간 복잡도) |
| 타이밍 | 10% | 4 | 성장은 지수적(ET Volume 5.4K +6200%)이나 LinkedIn의 신규 진입은 카테고리가 이미 대형 플랫폼 관심권에 들어왔다는 "늦은 타이밍" 신호(ET Paradox) |
| 고통빈도×강도 | 10% | 8 | 구직자 다수·반복 지원, 커리어 결정적 — Sweet Spot(빈도High×강도High). 2026 시장: 평균 42개 지원당 1개 면접, 인터뷰 도달률 2.4%(ZipRecruiter/HR자료) — 경쟁 심화가 오히려 코칭 수요 강화 |

가중합: 8×.25+8×.2+4×.2+6×.15+4×.1+8×.1 = 2+1.6+0.8+0.9+0.4+0.8 = **6.5 → 65/100(사전)**

SUBTRACT: LinkedIn 빅테크 로드맵 부분히트(−10) → **65 − 10 = 55/100**

### 밴드 판정: **HOLD (50-70)** — 원래 Stage2 "확인/강한 데이터"에서 하향 조정. 딥다이브 우선순위는 아니나 즉시 REJECT도 아님. LinkedIn 진입과 Cluely $20.3M을 반영한 재평가 결과, "일반 행동면접 연습" 각도보다 **"기술/코딩 면접 연습" 또는 "라이브 실전 코파일럿" 각도로 재포지셔닝**하는 것이 LinkedIn·Cluely 노출을 피하는 경로로 보임(단, 후자는 Cluely가 이미 $20.3M으로 점유 — 전자인 코딩 면접이 상대적으로 더 열려있음, Interviewing.io의 자본이 오래됐고 정체된 정황).

### 리스크게이트 전체 판정
- **5A**: PARTIAL HIT (위 상세)
- **5B (API의존도)**: 중간 위험 — LLM API(OpenAI/Anthropic류) 의존 가능성 높음, 멀티모델 추상화층으로 완화 가능. 자체 스코어 미부여(SUBTRACT 아님, 설계단계 고려사항으로 기록).
- **5C (규제분류)**: 낮음 — 커리어코칭/생산성 소프트웨어로 최소위험 카테고리(고용결정 자체를 내리는 게 아니라 지원자 개인의 연습도구). 채용 AI(고용주가 지원자를 스코어링하는 도구, 예: HireVue류)와는 규제노출이 다름 — 이 후보는 "지원자가 자율 사용하는 연습도구"라 EEOC/AI고용법 규제(고용주용 자동화 채용결정 도구 대상)의 직접 타깃이 아닐 가능성 높음. PASS.
- **5D (방어가능성)**: 약함(features-only는 클론 가능) — 채용공고 특화 맞춤화, 실사용자 피드백 데이터 누적(어떤 답변이 실제 합격으로 이어졌는지 아웃컴 데이터)이 모트가 될 수 있음 — 단, 아직 미검증.

### 수요크로스체크
- **G2/Capterra**: Final Round AI G2 페이지 직접 fetch 시도 → **403 Forbidden**(규칙1 대상). WebSearch로 확인된 정성 정보: "Reviewers mostly praise Final Round AI for interview prep... however some users mention high pricing, lag, confusing charges" — 리뷰 존재 자체가 활성 구매평가 신호(§6 G2/Capterra 원칙), 단 정확한 리뷰 수·증가추세는 확보 실패.
- Interviewing.io도 G2 페이지 존재 확인(`g2.com/products/interviewing-io/reviews`)되나 구체적 리뷰수는 미확보.
- **구인공고**: 이 후보는 B2C(구직자 개인 지불)이라 "구인공고 트렌드"는 직접 적용 어려움 — 대신 관련 프록시로 "Interview Coach" 프리랜서 구인 데이터 확인: ZipRecruiter 시급 $15.87~20.67, 커리어코치 수요 우상향 서술(HR Dive, BambooHR 2026 자료) — 간접 수요 신호.
- **다크퍼널**: r/cscareerquestions·r/jobsearchhacks·r/recruitinghell — Stage2에서 이미 강하게 확인, 재확인 불필요.

### 시장규모
- Top-down: IBISWorld(1차) US Job Training & Career Counseling $16.9B(2024)/$19.8B(2026) — Stage2 확보분 재사용.
- Bottom-up 재계산: 72만+명 모의면접 시뮬레이션 사용자(Stage2 확보) × 평균 $15/mo(OphyAI $9~Final Round AI $148 사이 저가쪽 가중평균, 보수적) × 12개월 = 약 **$1.3억(≈$130M)/년 SAM 상한**(전원 유료전환 가정 시 이론적 상한, 비현실적).
- Top-down과 직접 비교: $19.8B 전체 커리어서비스 중 인터뷰코칭이 세션시간의 22% → 약 **$4.4B** 규모의 인터뷰코칭 하위시장 추정(단순 비율 적용, ⚠️가정: 시간비중=매출비중 가정은 근사치).
- **±15% 수렴 여부**: bottom-up($130M 상한)과 top-down 하위시장 추정($4.4B) 사이 큰 괴리(bottom-up이 top-down의 약 3%) — 이는 모순이 아니라 "인디해커 1인이 포착 가능한 현실적 점유율은 전체 하위시장의 일부"라는 정상적 관계. **엄밀한 ±15% 수렴 테스트는 성립 불가**(단위가 다름: 하나는 이론적 최대 SAM, 하나는 시장 전체 규모) — 이 한계를 명시적으로 기록.
- 시장규모 1차 소스 확보: **YES** (IBISWorld + BLS, §7 화이트리스트 소스, Stage2에서 이미 확보).

### 신규 발견된 핵심 반증/보강 신호
1. **반증(신규, 중요)**: LinkedIn이 이미 AI 인터뷰 연습 기능을 정식 출시(Premium 번들) — 원래 Stage2/배치D2 판정("Method D PASS, 경쟁 존재하나 소규모")은 Final Round AI 펀딩만 확인했을 뿐 **빅테크 로드맵 겹침(§5A#2)을 확인하지 않은 절차 누락**이었음. 이번 Stage3에서 처음 확인됨.
2. **반증(신규)**: Cluely($20.3M)·Interviewing.io($13M, 2021)도 $10M 문턱을 넘는 것으로 확인 — Stage2가 Final Round AI 하나만 확인하고 "PASS"로 종결한 것은 경쟁사 전수조사가 불완전했음을 시사.
3. **보강**: 2026년 구직 경쟁 심화(평균 42개 지원당 1개 면접, 2.4% 도달률) — 인터뷰코칭에 대한 수요압박이 오히려 강화되는 신호(가격탄력적 니치일 가능성 낮음).

### 접근 실패 목록 (규칙1)
- [ ] `https://www.g2.com/products/final-round-ai/reviews` — Final Round AI G2 리뷰수·평점·증가추세 확인 목적 — WebFetch HTTP 403 Forbidden — 2026-07-03

### 최종 판정
**HOLD (55/100)** — 원 Stage2 "확인/강한 데이터"에서 하향 조정. 딥다이브 진행 시 "일반 행동면접 연습"보다 "기술/코딩 면접 연습" 또는 채용공고 아웃컴 데이터 기반 차별화 각도를 우선 검토 권고. LinkedIn 노출과 Cluely/Interviewing.io 펀딩 재확인이 Stage2 대비 리스크를 상향 조정시킴.
