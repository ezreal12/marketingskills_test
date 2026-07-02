# 규칙4 적대적 검증 라운드 1 — SparkToro 17개 후보 목록

- 검증일: 2026-07-02
- 검증자: 신규 general-purpose 에이전트(fork 아님, 오케스트레이터 컨텍스트 미상속)
- 대상 파일: `raw/sparktoro/phase-plan-and-candidates.md`(17개 후보 목록 전체)
- 대조 파일: `synthesis.md`(1844행), `progress.md`(365행), `raw/db/*.md`, `raw/topics/*.md`
- 원칙: 기본값 FAIL. 결함 없음을 검증자가 직접 증거로 입증해야 PASS. 조건부 PASS 없음.

---

## 0. 사전 확인

- `date +%F` → 2026-07-02 (하드코딩 아님, 확인).
- `grep "1차 심층 재검토\|2차 비판적 검토" synthesis.md` → **0건.** phase-plan-and-candidates.md가 주장하는 대로, 17개 후보 발굴·분류 작업 자체가 synthesis.md에 규칙4 형식(PASS/FAIL 이진판정)으로 한 번도 기록된 적이 없음을 직접 재확인. 이번이 최초의 정식 규칙4 적용이다.

---

## 1. 체크리스트 10개 항목 판정

### 1. 목적 달성도 — **부분 달성**
페이즈 목적("SparkToro로 검증할 만한 신뢰할 수 있는 오디언스 후보 목록 확보")을 하위 목표로 분해:
- (a) ET Stage0-3 조사 결과에서 후보 재발굴 — 달성(9개+8개=17개 산출).
- (b) 각 후보의 근거가 실제로 원문과 일치 — **미달**(아래 §2-1, §2-4에서 다수의 인용 오류·왜곡 발견).
- (c) "확인됨/과장됨" 분류가 신뢰할 만함 — **미달**(§2-4에서 "확인됨" 그룹 내부에도 같은 유형 결함 발견).
- (d) 방법론(A~E) 전부 실행 또는 미실행 사유 명시 — 부분 달성(방법E 드롭은 솔직히 기록됐으나, "왜 드롭했는지" 사유는 없이 "완전히 드롭됨"이라고만 적혀 있어 재발 방지책이 없음).

### 2. 근거 최신성 — **부분 달성**
핵심 근거(r/LocalLLaMA 762K, WWDC 2026, EU AI Act 2026-08 등)는 대부분 2026-06~07 최신 자료로 뒷받침됨. 단, "확인됨/과장됨" 판정의 근거인 synthesis.md 자체 서술은 2026-07-01/02 작성으로 최신이나, **판정 근거로 인용된 원문 줄번호가 실제로 다른 내용을 가리키는 경우**(§2-1, §2-4) 최신성과 무관하게 근거 자체가 무효.

### 3. 표본 적합성 — **부분 달성**
대부분의 후보가 실제 ET raw 데이터(Pass A/B 행, topic detail 페이지)에서 파생됐다. 단, 후보 3("인디해커/솔로 SaaS 창업자")는 원문이 실제로는 "IndieHackers.com 포럼 게시물"을 프로그래매틱 SEO의 수요 크로스체크 출처로 쓴 것이지, "인디해커 자신을 오디언스로 검증한 근거"가 아니다(§2-1 상세). 즉 이 후보의 표본 자체가 잘못 구성됨.

### 4. 표본 크기 — 대체로 해당없음(발굴 단계)이나, 검증 지시에 따라 "원문 인용 개수 = 여러 건" 주장 검토:
- 후보 1(r/LocalLLaMA)의 "구독료 없음을 선호 이유로 명시" 근거는 synthesis.md 1355행 WTP 테이블 행 1건 + 1392행 다크퍼널 요약 1건, 사실상 동일 조사(Stage3 Private llm demand-check)에서 나온 서술의 반복 인용이다. 완전 독립된 2건이 아니라 **같은 조사 결과를 두 군데서 인용한 것**으로 부풀림 소지가 약간 있음(치명적이진 않으나 §5 데이터 독립성과 연결).

