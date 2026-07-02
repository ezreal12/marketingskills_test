# Exploding Topics 시장 기회 조사 — 종합 보고서

**세션:** 2026-07-01-indie-hacker-scan
**조사일:** 2026-07-01
**조사 도구:** Exploding Topics Pro (Semrush, `ko.semrush.com/app/exploding-topics/`), Playwright MCP로 직접 브라우징
**대상:** 1인 인디 해커 (제품 아이디어 없음, 시장 기회 발굴이 목적)
**보유 스킬:** 풀스택 웹 개발, 안드로이드 앱 개발, LLM 에이전트 개발, LLM 파인튜닝/양자화

---

## 1. 요약 (Executive Summary)

제품 아이디어가 전혀 없는 1인 개발자를 위해, Exploding Topics Pro의 **Trends Database 20개 카테고리 전체**와 **Meta Trends 9개 섹션**을 빠짐없이 훑어(Stage 0 Sweep) 후보를 발굴하고, 그중 **32개 후보**를 topic 상세 페이지까지 열어 지표를 확인(Stage 1 Triage)한 결과:

- **KILL 16개** — 대부분 "향후 전망(Forecast) = 하락"이 사유이거나, 이미 빅테크/유니콘이 장악한 시장.
- **SURVIVE 16개** — 이 중 **5개가 Stage 2 심화조사 최우선 후보**로 선정됨:
  1. **Ai framework** — LLM 에이전트 개발/거버넌스 툴링
  2. **Ai interview practice** — AI 모의면접 코칭 (음성/텍스트 에이전트)
  3. **Private llm** — 온디바이스/사설 LLM 호스팅 (파인튜닝·양자화 스킬 직결)
  4. **Programmatic seo** — 대량 페이지 생성 + LLM 콘텐츠 자동화
  5. **Offline ai** — 오프라인 AI 앱/디바이스 (Private llm과 밀접 연관)

공통점: (a) 아직 대기업이나 거액 펀딩 스타트업이 지배하지 않은 상대적으로 열린 시장, (b) 인디 해커의 LLM 에이전트/파인튜닝 스킬셋과 직접 매치, (c) Forecast=Growing 또는 Stationary(하락 아님).

모든 산출물은 **CLAUDE.md 규칙4(적대적 검증)**에 따라 페이즈마다 별도의 독립 검증 에이전트가 통과(PASS)시킬 때까지 재작업을 반복했다 — Stage 0는 3라운드, Stage 1은 5라운드 만에 최종 PASS. 검증 과정에서 실제로 여러 건의 데이터 오류(카테고리 오귀속, 반복 신호 과대/과소 집계 등)가 발견되어 전부 수정되었다(§6 참조).

**아직 완료되지 않은 것:** Stage 2(Mid-dive, ~10개로 압축)와 Stage 3(Deep-dive, 3-5개 최종 후보 + 리스크게이트 + 수요 검증)는 미착수. 이 보고서는 Stage 0+1까지의 결과다.

---

## 2. 배경 및 목적

- 조사 대상자는 특정 제품 아이디어나 시장 없이, Exploding Topics Pro를 활용해 "무엇을 만들지"를 처음부터 찾아야 하는 상황이었다.
- 사용된 방법론(`exploding-topics` 스킬)의 핵심 원칙: **"한 zone만 훑고 끝내지 않는다"** — Growth·Speed·Seasonality·Volatility·Sentiment·Forecast 6개 지표를 종합적으로 읽고, ET가 보여주는 것은 어디까지나 **관심(attention)·경쟁(competition)·자본(capital)**이며 **지불의사(WTP)는 별도로 검증**해야 한다는 것.
- 이 조사는 "Stage 0 Sweep(전수 훑기) → Stage 1 Triage(기계적 컷) → Stage 2 Mid-dive(중간 심화) → Stage 3 Deep-dive(최종 심화)"의 4단계 깔때기(Depth Ladder) 중 앞 2단계를 완료한 상태다.

---

## 3. 방법론

