# 적대적 검증 — ET 스킬 리팩토링 Round 4 (재검증)

- **검증일**: 2026-07-01 (`date +%F` 확인)
- **검증 기준**: CLAUDE.md §4-2B (설계 산출물), §4-3 이진 판정
- **검증자 원칙**: 기본값 FAIL. 결함 없음을 입증해야 PASS. 떨어뜨리는 자.
- **성격**: Round 1·2·3 결함(D1~D5, N1, O1, O2, **N2**) 해소 재확인 + **신규 결함 능동 색출**. 특히 이번에 새로 고친 §3 T-Score 정밀 검증.
- **검증 대상 파일 (전부 직접 Read 완료)**:
  1. `.claude/skills/exploding-topics/SKILL.md` (v2.0.0)
  2. `.claude/skills/exploding-topics/references/opportunity-evaluation.md`
  3. `.claude/skills/exploding-topics/references/playwright-recipes.md`
  4. `.claude/skills/exploding-topics/references/pro-data-fields.md`
  5. `.claude/skills/exploding-topics/references/pro-buttons-and-filters.md`
  6. `.claude/skills/exploding-topics/references/pro-site-map.md`
- **근거 문서(grep 대조)**: `exploding-topics-skill-improvement-plan.md`, `deep-research-synthesis.md`, `deep-research-raw/agent3-moat-timing.md`(:418-433 정밀 대조), agent{1,2,4,5}

---

## 1. Round 1·2·3 결함 해소 여부 (각각 근거 줄 인용)

### D1 — playwright-recipes.md API Pricing/`pro/api` 삭제 → **해소 ✅ (유지)**
`grep -niE "recipe 11|api pricing|/pro/api|\bapi\b" references/playwright-recipes.md` = **0건**. API 조작/upgrade 흐름 잔존 없음. (T-Score 편집으로 회귀 없음.)

### D2 — Recipe 7 TikTok 유료 애드온 클릭 제거 + 페이월 경고 → **해소 ✅ (유지)**
`playwright-recipes.md:210`: "**Out of scope — TikTok Insights ADD-ON tab:** … paid add-on ($59/mo) and is NOT used … Do not click it — if unsubscribed it is paywalled and not executable."

### D3 — opportunity-evaluation "−10~−20" `⚠️ ASSUMPTION` + 미출처 명시 → **해소 ✅ (유지)**
`opportunity-evaluation.md:37`: "`⚠️ ASSUMPTION` — suggested deduction magnitude is **−10 to −20 points per landmine, tune to taste**. This range is not sourced from the research…"

### D4 — 양쪽 참조파일 API Access "OUT OF SCOPE" → **해소 ✅ (유지)**
`pro-data-fields.md:351`, `pro-buttons-and-filters.md:298` 모두 "> **⛔ OUT OF SCOPE.** … do not act on it or drive an upgrade flow."

### D5 — T밴드 `[8,12)` 구간 채움 → **해소 ✅ (그리고 N2로 근본 정합화됨)**
`opportunity-evaluation.md:99`: "**T 8–12** = borderline (≈45% success)". raw `agent3:420`("8-12 경계 성공률45%")와 일치. Round 3에서 "라벨은 있으나 도달 불가"였던 근본 결함(N2)이 이번에 밴드-계산법 정합화로 해소되어 D5가 채운 라벨이 실효를 얻음.

### N1 — TikTok 유료 애드온 블록 양쪽 파일 "OUT OF SCOPE" → **해소 ✅ (유지)**
`pro-data-fields.md:259`(3블록 커버), `pro-buttons-and-filters.md:225`(Tabs 표 행) + `:231`(Controls 섹션) 모두 ⛔ 마커. 무료 독립 `/pro/tiktok-insights`(Recipe 8)는 정상 스코프로 구분.

### O1 — dark-funnel 72% "(Gartner)" 오귀속 정정 → **해소 ✅ (유지)**
`opportunity-evaluation.md:174`: 72%를 "dark-funnel marketing research; directional figure, not a primary-source stat"로 재귀속, Gartner는 별개의 "~61% rep-free"로 정정(agent5:185/189 일치). `SKILL.md:127` "(directional figure)"로 "(Gartner)" 삭제.