### 5. 데이터 독립성 — **미달**
후보 3의 인용(§2-1)은 명백한 오귀속이며, 후보 14(AEO/GEO)의 "3개 카테고리 교차"는 synthesis.md 자체가 이미 라운드1 검증에서 "2개(Technology+Marketing)"로 정정한 사실을 무시하고 옛 오류 수치(4개→3개로 다운그레이드된 중간 버전)를 다시 끌어쓴 것으로 보인다(§2-2 상세) — 이미 알려진 부정확한 카운트가 재사용됨.

### 6. 시장 규모 — 해당없음(발굴 단계, 생략).

### 7. 경쟁사 깊이 — 해당없음(발굴 단계, 생략). 단, 후보 10(헤드리스CMS)의 "HOLD 사유가 raw 미확인 추정" 주장은 실제로는 8개 경쟁 CMS가 raw로 직접 확인된 강한 근거였음(§2-3) — 경쟁사 깊이를 오히려 과소평가해 후보를 부당하게 부활시키려는 근거로 씀.

### 8. 확증편향/반대신호 — **미달(핵심 결함)**
"확인됨 6개 / 과장됨 3개" 분류 기준의 일관성을 검증 지시대로 재확인한 결과:
- "확인됨" 그룹에 속한 후보 3(인디해커)이 실제로는 원문 오귀속이라는, "과장됨" 그룹과 **동일한 유형의 결함**을 갖고 있다. 즉 분류 기준 자체가 편향되어 있다 — "내가 유망하다고 이미 생각한 후보는 관대하게 확인됨으로, 이미 버릴 후보는 엄격하게 과장됨으로" 분류했을 가능성을 배제할 수 없다.
- 반대로 "과장됨"으로 분류된 후보(AI 채용툴)의 원문(`raw/topics/ai-recruitment-tools.md`)을 직접 읽어보면 "상업성(툴 쇼핑) 검색의도 우세"라는 명확한 문장이 있는데도 phase-plan은 "일반 정보성 검색일 뿐"이라 반대 방향으로 서술을 왜곡했다(§2-4). 즉 이 후보를 죽이기 위해 원문의 상업적 신호를 과소평가하는, "과장됨" 판정 자체에도 반대 방향의 왜곡이 있다.
- 종합: 확증편향 색출 결과 **양방향 왜곡**(유리한 후보는 근거 부풀리기/오귀속, 불리한 후보는 근거 축소)이 모두 발견됨 — 명백한 미달.

### 9. 출처 추적성 — **미달(핵심 결함)**
아래 §2 "직접 재현" 결과, 17개 후보 중 최소 4개(후보 3, 10, 14, 그리고 AI채용툴 부분적으로)에서 인용된 synthesis.md 줄번호·내용이 실제 원문과 불일치하거나 원문의 결론을 반대 방향으로 왜곡. ET Stage3가 "숫자 미전파·감사추적 누락" 등으로 12라운드를 거친 것과 동일한 유형의 결함이 이 목록에도 실재한다는 오케스트레이터의 우려가 사실로 확인됨.

### 10. 갭 명시 — **부분 달성**
방법B(ET 재스윕 미실행)·방법E(경쟁사 인접 틈새, 완전 드롭)·Pass A/B 비중 미계산·Method D 미통합 등은 phase-plan-and-candidates.md와 synthesis.md 양쪽에 솔직하게 "⚠️ 실행 안 됨"으로 기록되어 있음(정직한 갭 공개, 높이 평가). 단, **"확인됨/과장됨" 분류 자체의 신뢰성 문제"는 갭으로 전혀 명시되지 않고 오히려 "6개 확인됨"이라 확정적으로 서술**되어 있어, 정작 이번 검증에서 드러난 가장 심각한 갭은 자체적으로 인지되지 못했다.

---

## 2. "특별히 직접 재현할 것" 5개 항목 실행 결과

### 2-1. 원문 대조 전수조사 (17개 후보 인용 줄번호 전수 Read)

Read한 파일: synthesis.md(라인 1~30, 220~280, 400~430, 925~955, 1140~1170, 1240~1400), raw/db/finance-passB.md, raw/topics/headless-cms.md, raw/topics/ai-recruitment-tools.md, raw/topics/legal-ai.md, progress.md(라인 1~365).

