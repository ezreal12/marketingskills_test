# 적대적 검증 — ET 스킬 리팩토링 Round 3

- **검증일**: 2026-07-01 (`date +%F` 확인)
- **검증 기준**: CLAUDE.md §4-2B (설계 산출물), §4-3 이진 판정
- **검증자 원칙**: 기본값 FAIL. 결함 없음을 입증해야 PASS. 떨어뜨리는 자.
- **성격**: Round 1·2 결함(D1~D5, N1, O1, O2) 해소 재확인 + **신규 결함 능동 색출**(이전 라운드가 못 본 것 찾기)
- **검증 대상 파일 (전부 직접 Read 완료)**:
  1. `.claude/skills/exploding-topics/SKILL.md` (v2.0.0)
  2. `.claude/skills/exploding-topics/references/opportunity-evaluation.md`
  3. `.claude/skills/exploding-topics/references/playwright-recipes.md`
  4. `.claude/skills/exploding-topics/references/pro-data-fields.md`
  5. `.claude/skills/exploding-topics/references/pro-buttons-and-filters.md`
  6. `.claude/skills/exploding-topics/references/pro-site-map.md`
- **근거 문서(grep 대조)**: `exploding-topics-skill-improvement-plan.md`, `deep-research-synthesis.md`, `deep-research-raw/agent{1-5}-*.md`

---

## 1. Round 1·2 결함 해소 여부 (각각 근거 줄 인용)

### D1 — playwright-recipes.md "API Pricing"/`pro/api` 삭제 → **해소 ✅**
`grep -i "api pricing|pro/api" playwright-recipes.md` = **0건** (exit 1). 추가로 `grep "\bapi\b" playwright-recipes.md` = **0건**. Recipe 11(API 요금제 조회) 완전 제거. API 조작/upgrade 흐름 잔존 없음.

### D2 — Recipe 7 TikTok 유료 애드온 클릭 단계 제거 + 페이월 경고 → **해소 ✅**
`playwright-recipes.md:209`: "**Out of scope — TikTok Insights ADD-ON tab:** … paid add-on ($59/mo) and is NOT used … **Do not click it** — if unsubscribed it is paywalled and not executable." 클릭 단계 삭제 + 페이월 경고로 강등됨.

### D3 — opportunity-evaluation "−10 to −20" `⚠️ ASSUMPTION` + 미출처 명시 → **해소 ✅**
`opportunity-evaluation.md:37`: "`⚠️ ASSUMPTION` — suggested deduction magnitude is **−10 to −20 points per landmine, tune to taste**. **This range is not sourced from the research**…" 태그 부착 + 미출처 명시 완비.

### D4 — pro-data-fields / pro-buttons-and-filters의 API Access 섹션 "OUT OF SCOPE" → **해소 ✅**
- `pro-data-fields.md:351`: "> **⛔ OUT OF SCOPE.** … do not act on it or drive an upgrade flow."
- `pro-buttons-and-filters.md:298`: 동일 ⛔ 마커 + "do not act on it or drive an upgrade flow." (Add Package/Request Pricing 버튼은 이 마커 하위에 reference-only로 보존)

### D5 — opportunity-evaluation T밴드 `[8,12)` 구간 → **표면상 해소 ✅ (그러나 §3 신규 결함 N2로 무효화)**
`opportunity-evaluation.md:92`: "**T 8–12** = borderline (≈45%)"로 `[8,12)` 공백이 채워짐. raw `agent3:420`("8-12 경계 성공률45%")와 일치. **단, D5가 채운 것은 밴드 라벨의 언어적 공백일 뿐이며, 그 밴드 전체(8/12/20)가 스킬이 명시한 계산법으로는 도달 불가능하다는 더 깊은 결함(N2)은 Round 1·2 모두 놓쳤다 — §3 참조.**