### O2 — 5 vs 6 지표(Forecast) 불일치 → **해소 ✅ (유지)**
`SKILL.md:79`: 5(모멘텀 콤보)+Forecast(별도 6번째)로 명시적 조화. `pro-data-fields.md:141`("6 indicators"). `playwright-recipes.md:50-51`도 "5 Key Indicators … + the 6th, Forecast (kill any Declining)"로 정합(Round 3 Obs-1까지 반영).

### N2 (핵심 재검증) — §3 T-Score 밴드-계산법 정합화 → **해소 ✅**

**(a) 원 공식 `T=(MRS×DI)÷CAC변동성` 반영?** — **YES.**
`opportunity-evaluation.md:80`: "**Source formula:** `T-Score = (MRS × DI) ÷ CAC-volatility`". `:97`: "`T = (MRS × DI) ÷ CAC-volatility`, where **DI** = demand intensity and **CAC-volatility** = month-to-month CAC swing." Round 3의 "weighted-sum to T" 오축약은 완전 제거(`grep "weighted-sum to t"` = 0건). 곱/나눗셈 구조 복원.

**(b) 7신호 가중치 전부 기입 + 합 100% + agent3:423-429 일치?** — **YES, 전부 일치, 창작·왜곡 없음.**
| 신호(skill:86-92) | Weight | Score=1 | Score=10 | agent3 원문 | 일치 |
|---|---|---|---|---|---|
| Search trend | 15% | <500 monthly | >50K +100%YoY | 검색트렌드(15%) <500월=1 / >50K+100%YoY=10 | ✅ |
| Funding velocity | 15% | 0–2 co / <$5M | >20 co / $500M+ | 펀딩속도(15%) 0-2사/$5M미만=1 / >20/$500M+=10 | ✅ |
| Competitive density | 15% | 0–2 comp | >20 (11–20 optimal, ~7–8) | 경쟁밀도(15%) 0-2=1 / 11-20=최적(7-8) / >20=10 | ✅(중간앵커 괄호 보존) |
| Customer sophistication | 20% | 2 hr+ education | expert / <1 mo | 고객정교성(20%) 교육2시간+=1 / 전문가·<1월=10 | ✅ |
| Infrastructure maturity | 15% | build from scratch | 50+ integrations | 인프라성숙(15%) 처음구축=1 / 50개+통합=10 | ✅ |
| Media attention | 10% | no coverage | 50+ articles/yr | 미디어관심(10%) 없음=1 / 연50개+=10 | ✅ |
| Regulatory clarity | 10% | no framework | mature compliance | 규제명확성(10%) 없음=1 / 성숙컴플=10 | ✅ |

합계 = 15+15+15+20+15+10+10 = **100%** (`:94` "Weights sum to 100%"). 공란 **0개**(Round 3의 6개 공란 결함 해소). 구성도 근거의 7 MRS 신호와 **완전 동일**(Round 3의 "다른 구성"·"CAC를 가산신호로 뒤바꿈" 결함 해소 — `grep "CAC stability|CAC안정"` = 0건, CAC변동성은 분모로 올바르게 배치).

**(c) 가중합 [1,10] vs 밴드 >8/12/20 수학적 모순 해소? (MRS/T 스케일 분리?)** — **YES.**
`:94` "**MRS ∈ [1, 10]**"(7신호 가중평균 → 항상 [1,10], 수학적으로 정확). `:97` T = MRS×DI÷CAC변동성 → T는 [1,10]에 갇히지 않음(DI·CAC변동성에 의존) → 12-20·>20 밴드 도달 가능. `:101` 명시적 방지문: "**Do not force a 1–10 weighted MRS into the >8/12/20 T bands; they are different scales.**" MRS 스케일과 T 밴드가 명확히 분리됨. Round 3 차단 사유(모든 후보가 too-early/borderline로만 분류되어 optimal 판정 영구 미발화)가 구조적으로 해소.

**(d) DI·CAC변동성 스케일 미표기를 정직히 ⚠️ 표시했는가 (창작 아님)?** — **YES, 정직.**
`:101` "`⚠️ ASSUMPTION / source gap` — the source states the T formula and bands but does **not** specify numeric scales for DI or CAC-volatility, so the full T cannot be computed desk-only without CAC data." 숫자 스케일 창작 없음(`grep "DI =|DI ∈|CAC-volatility ="` 밖 = 0건). 대신 **데스크 프록시**(MRS 1-10 native: ≥7 강/4-7 경계/<4 약)를 가정 블록 안에서 제시하고, 완전 T는 CAC 실측 필요 → `customer-research`로 핸드오프(비가역 갭 정직 문서화 → §4-3상 PASS 차단 안 함). "CAC-volatility = month-to-month CAC swing" 정의는 agent3:297("CAC 변동성 60%+ (월별 급등락)")로 뒷받침되어 창작 아님.