핵심 발견:

| 후보 | 인용 위치 | 실제 원문 내용 | 판정 |
|---|---|---|---|
| 1. r/LocalLLaMA | synthesis.md 1355-1356, 1392행 | WTP 테이블에 "구독료 없음" 선호 언급 확인(1355), 762K 회원 실측 확인(1356), 다크퍼널 절에 762K+HN+OpenAI ToS 반발+Ollama 175K 언급(1392) — **원문과 일치** | 정확 |
| 2. Workflow automation SMB | synthesis.md 1157-1158행 | Zapier 고객 55%가 50인 미만, 76% 매출 $50M 미만, NO-GO는 점수(41.5<50) 문제이지 세그먼트 반증 아님이라는 서술이 정확히 존재 — **원문과 일치** | 정확 |
| **3. 인디해커/솔로 SaaS 창업자** | synthesis.md 1251행 | **불일치.** 1251행은 Programmatic seo Stage3 §6 수요크로스체크의 "3번째 발견" 항목으로, "IndieHackers.com 포럼에 pSEO 관련 자발적 게시물이 다수 있다"는 내용이다. 이는 **인디해커라는 오디언스 자체를 검증한 근거가 아니라, 인디해커 커뮤니티를 프로그래매틱 SEO 수요의 다크퍼널 증거로 활용한 것**이다. "인디해커/솔로 SaaS 창업자"를 별도 오디언스 후보로 세우면서 이 줄을 근거로 드는 것은 원문의 문맥을 오귀속한 것 | **오류** |
| 4. Obsidian PKM | synthesis.md 937행 | "obsidian ai note taking"(+4900%, 최고성장 파생어), Obsidian이 ET상 부트스트랩/소규모라는 서술 확인 — **원문과 일치** | 정확 |
| 7. 기업 AI 거버넌스/컴플라이언스 | raw/db/finance-passB.md:77, synthesis.md:260 | finance-passB.md:77 요약문에 "AI-governance/AI-compliance software terms... low apparent brand saturation" 확인. synthesis.md:260에 "Ai governance/Ai governance framework/Ai regulations/Data security posture management... 아직 브랜드 미포화" 확인 — **원문과 일치**(단 "4대 사망 후보와 완전 무관"이라는 강한 주장은 별도 검증 안 됨 — Stage1 스코프 제외는 사실이나 "4대 사망 후보 무관"은 phase-plan의 해석적 부가 서술) | 대체로 정확, 해석 부가 |
| 8. LLM 양자화 연구자 | synthesis.md 946행 부근 | "Quantization — 15년그래프 배치E 2위 구조적 신호, 물리/화학 다의어 오염, Neural Magic $55M/Series A" — **원문과 일치** | 정확 |
| 9. MLOps/벡터DB | synthesis.md 22행 | Batch D "mlops platform"/"model serving" 검색 로딩 무한 실패 확인 — **원문과 일치**(도구 장애로 판정불가, 내용 나쁨과 무관) | 정확 |
| 10. 헤드리스CMS+Supabase | raw/topics/headless-cms.md:41 | **왜곡.** 41행 이하는 실제로 "Related Trends 3페이지 전체 소진 결과 8개 경쟁 CMS(Strapi/Payload/Contentstack/DatoCMS/Directus/Storyblok/Wagtail+Sanity)가 raw로 직접 확인됨"이라는, **매우 근거가 탄탄한 HOLD 판정**이다. phase-plan이 주장하는 "HOLD 사유가 raw 미확인 추정일 뿐"은 사실과 반대다 | **오류(반대방향 왜곡)** |
| 12. 디지털 노마드 | synthesis.md 272, 415행 | 272행 "Digital nomad insurance: Business, Finance — 2개 독립 카테고리", 415행 "SafetyWing, Digital nomad insurance — Digital Nomad Services — 3개 이상 카테고리 교차 확인" — **원문과 일치**(다만 272와 415가 "2개"와 "3개 이상"으로 서로 다른 숫자를 말하고 있어 인용 자체 내부에 약한 불일치가 존재하나 phase-plan은 이를 지적하지 않음) | 대체로 정확, 내부 불일치 미언급 |
| 13. 로컬 LLM 추론 인프라 | synthesis.md:23 | "local llm inference"/"local llm" 검색 시 "No results found" 0건 확인, Offline ai가 사실상 커버 중이라는 해석 확인 — **원문과 일치** | 정확 |
| **14. AEO/GEO 실무자** | synthesis.md 227-228행 | 227-228행 자체는 "Ai visibility tool"(Technology+Health&Wellness 교차, GEO/AEO 툴링)과 "Answer engine optimization"(Jailbreaking ai와 병기)을 나열한 것으로 원문 텍스트 자체는 존재하나, **phase-plan이 주장하는 KILL 사유("Semrush 자사 제품과 경쟁")는 실제로는 "Ai visibility tool"의 KILL 사유(라인 449: "Forecast=Declining, Semrush 자체 제품")이지 "Answer engine optimization"의 KILL 사유가 아니다.** AEO의 실제 KILL 사유는 라인 451 "Forecast=Declining, Volatility High(미디어 스파이크 의심)"이다. 또한 "3개 카테고리 교차 최강 신호"라는 주장도 틀렸다 — synthesis.md가 자체적으로 이미 라운드1 검증(45, 64, 104, 177, 312, 367행)을 거쳐 Answer engine optimization은 **Technology+Marketing 2개**로 정정했는데, phase-plan은 이 정정을 무시하고 옛 오류 수치를 재사용했다 | **오류(두 개 서로 다른 토픽의 KILL 사유를 뒤섞음 + 이미 정정된 카운트를 재사용)** |
| 15. ⚠️소형 로펌 Legal AI | raw/topics/legal-ai.md | "Harvey AI 등 유니콘 지배"는 원문과 일치(legal-ai.md:28,31). "소형 로펌은 비어있다"는 추론이라는 phase-plan의 자기 경고(⚠️)는 타당함 — 원문 어디에도 "소형 로펌" 세그먼트 언급이 없음을 확인 | 정확(⚠️ 태그 타당) |