### 3.1 Stage 0 — Sweep (전수 훑기)
- Trends Database의 **20개 카테고리 전체**(Business, Technology, Beauty, Health & Wellness, Home, Entertainment, Fashion, Finance, Food & Beverage, Industry, Lifestyle & Culture, Retail, Productivity, Supply Chain & Logistics, Marketing, Cybersecurity, Human Resources, Legal, Real Estate, Workplace)를 대상으로, 카테고리마다 두 번의 패스를 실행:
  - **Pass A (회피 정찰)**: Growth=Exploding, Type=Brands — "이미 승자가 있는 곳"을 찾아 피하기 위함.
  - **Pass B (기회 사냥)**: Growth=Regular, Type=Non-Brands — "아직 브랜드가 없는 빈 자리"를 찾기 위함. 실제 기회는 대부분 여기서 나옴.
- **Meta Trends 9개 섹션**(Trending·Technology·Wellness·AI·Beauty·B2B·Food and Beverage·DTC·All Meta Trends)도 함께 스윕해 매크로 트렌드 서사와 하위 서브트렌드를 확인.

### 3.2 Stage 1 — Triage (기계적 컷)
- Stage 0에서 나온 후보 중 **32개**(교차-카테고리 반복 신호 최상위 19개 + 스킬셋 매치 단일-카테고리 standout 13개)를 선정해 topic 상세 페이지를 직접 열람.
- 각 후보마다 **5개 Key Indicator(Growth/Speed/Seasonality/Volatility/Sentiment) + 6번째 Forecast**를 스크린샷으로 실측 확인(선택값은 시각적으로만 표시되므로 DOM 텍스트만으로는 읽을 수 없음).
- **기계적 컷 규칙**: Forecast=Declining → 자동 탈락. 최강 조합 = Exploding+Exponential+Positive+Low Volatility+Low Seasonality.
- 추가로 SURVIVE 16개에 대해 **T-Score/MRS 데스크 프록시**(시장 타이밍 정량화, `opportunity-evaluation.md` §3 공식 기반)를 계산 — 단, 전체 T-Score 공식이 요구하는 DI·CAC-volatility 실측치는 1차 조사 없이는 구할 수 없어 계산 불가하다는 것이 참고자료 자체의 명시적 한계이며, MRS(1-10 스케일) 프록시만 계산했다.

### 3.3 품질 보증 (CLAUDE.md 규칙4 — 적대적 검증)
- 매 단계(Stage) 종료 시, **그 조사를 수행한 에이전트와 무관한 새 에이전트**를 띄워 "합격시키지 말고 결함을 찾아 떨어뜨리라"는 지시로 검증시켰다.
- 판정은 이진(PASS/FAIL)만 존재 — "조건부 PASS"는 금지. 데스크 리서치로 메울 수 있는 결함이 하나라도 남으면 FAIL.
- FAIL이 나오면 결함을 수정하고 다시 새 검증 에이전트를 띄우는 것을 반복 — **Stage 0는 3라운드, Stage 1은 5라운드** 끝에 PASS.

---

## 4. Stage 0 결과 — 20개 카테고리 + Meta Trends 전수 스윕

### 4.1 카테고리별 요약

| 카테고리 | Pass A | Pass B | 소프트웨어 기회 밀도 |
|---|---|---|---|
| Business | 90행 | 89행 | 중간 — AI 브랜드로 crowded |
| Technology | 89행 | 90행 | 중간 — Business와 대부분 겹침 |
| Beauty | 89행 | 30행 | **0건** — 100% 실물 DTC 뷰티 |
| Health & Wellness | 89행 | 60행 | 낮음 — 실물 서플리먼트+자금조달된 텔레헬스 |
| Home | 90행 | 30행 | **거의 0건** — 100% 실물 홈굿즈 |
| Entertainment | 90행 | 90행 | **높음** — Ai video editing/music generator 등 |
| Fashion | 90행 | 59행 | 거의 0건 — 실물 어패럴 |
| Finance | 90행 | 60행 | 중간 — AI 거버넌스/컴플라이언스 클러스터 |
| Food & Beverage | 90행 | 60행 | 낮음 — 97% 실물 CPG |
| Industry | 90행 | 60행 | 중간 — Ai rendering/framework/strategy |
| Lifestyle & Culture | 89행 | 88행 | 거의 0건 — 실물 DTC/웰니스 |
| Retail | 88행 | 90행 | 중간 |
| Productivity | 89행 | 88행 | **최고** — Ai note taking/Presentation Maker/editor 등 |
| Supply Chain & Logistics | 89행 | 40행 | 낮음 — 자본집약적 B2B |
| Marketing | 90행 | 85행 | **높음** — 교차-카테고리 확인 최다 페이지 |
| Cybersecurity | 90행 | 75행 | 중간 — pentest/voice detector/private llm |
| Human Resources | 86행 | 43행 | 중간 |
| Legal | 40행 | 33행 | 중간이나 자본집약 |
| Real Estate | 54행 | 21행 | 낮음 — 수직 SaaS로 crowded |
| Workplace | 90행 | 43행 | 중간 — HR과 상당 부분 겹침 |