**(e) 밴드 성공률(70fail/45/78/52) 근거 일치?** — **YES.**
`:99` "T<8 (≈70% fail) · T 8–12 (≈45% success) · T 12–20 (≈78% success) · T>20 (≈52% success)". agent3:420 "<8 실패율70% / 8-12 성공률45% / 12-20 성공률78% / >20 (52%)"와 **4개 전부 일치**. Round 3 Obs-2(">20 52% 미전사")도 이번에 반영.

**→ N2 완전 해소. D1~D5·N1·O1·O2·N2 전부 해소, T-Score 편집으로 인한 회귀 없음.**

---

## 2. 체크리스트 항목별 점검 (§4-2B)

**1. 근거 추적성** — **달성.** §3 T-Score의 공식·7가중치·1-10 앵커·밴드·성공률 전부 agent3:418-433과 1:1 재대조 일치(위 표). 인접 수치(SLA 99.9×99.9=99.8%/17.5hr, 리텐션 91% vs 78-85%, 하이브리드 빌링 21%, EU AI Act 2027-12-02, ODI 공식, ADD 25/20/20/15/10/10=100% ↔ plan §9)도 Round 2·3에서 추적 확인됐고 이번 편집으로 미변경. 창작 수치/규칙 없음.

**2. 가정 명시** — **달성.** 감점 폭 `⚠️ ASSUMPTION`(oe:37), T 스케일 갭 `⚠️ ASSUMPTION / source gap` + 데스크 프록시(oe:101), 가중치 "subjective"(oe:43), Status badge "full value set not confirmed"(data-fields:115,320), Forecast "may be hidden on lower plan tiers"(SKILL:79). 미검증 가정 전부 태깅.

**3. tech-push 색출** — **달성.** ET API(Recipe 삭제 + ⛔ 마커), TikTok $59 애드온(3개소 ⛔), Glimpse/TickerTrends/JungleScout("NOT used"). 조작 가능한 유료 기능 잔존 0. T-Score는 목적 D(Timing 10%)에 직접 매핑되는 VOC/근거 기반 도구 — 기술 과시 아님.

**4. 결과 vs 메커니즘** — **달성.** 랭킹된 기회·WTP 분리·수요 교차검증·리스크 게이트 등 결과 기반.

**5. 사실 정합성** — **달성.** Round 3의 유일한 차단(N2 밴드-계산법 모순)이 해소되어 §3 내부 및 §1(Timing 차원)↔§3 정합. 개별 수치 전부 근거 일치.

**6. 범위 적정성** — **달성.** 목적 A~E 전부 반영, 깊이 사다리로 1인 리소스 배급, "Stage N 미충족→다음 금지" 게이트. 과대 아님.

**7. 반증(허점 능동 탐색)** — **달성(문서형 한계 수용).** 전수 스캔: Recipe 0 step5 "DO NOT conclude until all 20 categories ✅/skip-logged for BOTH passes"(recipes:38) + Rule 1 스킵 사유 강제(절차적 강제; 문서형 스킬의 본질적 한계, Round 2·3와 동일 수용). Playwright 실행불가 잔여: ET API 호출 없음, CSV=fallback 강등(SKILL:24,188 / recipes:14), explodingtopics.com·browsermcp는 금지 문맥에서만 등장, 유료 애드온 전부 ⛔. 잔여 실행불가 필수 단계 **없음**.

**8. 측정 가능성** — **달성.** §1 가중점수(70+/50-70/<50, "1-10×weight, sum, normalize 0-100"). §3 T-Score는 이제 (a) 7신호 가중치 전부 기입 + 각 신호 1-10 채점 앵커 명시 → **MRS 계산 가능**, (b) 데스크 프록시(MRS≥7/4-7/<4) → Timing 차원(1-10) 측정 가능, (c) 완전 T는 CAC 실측 필요함을 명시 → 비가역 갭 정직 문서화. Round 3의 "6개 가중치 공란 + 밴드 도달 불가"(측정 불가) 결함 해소.