### N1 — TikTok Insights 유료 애드온 블록 "OUT OF SCOPE" (양쪽 파일) → **해소 ✅**
- `pro-data-fields.md:259`: "> **⛔ OUT OF SCOPE — the three 'TikTok Insights ADD-ON tab' blocks below.** … do not click the tab or operate it. (The free standalone `/pro/tiktok-insights` … IS in scope.)" — BETA banner/Overview/Top Recent Posts 3블록 모두 커버.
- `pro-buttons-and-filters.md:225`: Tabs 표 애드온 행 "⛔ OUT OF SCOPE — paid add-on ($59/mo), do not operate."
- `pro-buttons-and-filters.md:231`: "### TikTok Insights ADD-ON Tab Controls" 섹션 최상단 "> **⛔ OUT OF SCOPE** — paid add-on ($59/mo), do not operate."
- 무료 독립 섹션 `/pro/tiktok-insights`(Recipe 8)는 정상 스코프로 명확히 구분됨. **양쪽 파일 모두 마커 부착 완료.**

### O1 — Dark-funnel 72% "(Gartner)" 오귀속 정정 (SKILL·opportunity-evaluation 양쪽) → **해소 ✅**
- `opportunity-evaluation.md:165`: 72%를 "**dark-funnel marketing research; directional figure, not a primary-source stat**"로 재귀속(→ raw `agent5:189` inmotionmktg.com 인용과 일치), Gartner는 별개의 "**~61% of buyers prefer a rep-free experience**"로 정정(→ raw `agent5:185` "Gartner: 61% rep-free"와 일치).
- `SKILL.md:127`: "(directional figure — see `opportunity-evaluation.md` §6)" — "(Gartner)" 삭제됨.
- 창작·왜곡 없이 근거(agent5:185/189)와 정합. 완전 해소.

### O2 — 5 vs 6 지표(Forecast 포함) 불일치 해소 → **해소 ✅**
`SKILL.md:79`: "The Key Indicators block shows a **6th** indicator, **Forecast** … not part of the 5-indicator momentum combo above. Read it separately at Stage 1 triage (kill Declining)…" 5(모멘텀 콤보) + Forecast(별도 6번째)로 명시적 조화. `pro-data-fields.md:141`/`pro-buttons-and-filters.md:100`의 "6 indicators"(Forecast 포함)와도 정합. 불일치 해소.

**→ D1~D5·N1·O1·O2 8건 전부 해소.** 그러나 아래 §3의 신규 결함 N2로 최종 FAIL.

---

## 2. 체크리스트 항목별 점검 (§4-2B)

### 1. 근거 추적성 — **달성**
핵심 수치 전부 grep으로 근거 문서·raw와 1:1 재대조, 창작·왜곡 없음:

| 스킬 내 수치 | 근거 | 판정 |
|---|---|---|
| T밴드 <8(70% fail/24mo)/8-12(45%)/12-20(78%)/>20 | raw agent3:420 · synthesis:185 | ✅ 수치 자체는 추적됨(단 계산법 오전사 → N2) |
| fast-follower 6-12mo | synthesis:187 · agent3:431 | ✅ |
| 복합 SLA 99.9×99.9=99.8% / 17.5hr / p99 80× | synthesis:220,221 (검산 0.2%×8760=17.52h ✅) | ✅ |
| 리텐션 91% vs 78-85% | agent3:483-484,557 · synthesis:211 | ✅ |
| Hybrid 빌링 21% / ≥$49/mo | agent2:57,62,71 · synthesis:107 | ✅ |
| OpenAI 11 incidents/28d, Assistants v1(2024-12), Sora(2026-04) | synthesis:198 · agent3:541 | ✅ |
| EU AI Act 2027-12-02 | agent3:71,283 · synthesis:203 | ✅ |
| 검색의도 informational <1% / commercial 2-5%+ | agent5:71,77 (DashClicks 인용) | ✅ |
| 검증 사다리 15% / 3-of-10 / Mom Test | plan:237,301 (WeArePresta 2026) | ✅ |
| Dark Funnel 72% / Gartner 61% rep-free | agent5:189(inmotion)/185(Gartner) | ✅ (O1 정정 반영) |
| 리포트밀 블랙리스트 | 00-synthesis F-15-4 · market-research/* | ✅ |
| ODI = Importance + max(Imp−Sat,0) | synthesis:77 · agent2:115 | ✅ |
| 가중치 25/20/20/15/10/10 (합 100%) 밴드 70/50 | plan §9 (검산 합=100% ✅) | ✅ |

### 2. 가정 명시 — **달성**
가중치 "subjective — adjust per goal"(oe:43), 감점 폭 `⚠️ ASSUMPTION`(oe:37), Status badge "full value set not confirmed"(data-fields:115,320), Startup Details 버튼 "not confirmed whether it appears on all topics"(buttons:91), Forecast "may be hidden on lower plan tiers"(SKILL:79). 숨은 가정 추가 색출 안 됨.

### 3. tech-push(목적 무관 잔존물) 색출 — **달성**
- ET API: Recipe 삭제 + 참조파일 ⛔ 마커(D1/D4). ✅
- TikTok $59 유료 애드온: 3개소 전부 ⛔ 마커(D2/N1). ✅
- Glimpse/TickerTrends/JungleScout: "NOT used"로만 언급(SKILL:23). ✅
- 목적 A~E 매핑: A(§1 커버리지 매트릭스+Recipe 0 "DO NOT conclude"), B(§3 5지표+§4 깊이 사다리), C(Constraints+전 ⛔ 마커), D(§5+oe §1 가중점수+SUBTRACT), E(§6+§7+oe §5·§6). 전부 매핑됨.

### 4. 결과 vs 메커니즘 — **달성**
방법론이 사용자 결과(랭킹된 기회, WTP 분리, 수요 교차검증, 리스크 게이트) 기반. 메커니즘 자랑 아님.

### 5. 사실 정합성 — **미달 → N2**
프롬프트·근거가 지정한 개별 수치는 전부 근거와 일치. **그러나 T-Score는 근거(agent3:420)의 계산 공식 `T = (MRS × DI) ÷ CAC변동성`을 "weighted-sum"으로 잘못 축약하면서 그 공식에서만 유효한 밴드(8/12/20/>20)를 그대로 옮겨, 밴드와 계산법이 수학적으로 양립 불가능하다.** 개별 수치 추적성과 별개로, 계산법-밴드 정합성이 깨졌다. (N2)

### 6. 범위 적정성 — **달성**
A~E 전부 반영. 깊이 사다리(Stage 0→3)로 1인 리소스 배급, "Stage N 요건 미충족→다음 금지" 게이트. 과대 아님. 목적 누락 없음.

### 7. 반증(실패 시나리오 능동 탐색) — **달성(문서형 한계 수용)**
- 전수 스캔: Recipe 0 step5 "DO NOT conclude until all 20 categories ✅/skip-logged for BOTH passes" + Rule 1 스킵 사유 강제. 하드 락은 아니나 절차적 강제(문서형 스킬의 본질적 한계, Round 1·2와 동일 수용).
- Playwright 실행 불가 잔여: ET API 호출 없음, CSV fallback 강등(SKILL:24,188 / recipes:14,19 "no CSV"; recipes:131 Export는 선택적 액션이지 필수 단계 아님), explodingtopics.com 없음, 유료 애드온 전부 ⛔. **잔여 실행 불가 필수 단계 없음.**

### 8. 측정 가능성 — **미달 → N2**
§1 가중점수(70+/50-70/<50)는 "1–10 × weight, sum, normalize to 0–100"(oe:11)으로 계산 정의 완비 ✅. **그러나 §3 T-Score는 (a) 7신호 중 6개 가중치가 공란, (b) "weighted-sum" 계산법 하에서 밴드 12-20·>20이 구조적으로 도달 불가능 → 측정(계산) 불가능한 점수 밴드다.** (N2)

---

## 추가 필수 점검 — Playwright 전용 제약

| 점검 | 결과 |
|---|---|
| explodingtopics.com 접근 지시 잔존? | **없음** ✅ (SKILL:3,21) |
| ET API 호출/요금제 조회 필수 단계? | **없음** ✅ (Recipe 11 삭제; API Access ⛔ 마커) |
| CSV 다운로드 의존 필수 단계? | **없음** ✅ CSV=fallback, snapshot 주력 명시(SKILL:24 / recipes:14) |
| 타 유료도구(Glimpse/TickerTrends/JungleScout) 조작? | **없음** ✅ ("NOT used") |
| 유료 애드온($59 TikTok) 조작 잔존? | **없음** ✅ (3개소 ⛔ 마커) |
| upgrade/Add Package 조작 지시? | **없음** ✅ (⛔ 마커 하위 reference-only) |
| Playwright로 실행 불가 지시? | **없음** ✅ |
| 카테고리 수 내부 정합(20/24/18/88/9)? | **정합** ✅ (88은 "different broader taxonomy" 각주 buttons:34) |

---

## 3. 신규 결함 (Round 3 능동 색출)

- **[N2 · 차단] `references/opportunity-evaluation.md:80–92` — T-Score의 계산법이 밴드와 수학적으로 양립 불가능하며, 7개 가중치 중 6개가 공란이다. (측정 불가능 + 계산법 오전사)**

  - **근거 대조**: 근거 문서 `deep-research-raw/agent3-moat-timing.md:420` 은 T-Score를 **곱셈·나눗셈 공식**으로 정의한다:
    > "**T-Score = (MRS × DI) ÷ CAC변동성** / 판정: <8 너무 이름 / 8-12 경계 / 12-20 최적 / >20 늦음"
    여기서 7개 MRS 신호(검색트렌드 15%·펀딩속도 15%·경쟁밀도 15%·고객정교성 20%·인프라성숙 15%·미디어관심 10%·규제명확성 10% = 합 100%, 각 1–10점)가 **가중합=MRS(1–10)** 를 만들고, 거기에 DI를 곱하고 **CAC변동성으로 나눠** T가 나온다. **이 곱/나눗셈 구조 때문에 T가 10을 넘어 12–20·>20 구간에 도달한다.**

  - **스킬이 한 일**(`opportunity-evaluation.md:80`): "Score 7 signals, **weighted-sum to T**." — 곱/나눗셈 공식(MRS×DI÷CAC변동성)을 통째로 삭제하고 단순 **가중합**으로 축약했다. 그런데 밴드(line 92)는 근거의 `<8 / 8-12 / 12-20 / >20`(성공률 70/45/78까지 동일)을 **그대로 복사**했다.

  - **왜 차단인가 (수학)**: 가중치 합=100%·각 신호 1–10점의 **가중합(=가중평균)은 항상 [1,10] 범위**다. 따라서 "**T 12–20 = optimal fast-follower window**"와 "**T > 20 = late**" 밴드는 **구조적으로 절대 도달 불가능**하고, "T 8–12" 밴드조차 8–10 부분만 도달 가능하다. 결과적으로 **모든 후보가 "too early(T<8)" 또는 "borderline"으로만 분류**되어, 타이밍 최적 판정("optimal", 성공률 78%)이 **영원히 발화되지 않는다.** 이는 타이밍 게이트(목적 D의 Timing 10% 차원, oe §1 · SKILL:108)를 사실상 무력화한다. (밴드를 이해할 다른 해석 — 예: 가중 무시 후 7신호 원점수 합[7,70] — 을 시도해도 "12–20=낮은 합=최적"이라는 역설이 생겨 여전히 비정합. 어떤 해석으로도 성립하지 않음.)

  - **부가 결함(같은 표)**: 7개 신호 중 **6개의 Weight 셀이 공란**(line 84–90: Customer sophistication 20%만 채워짐). 근거 agent3:423–427 은 7개 전부의 가중치를 제공하는데(15/15/15/20/15/10/10) 스킬은 6개를 누락했다. **가중치 없이는 "weighted-sum" 자체를 계산할 수 없다** → 측정 불가능(§4-2B 8번 직접 위반). 또한 스킬의 7신호(고객정교성·경쟁자수·CAC안정·NFX3힘·카테고리교육비용)는 근거의 7 MRS 신호와 **구성이 다르며**, 근거에서 **분모(나눗셈)** 였던 CAC변동성을 스킬은 **가산 신호("CAC stability")로 뒤바꿔** 배치했다.

  - **데스크 수정 가능**: 올바른 공식과 7개 가중치가 근거 `agent3:420,423–427` 에 그대로 존재한다. 따라서 §4-3의 "데스크로 고칠 수 있는데 안 고친 결함"에 해당 → FAIL.

  - **수정 방향(택1, 밴드-계산법 정합 필수)**:
    (a) 근거 공식 복원 — `T = (MRS × DI) ÷ CAC변동성`, MRS = 7 MRS 신호(검색트렌드·펀딩속도·경쟁밀도·고객정교성·인프라성숙·미디어관심·규제명확성)의 1–10 가중합(15/15/15/20/15/10/10), CAC변동성은 **분모**로 이동, DI(수요지수) 정의 명시. 이러면 8/12/20 밴드가 도달 가능. **또는**
    (b) "weighted-sum" 유지 시 밴드를 [1,10](또는 정규화 0–100) 스케일로 **재계산**하고 성공률 라벨을 그 스케일에 맞게 재귀속. **동시에** 7개 신호의 가중치를 전부 채우고 각 신호의 1–10 채점 앵커(근거 agent3:423–427의 "1점/10점 기준")를 명시할 것.
    - D5가 채운 "8–12 = borderline" 라벨은 위 (a)/(b) 정합화 전까지 **미완**으로 간주한다(라벨만 있고 도달 불가능한 구간이므로).

---

## 관찰 (비차단)

- **[Obs-1] Recipe 0b Stage 1 vs Forecast 처리 입도** — `playwright-recipes.md:50,64` 의 Stage 1은 5개 모멘텀 지표 읽기만 기술하고, SKILL:79 가 지시한 "Stage 1에서 Forecast로 Declining kill"을 명시하지 않는다. SKILL §3 산문에 커버되어 있어 기능적 결함은 아니나, 정합성상 Recipe 0b Stage 1에도 "Forecast=Declining이면 탈락" 한 줄을 추가하면 완결. (비차단)
- **[Obs-2] `agent3:420` 의 ">20 늦음(52%)" 성공률** 은 스킬에 옮겨지지 않았다(밴드만 "late"로 표기). 누락은 아니며 정보성. (비차단)

---

## 4. 최종 판정

# **FAIL**

Round 1·2 결함(D1~D5, N1, O1, O2)은 **8건 전부 해소**됐고 개별 수치는 전부 근거 추적된다. 그러나 이전 라운드가 놓친 **N2(차단)** 가 발견됐다: `opportunity-evaluation.md:80–92` 의 T-Score는 근거(agent3:420)의 곱/나눗셈 공식 `T=(MRS×DI)÷CAC변동성` 을 단순 "weighted-sum"으로 오전사하면서 그 공식에서만 유효한 밴드(8/12/20/>20)를 그대로 복사했다. 가중치 합 100%·1–10 채점의 가중합은 항상 [1,10]에 갇히므로 **"optimal(12–20)"·"late(>20)" 밴드가 구조적으로 도달 불가능**해 타이밍 최적 판정이 영원히 발화되지 않으며(목적 D의 Timing 차원 무력화), 게다가 **7개 신호 중 6개 가중치가 공란**이라 점수 자체를 계산할 수 없다. 올바른 공식·가중치가 근거 문서에 존재하므로 데스크로 고칠 수 있는 결함이고(§4-2B 5·8번 위반), §4-3에 따라 데스크로 고칠 수 있는 결함이 1개라도 있으면 FAIL이며 "조건부 PASS"는 존재하지 않는다.

## 재작업 (Round 4 진입 전 필수)

1. **[N2]** `opportunity-evaluation.md` §3 T-Score를 밴드-계산법 정합화: (a) 근거 공식 `(MRS×DI)÷CAC변동성` 복원(CAC를 분모로 이동, DI 정의) **또는** (b) "weighted-sum" 유지 시 밴드를 실제 스케일로 재계산. **어느 경우든** 7개 신호 가중치 전부 기입 + 각 신호 1–10 채점 앵커 명시(근거 agent3:423–427). 스킬 7신호 vs 근거 7 MRS 신호 구성 불일치도 정리.
2. (권장·비차단) Obs-1: Recipe 0b Stage 1에 "Forecast=Declining kill" 한 줄 추가.

수정 후 새 general-purpose 적대적 검증 에이전트로 **Round 4** 재실행.