**과장됨 3개 재확인:**
- Neovim/터미널 로컬AI코딩개발자 — raw/topics/ai-code-assistant.md:50 "빅테크 회피는 될지언정 완전 미개척으로 단정할 근거가 없음... 포화된 레드오션의 서브니치 수준" 확인 — phase-plan 서술과 **일치**, 타당한 배제.
- **AI채용툴 HR/법무 컴플라이언스** — raw/topics/ai-recruitment-tools.md 확인 결과, 원문은 "→'tools/free/best/powered' 등 **상업성(툴 쇼핑) 검색의도 우세**"라고 명시한다. phase-plan은 이를 "원문 검색어는 **일반 정보성 검색일 뿐**, 구매자 페르소나 뒷받침 없음"이라고 반대 방향으로 서술했다. 원문은 오히려 상업적 구매의도를 확인했고, 감점 사유는 "편향/규제 검색어 4건이 raw로 확인되어 컴플라이언스 부담이 실측으로 격상됨"(빅테크 겹침·규제 리스크)이지 "구매자 페르소나 없음"이 아니다. 최종 배제 판정(우선순위 낮음) 자체는 결과적으로 방어 가능하나, **phase-plan이 제시한 근거는 원문과 반대 방향으로 왜곡됨** | **오류(원문 왜곡)**
- 기밀회의 봇배제 전문직 — synthesis.md 938행 "봇 없는 회의 어시스턴트 니치가 2회 독립 반복되나 확신도 낮음"만 있고, "변호사/의사"라는 구체 직업군은 원문에 없다는 phase-plan의 지적 — **일치**, 타당한 배제.

### 2-2. Pass A/B 비중 계산

CLAUDE.md 6-3 입구A-1은 "Stage1 Triage로 넘기는 후보 목록에서 Pass B 출신이 최소 40% 이상"을 요구한다. 이 규칙은 **ET Stage1 Triage 단계**(32개 후보)에 적용되는 것으로 볼 수도 있으나, SparkToro 17개 후보도 그 ET 조사에서 파생됐으므로 원류를 추적했다:

- 확인 가능한 원류: r/LocalLLaMA→Private llm(Cybersecurity **Pass B**, synthesis.md:334), Obsidian→Ai note taking(Productivity **Pass B**), 기업AI거버넌스→Finance **Pass B**(raw/db/finance-passB.md:77), LLM양자화→Quantization(Meta Trends AI 섹션, Pass A/B 구분 불명확 — Meta Trends는 Trends Database와 별도 트랙), Workflow automation→Batch D 신규 검색(Pass A/B 소속 아님, 별도 트랙 "workflow automation ai" 검색어).
- **phase-plan-and-candidates.md 자체에는 Pass A/B 비중 계산이 전혀 없다.** 검증 지시대로 직접 계산을 시도했으나, 17개 후보 중 다수(Workflow automation, Ai interview practice 등 Stage1 32개 후보 유래분)가 Meta Trends·Batch D 등 Pass A/B 이분법 바깥의 트랙에서 나와 정확한 비율 계산이 어렵다는 것 자체가 **방법론적 공백**이다.
- **판정: 미계산 상태 = 결함.** CLAUDE.md 6-3이 명시적으로 요구하는 정량 기준을 phase-plan-and-candidates.md가 전혀 다루지 않았다.

### 2-3. 방법E 실행 여부

`grep -n "부트스트랩.*경쟁사\|경쟁사.*인접" progress.md raw/sparktoro/phase-plan-and-candidates.md raw/topics/*.md` 결과, 방법E("ET Trending Startups에서 펀딩=없음 필터로 부트스트랩 경쟁사를 찾고 그 인접 세그먼트를 SparkToro로 프로파일링")가 실행된 흔적 0건. phase-plan-and-candidates.md 15행·71행이 스스로 "완전히 드롭됨"이라 인정하고 있어 **재확인 결과와 일치** — 방법론적 공백이 정직하게 기록된 점은 인정하나, 왜 드롭됐는지 사유·재개 계획이 없어 §4-2-10(갭 명시) 기준의 "얼버무리지 않음"에는 약간 못 미침(사유 없이 "드롭됨"만 기재).

### 2-4. "과장됨" 3개 재확인

위 §2-1 표에 통합. 결론: 3개 중 2개(Neovim, 기밀회의봇배제)는 phase-plan의 판정이 원문과 정확히 일치. **1개(AI채용툴)는 phase-plan이 원문의 상업적 검색의도를 반대 방향으로 축소 왜곡**했다. 최종 배제 결론 자체는 다른 타당한 근거(빅테크 겹침·규제리스크)로 방어 가능하지만, 제시된 근거 문장 자체는 오류다.

### 2-5. ⚠️ 태그 후보 확인 ("소형 로펌 Legal AI")

⚠️ 태그는 타당함(§2-1 표 확인). 그러나 "우선순위 최하로만 남아있고 완전 배제되지 않은 게 적절한가"라는 질문에 대해: phase-plan은 이 후보를 여전히 17개 목록에 포함시키고 있는데, ⚠️ 자체 검증대로 이 후보의 유일한 근거("소형 로펌 공백")가 원문에 전혀 없는 추론이라면, "우선순위 최하"로 남겨 SparkToro 검증 자원을 쓸 후보 목록에 계속 두는 것보다 **별도 검증(WebSearch로 소형 로펌 AI 채택률 확인) 없이는 후보 목록에서 완전 제외하는 것이 더 안전**하다. 현재 상태(목록에 남되 최하 우선순위)는 "위험하지만 안 죽이는" 절충으로, 명확한 근거 기준으로 보면 다소 느슨함 — 치명적 결함은 아니나 개선 여지로 기록.

---

## 3. 최종 판정: **FAIL**

## 4. 결함 목록 및 필요 조치