### 추가 필수 점검
| 점검 | 결과 |
|---|---|
| explodingtopics.com / browsermcp 조작 지시 잔존? | **없음** ✅ (금지 문맥만) |
| ET API 호출·요금제 조회 필수 단계? | **없음** ✅ |
| CSV 다운로드 의존 필수 단계? (snapshot 주력) | **없음** ✅ CSV=fallback(SKILL:24,188 / recipes:14), snapshot 주력 |
| 유료 애드온·타 유료도구 조작? | **없음** ✅ (3개소 ⛔ + "NOT used") |
| Playwright 실행 불가 지시? | **없음** ✅ |
| 지표 수 5 vs 6 정합? | **정합** ✅ (5 모멘텀 + Forecast=6, SKILL:79 조화) |
| T-Score 공식/밴드/가중치 파일 간 정합? | **정합** ✅ (SKILL:98,108,111 ↔ oe:23,78-101 단일 공식) |
| 잔존 "weighted-sum to T" 오전사? | **없음** ✅ (grep 0건) |

---

## 3. 신규 결함 (Round 4 능동 색출)

**없음 (차단 결함 0개).**

아래는 **비차단 관찰**(데스크 정합화 아님, 근거와 일치하거나 사소한 표기 문제 — FAIL 사유 아님):

- **[Obs-1 · 비차단] 밴드 경계 포함성 표기** — T 밴드 `<8 / 8–12 / 12–20 / >20`는 T=12, T=20에서 경계 중복(예: 12가 "8–12"와 "12–20" 양쪽). 그러나 이는 **근거 agent3:420을 그대로 옮긴 것**(원문 "8-12 / 12-20")이며, 근거 이탈 없이는 "고칠" 수 없는 원문 표기다. 판정에 영향 없음(정수 경계 독자 해석으로 자명). 데스크 정합화 불필요.
- **[Obs-2 · 비차단] 데스크 프록시 MRS "≥7 / 4–7 / <4"** — 7이 "≥7 강"과 "4–7 경계"에 동시 등장하는 사소한 경계 표기. `⚠️ ASSUMPTION` 블록 내 빌더 기본값으로 정직히 태깅되어 있어 측정성/정직성 위반 아님. 트리비얼.
- **[Obs-3 · 비차단] "Market Readiness Score" 명칭 확장** — MRS의 확장어("Market Readiness Score")는 캡처된 근거 문서에 직접 문자열로는 없으나(agent3는 "MRS"만 표기), MRS의 표준 확장이며 수치·규칙 창작이 아닌 약어 해설. 판정 무관.

위 3건은 어느 것도 "데스크로 고칠 수 있는데 안 고친 결함"(§4-3)에 해당하지 않으므로 FAIL 사유가 아니다. (무리하게 결함을 만들지 않기 위해 명시적으로 비차단으로 기록.)

---

## 4. 최종 판정

# **PASS**

Round 1·2·3에서 발견된 결함 **D1~D5·N1·O1·O2·N2 9건 전부 해소**됐고, T-Score 편집으로 인한 회귀는 없다. 핵심 재검증 대상인 §3 T-Score는 (a) 근거 공식 `T=(MRS×DI)÷CAC변동성` 복원, (b) 7신호 가중치 전부 기입(15/15/15/20/15/10/10=100%)·각 신호 1-10 앵커가 근거 agent3:423-429와 **완전 일치**, (c) MRS([1,10]) 스케일과 T 밴드(>8/12/20)를 명시적으로 분리하여 Round 3의 수학적 모순 해소, (d) DI·CAC변동성 스케일 부재를 `⚠️ ASSUMPTION / source gap`으로 정직 표시하고 데스크 프록시 제공(창작 없음), (e) 밴드 성공률(70fail/45/78/52) 근거와 일치 — 5개 재검증 항목 전부 충족. §4-2B 8개 항목 전부 달성이며, 능동 색출에서 새 차단 결함이 발견되지 않았다. 완전 T-Score는 CAC 실측이 필요한 비가역 갭으로 명시적으로 문서화되고 `customer-research`로 핸드오프되므로 §4-3상 PASS를 막지 않는다. 남은 관찰 3건은 근거 원문 표기 또는 사소한 경계 표기로 데스크 정합화 대상이 아니다 → **꼬리표 0개의 PASS.**