### 4.2 Meta Trends 스윕
9개 섹션 중 AI(15/15)·Trending(7/7)·Wellness(6/6)는 전수 확인, Technology/B2B는 각 1건 깨진 링크(사이트 자체 버그, Rule1 기록), Beauty/Food and Beverage/DTC는 표본 확인 후 "100% 물리적 제품"으로 판단해 의도적 스코프 축소. **"All Meta Trends" 섹션(221개 카드)**은 클릭이 실제 네비게이션을 일으키지 않는 사이트 프론트엔드 버그로 상세 확보 불가 — 이름 레벨만 백업(`raw/meta-trends/00-library-landing.md`).

흥미로운 개발자 도구 신호(Stage 1엔 미포함, 후속 확장 후보): Qdrant(벡터DB), MLflow/ZenML/BentoML(MLOps), N8n/Apify/Retool(워크플로우 자동화), Cursor ai/Sourcegraph(AI 코딩), Whisper/Otter ai(음성 전사).

### 4.3 최종 확정 교차-카테고리 반복 신호 (규칙4 3라운드 검증 후 확정)

**독립 카테고리 4개(최다 반복):**
| 후보 | Volume/Growth | 카테고리 |
|---|---|---|
| Fractional COO | 2.9K/+7700% | Business·Industry·Retail·Productivity |
| Ai strategy | 5.4K/+3300% | Business·Retail·Supply Chain·Industry |
| Ai framework | 5.4K/+3000% | Business·Finance·Retail·Industry |
| Data security posture management | 1.3K/+3200% | Business·Technology·Finance·Cybersecurity |

**독립 카테고리 3개:**
| 후보 | Volume/Growth | 카테고리 |
|---|---|---|
| Ai video editing | 22.2K/+3700% | Business·Marketing·Entertainment |
| Ai visibility tool | 2.9K/+3300% | Technology·Health & Wellness·Finance |
| AI Due Diligence | 480/+2600% | Business·Finance·Legal |
| Digital nomad insurance | 590/+5000% | Business·Finance·Workplace |

**독립 카테고리 2개:**
Ai editor(201K/+6000%, Entertainment·Productivity) · Ai legal research(1.3K/+7300%, Technology·Legal) · Answer engine optimization(6.6K/+5500%, Technology·Marketing) · AI Recruitment Tools(2.4K/+5800%, Business·Workplace) · Ai interview practice(5.4K/+6200%, Business·HR) · Ai meeting assistant(4.4K/+4100%, Productivity·Workplace) · Fractional cto(4.4K/+6300%, Cybersecurity·HR) · Ai music generator(246K/+6300%, Entertainment·Marketing) · Ai Presentation Maker(110K/+6400%, Productivity·Marketing) · Vibe marketing(2.4K/+1550%, Business·Marketing) · Bio link(18.1K/+60%, Retail·Marketing — 성장률 최저라 포화 신호로 해석)

> ⚠️ 이 표는 **적대적 검증 3라운드를 거쳐 raw 데이터와 전수 대조된 최종본**이다. 최초 초안에는 "Ai legal research"·"Answer engine optimization"의 출처 카테고리가 틀리거나(Business로 잘못 기재됐으나 실제는 Technology), 서로 다른 용어(Ai rendering/Ai render/Ai 3d model)를 하나의 반복 신호처럼 묶어 카테고리 수를 부풀린 오류가 있었다 — 전부 발견·수정됨(§6 참조).

---

## 5. Stage 1 결과 — 32개 후보 기계적 컷

### 5.1 KILL 16개