1. **[필수 수정] 후보 3("인디해커/솔로 SaaS 창업자") 인용 오류** — synthesis.md 1251행은 인디해커 오디언스 검증 근거가 아니라 IndieHackers.com을 Programmatic SEO 수요 크로스체크 다크퍼널로 쓴 것이다. 이 후보를 "확인됨(원문과 일치)"에서 제외하거나, 최소한 "원문은 인디해커를 오디언스로 직접 검증하지 않았고, 유통채널 성격의 부차적 관찰만 있다"고 재기술할 것.
2. **[필수 수정] 후보 10(헤드리스CMS) HOLD 사유 왜곡 정정** — "raw 미확인 추정일 뿐"이라는 서술을 삭제하고, 실제로는 "Related Trends 3페이지 전체 소진 결과 8개 경쟁 CMS가 raw로 확인된 강한 근거 기반 HOLD"였음을 명시할 것. 이 정정 이후 이 후보를 SparkToro 재검증 대상으로 유지할지 자체를 재논의할 것(근거가 약해서가 아니라 강해서 HOLD였던 것이므로 부활 논리가 약해짐).
3. **[필수 수정] 후보 14(AEO/GEO) KILL 사유 오류 정정** — "Semrush 자사 제품과 경쟁"은 "Ai visibility tool"의 KILL 사유이지 "Answer engine optimization"의 KILL 사유가 아니다(synthesis.md 449, 451행). AEO의 실제 KILL 사유는 "Forecast=Declining, Volatility High(미디어 스파이크 의심)"이며, 이는 "이 프로젝트 특유 사유"가 아니라 **일반적인 시장성 리스크**다. 또한 "3개 카테고리 교차"는 synthesis.md 자체 정정(2개, Technology+Marketing)을 무시한 옛 오류 수치이므로 정정할 것. 이 정정 이후 candidate 14의 우선순위·논거를 재평가할 것 — "시장성 문제 아님, 프로젝트 특유 사유로만 KILL"이라는 현재 결론은 근거를 잃는다.
4. **[필수 수정] "과장됨" 후보(AI채용툴) 근거 문장 정정** — raw/topics/ai-recruitment-tools.md는 "상업성(툴 쇼핑) 검색의도 우세"라고 명시하므로 "원문 검색어는 일반 정보성 검색일 뿐"이라는 서술은 삭제·정정할 것. 배제 근거는 "빅테크(LinkedIn/Workday) 겹침 + 규제 검색어 4건 raw 확인(편향/컴플라이언스 리스크)"로 재기술할 것.
5. **[필수 수정] "확인됨/과장됨" 6:3 분류 전체 재검토** — 위 1·2·3·4에서 확인됐듯 "확인됨" 그룹과 "과장됨" 그룹 양쪽에 원문 왜곡이 존재한다(§4-2-8 확증편향 미달). 분류 자체를 신뢰할 수 없으므로, 17개(또는 배제된 3개 포함 시 사실상 20개 서술) 전체를 이번 검증에서 발견된 오류 패턴을 반영해 재작성할 것.
6. **[권장, 비차단은 아님] Pass A/B 비중 미계산** — CLAUDE.md 6-3 입구A-1이 요구하는 정량 기준(Pass B 최소 40%)이 phase-plan-and-candidates.md에 전혀 계산되어 있지 않다. 17개 후보의 ET 원류를 Pass A/Pass B/Meta Trends/기타 트랙으로 전수 분류하고 비율을 계산해 문서에 명시할 것.
7. **[권장] 방법E 드롭 사유 보강** — "완전히 드롭됨"이라고만 쓰지 말고 왜 드롭됐는지(우선순위 밀림/시간부족/의도적 판단 등)와 재개 조건을 명시할 것.
8. **[권장] "소형 로펌 Legal AI" ⚠️ 후보 처리 강화** — 근거가 원문에 없는 추론임이 이미 자체 확인됐으므로, 별도 WebSearch 검증 없이 "우선순위 최하"로 목록에 남겨두기보다 명확히 제외하거나 검증 선행 조건을 붙일 것.

이 8개 중 1~5는 데스크(파일 재열람)만으로 즉시 발견·수정 가능했던 결함이며, CLAUDE.md §4-3 기준상 "데스크 리서치로 메울 수 있는데 안 메운 결함"에 해당해 조건 없이 **FAIL**이다.