| 후보 | 핵심 KILL 사유 |
|---|---|
| Fractional COO | Forecast=Declining |
| Data security posture management | Forecast=Declining, MS Purview 빅테크 겹침 |
| Ai video editing | Forecast=Declining, CapCut 지배 |
| Ai visibility tool | Forecast=Declining, **Semrush 자체 제품**(조사 도구 제공사와 직접 경쟁) |
| Ai legal research | Forecast=Declining, Westlaw/Casetext 자본집약 시장 |
| Answer engine optimization | Forecast=Declining, Volatility High(미디어 스파이크 의심) |
| Fractional cto | Forecast=Declining |
| Ai music generator | Forecast=Declining, Suno($125M+) 등 파운데이션모델 경쟁자 |
| Ai Presentation Maker | Forecast=Declining, Google Gemini/Adobe 빅테크 겹침 + Gamma($60M+) |
| Vibe marketing | Forecast=Declining, 제품 아닌 방법론 용어 |
| Ai video generator | Forecast=Declining, Sora/Veo/Runway 파운데이션모델 지배 |
| Prompt tuning | Forecast=Declining, Volume 최저(1.6K) |
| Ai voice detector | Forecast=Declining, Elevenlabs 유니콘 지배 |
| Cover letter generator | Forecast=Declining, Grammarly/Teal 지배 |
| Interior AI | Forecast=Declining, 단일기업 착시 리스크 |
| Jailbreaking ai | Forecast=Declining, Sentiment=Negative(유일), ToS위반 리스크로 전략적 배제 |

### 5.2 SURVIVE 16개 — 3단 티어

**최우선 티어 (열린 시장 신호 + 스킬셋 강매칭):**
1. **Ai interview practice** (5.4K/+6200%) — Forecast=Growing, 4/5지표 최강조합 일치. 리스크: Google Interview Warmup 무료 겹침, Yoodli/Final Round AI 펀딩 경쟁.
2. **Ai framework** (5.4K/+3000%) — Forecast=Growing, LLM 에이전트 개발/거버넌스 툴링과 강매칭. 리스크: LangChain 생태계 경쟁.
3. **Private llm** (2.9K/+2400%) — Forecast=Growing, 파인튜닝/양자화 스킬 직접매칭. Ollama/LM Studio는 부트스트랩 경쟁자.
4. **Programmatic seo** (4.4K/+5400%) — Forecast=Growing, 풀스택+LLM 콘텐츠 자동화 강매칭. 경쟁자 대부분 소규모.
5. **Offline ai** (9.9K/+2900%) — Forecast=Stationary, Private llm과 밀접 연관. 소규모 경쟁자만.

**중간 티어 (고관심이나 크라우디드 — Stage 2에서 니치 세분화 전제로만 진입 가치):**
6. **Ai editor** (201K/+6000%) — Volume 최대이나 Pixlr/Luminar/Canva/CapCut 등 레드오션.
7. **Ai note taking** (49.5K/+6100%) — Volume/Growth 배치 최강이나 Notion/MS Copilot/Apple 빅테크 겹침. (헬스케어/학생 세그먼트 분리 검토 가치)
8. **Ai meeting assistant** (4.4K/+4100%) — 사실상 준-KILL: Zoom/Teams/Meet 자체기능 + Otter/Fireflies/Avoma 경쟁 극심.
9. **AI Recruitment Tools** (2.4K/+5800%) — LinkedIn/Workday 빅테크 겹침 + 채용 규제 민감.

**약함 티어 (SURVIVE 최소 기준 통과, 저볼륨/오염/성숙시장):**
10. Ai strategy — 정보성 검색의도 우세 (파생 니치 "Ai Strategy Builder" 별도 검토 가치)
11. AI Due Diligence — 저볼륨(480), 다국어 검색어 오염
12. Digital nomad insurance — 보험 규제산업, 스킬셋 부적합
13. Bio link — Growth 최저(+60%), Linktree 유니콘 지배
14. Ai penetration testing — Breachlock 등 펀딩 경쟁자 (단, "agentic ai penetration testing" 파생어 급성장은 주목할 니치)
15. Ai personal trainer — Volume 최저권, CV/웨어러블 연동 필요해 스킬셋 매칭 불완전
16. Legal ai — Harvey AI 유니콘 지배, KILL된 "Ai legal research"와 사실상 동일 경쟁구도

### 5.3 T-Score/MRS 데스크 프록시 (시장 타이밍 정량화)

7개 신호(Search trend·Funding velocity·Competitive density·Customer sophistication·Infrastructure maturity·Media attention·Regulatory clarity)의 가중평균(1-10 스케일). **단, Search trend(검색량 실측치)만 100% 실측이고 나머지 6개 신호는 raw 데이터 맥락을 참고한 분석자 추정치임을 명시** — 절대 수치가 아닌 밴드(강함≥7/경계4-7/약함<4) 구분과 상대적 우선순위 참고용.

| 후보 | MRS | 밴드 |
|---|---|---|
| Ai framework | 6.7 | 경계(상위) |
| Ai meeting assistant | 6.5 | 경계(상위) ⚠️혼잡견인 |
| Ai interview practice | 5.9 | 경계 |
| Offline ai | 5.6 | 경계 |
| Private llm / AI Recruitment Tools | 5.5 | 경계 |
| Programmatic seo | 5.1 | 경계 |
| Ai penetration testing | 4.6 | 경계(하위) |
| Ai personal trainer / Ai strategy | 4.5 | 경계(하위) |
| AI Due Diligence | 4.3 | 경계(하위) |
| Digital nomad insurance | 4.0 | 경계/약함 경계선 |
| **Ai editor** | **8.6** | **강함 ⚠️ET역설** |
| **Ai note taking** | **7.8** | **강함 ⚠️ET역설** |
| **Bio link** | **7.2** | **강함 ⚠️ET역설(최고도)** |
| **Legal ai** | **7.1** | **강함 ⚠️ET역설** |

**🚨 ET Paradox(중요):** MRS "강함(≥7)" 4개(Ai editor·Ai note taking·Bio link·Legal ai)는 타이밍이 좋아서가 아니라 **Funding velocity·Competitive density가 이미 매우 높아서(=이미 crowded) 점수가 밀어올려진 것**이다. 특히 Bio link는 성장률이 +60%(전 배치 최저)인데도 MRS가 높게 나오는 것 자체가 "이미 성숙·포화된 시장"의 전형적 신호다. 반대로 최우선 티어 5개는 MRS 5-7의 "경계" 밴드지만 Funding velocity·Competitive density가 낮아 **실제로는 더 열려있는 시장**이다 — 이는 "지수만 보지 말고 구성요소를 봐야 한다"는 원칙을 그대로 보여준다.

---

## 6. 품질 보증 — 규칙4 적대적 검증 이력

### Stage 0 (3라운드, 최종 PASS)
- **라운드1 FAIL**: "Ai legal research"·"Answer engine optimization"의 출처 카테고리가 raw 데이터와 불일치(Business로 잘못 기재, 실제는 Technology).
- **라운드2 FAIL**: 수정 과정에서 신규 결함 발생 — "Ai rendering/Ai render/Ai 3d model"을 "2개 카테고리 반복"으로 표기했으나 실제로는 3개 용어 모두 각각 단일 카테고리에서만 관찰(반복 아님).
- **라운드3 PASS**: 최종 순위표 19개 행 전수 재대조 100% 일치 확인.

### Stage 1 (5라운드, 최종 PASS)
- **라운드1 FAIL**: T-Score/MRS 데스크 프록시가 완전히 누락되고 이 누락 자체도 미공시. Rule1 체크리스트에 슬러그 재확보 실패 6건 누락.
- **라운드2 FAIL**: MRS 방법론에서 일부 신호(Customer sophistication 등)가 근거수준 표시 없이 raw-직접인 것처럼 제시됨.
- **라운드3 FAIL**: "신호 단위로 16개 후보 전체에 동일한 근거수준 태그를 일괄 적용"하는 방법론 설계 자체가 후보별 예외를 계속 만들어냄(예: 경쟁자 언급 없는 후보에 경쟁밀도 점수가 채워짐).
- **라운드4 FAIL**: 핵심 방법론 문단은 수정됐으나 인접한 옛 "가정/한계" 문단이 구버전 그대로 남아 동일 결함 재노출.
- **라운드5 PASS**: 8개 후보 추가 전수 재확인 결과 잔존 결함 없음, §4-2 체크리스트 전 항목 달성.

**+ 진행 중 발생한 이슈**: Stage 1 배치 B 조사 도중 서브 에이전트가 1회 멈춤(스톨)이 발생했으나, 실시간 파일 백업(규칙5) 덕분에 10개 중 7개 데이터가 무손실 회수되었고 나머지는 후속 에이전트가 이어받아 완료.

---

## 7. 남은 갭 (다음 단계에서 채워야 할 것)

- **경쟁사 실측**: 현재 빅테크 겹침·펀딩 규모는 topic 페이지의 Related Trends/브랜드명 노출로 **추정**한 것이며, 실제 가격·트랙션·투자 라운드 확인은 Stage 2/3 대상(`competitor-profiling` 스킬로 수행 권장).
- **T-Score 완전판**: DI(수요 강도)·CAC-volatility 실측치가 없어 전체 T-Score 공식은 계산 불가 — 1차 조사(`customer-research`) 필요.
- **시장 규모(TAM/SAM/SOM)**: 미실시, Stage 3 대상.
- **WTP(지불의사) 검증**: ET는 관심/경쟁/자본만 보여줄 뿐 지불의사는 전혀 보여주지 않음 — G2/Capterra 리뷰, 채용공고 트렌드, Dark Funnel 커뮤니티 논의 등으로 별도 검증 필요(`customer-research` 스킬).
- **Meta Trends "All Meta Trends" 섹션**(221개 카드)은 사이트 버그로 상세 미확보 — 이름 레벨만 존재.
- **Stage 0 "제외" 목록**(Qdrant/N8n/Cursor ai 등 개발자도구 클러스터, Ai calorie counter, Ai room planner 등)은 의도적으로 이번 라운드에서 다루지 않은 후속 확장 후보.

---

## 8. 다음 단계 권고

1. **Stage 2 Mid-dive**: 최우선 티어 5개(+중간 티어 4개, 니치 세분화 조건부)에 대해 (a) Channel Breakdown 스크린샷, (b) Related Trends 추가 탐색(파생 니치), (c) 15년 타임프레임으로 구조적 트렌드 vs 유행 확인, (d) 경쟁사 가격/트랙션 약식 확인.
2. **Stage 3 Deep-dive**: 3-5개로 최종 압축 후 §5·§6 프레임워크(가중치 스코어링, 블랙스완 리스크게이트, WTP 크로스체크) 적용.
3. 특히 **Ai framework, Private llm, Offline ai** 3개는 서로 밀접하게 연관된 "로컬/사설 LLM 인프라" 영역이므로, Stage 2에서 이 세 개를 하나의 통합 제품 방향(예: "인디 개발자를 위한 사설 LLM 배포·파인튜닝 플랫폼")으로 묶어 평가하는 것을 고려할 가치가 있다 — 인디 해커의 핵심 스킬셋과 가장 직접적으로 맞아떨어지는 조합이다.

---

## 9. 부록 — 세션 파일 및 원본 데이터 위치

**세션 루트:** `/home/siusiu/marketingskills_test/exploding-topics/sessions/2026-07-01-indie-hacker-scan/`

| 파일/폴더 | 내용 |
|---|---|
| `progress.md` (192줄) | 전체 작업 실시간 로그 — 각 카테고리/후보 착수·완료 타임스탬프, 검증 라운드별 상태 |
| `synthesis.md` (693줄) | 전체 조사 결론, Rule 1(접근실패) 체크리스트, Rule 4(적대적 검증) 전체 라운드 기록, 최종 순위표, MRS 표 |
| `raw/db/` (144개 파일) | Trends Database 20개 카테고리 × Pass A/B 원본 스냅샷 및 정제 데이터 |
| `raw/meta-trends/` (46개 파일) | Meta Trends 9개 섹션 원본 스냅샷 |
| `raw/topics/` (111개 파일) | Stage 1 Triage 32개 후보의 topic 상세 페이지 원본(스냅샷+스크린샷+판정 근거) |

세션 디렉토리 총 용량: 약 30MB. 이 보고서 자체 경로:

**`/home/siusiu/marketingskills_test/exploding-topics/sessions/2026-07-01-indie-hacker-scan/REPORT.md`**
