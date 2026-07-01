# 적대적 검증 — ET 스킬 리팩토링 Round 2

- **검증일**: 2026-07-01 (`date +%F` 확인)
- **검증 기준**: CLAUDE.md §4-2B (설계 산출물), §4-3 이진 판정
- **검증자 원칙**: 기본값 FAIL. 결함 없음을 입증해야 PASS. 떨어뜨리는 자.
- **성격**: Round 1 결함(D1~D5) 해소 확인 + **신규 결함 능동 색출**
- **검증 대상 파일 (전부 직접 Read 완료)**:
  1. `.claude/skills/exploding-topics/SKILL.md` (v2.0.0)
  2. `.claude/skills/exploding-topics/references/opportunity-evaluation.md` (신설)
  3. `.claude/skills/exploding-topics/references/playwright-recipes.md`
  4. `.claude/skills/exploding-topics/references/pro-data-fields.md`
  5. `.claude/skills/exploding-topics/references/pro-buttons-and-filters.md`
- **근거 문서**: `exploding-topics-skill-improvement-plan.md`, `deep-research-synthesis.md`, `deep-research-raw/agent{1-5}-*.md` (grep 대조)

---

## 1. Round 1 결함 D1~D5 해소 여부

### D1 — Recipe 11 "Check API Pricing" 삭제 여부 → **해소 ✅**
`grep -rniE "recipe 11|check api pricing"` 결과 **0건**. `playwright-recipes.md`의 레시피는 0 · 0b · 1–10 → Common Pitfalls로 끝나며 Recipe 11(및 API 요금제 upgrade 흐름) 완전 제거됨. API 조작/가격 upgrade 잔존 없음.

### D2 — Recipe 7 "TikTok Insights ADD-ON 탭" 클릭 단계 제거/강등 여부 → **해소 ✅ (단, Recipe 7 한정)**
`playwright-recipes.md:209`:
> "**Out of scope — TikTok Insights ADD-ON tab:** the product-level 'TikTok Insights ADD-ON' tab is a paid add-on ($59/mo) and is NOT used (see SKILL.md constraints). **Do not click it** — if unsubscribed it is paywalled and not executable."

클릭 단계(구 step 3–4)가 삭제되고 페이월 경고로 강등됨. **단, 이 강등은 Recipe 7에만 적용됐고 동일 유료 애드온을 서술하는 다른 두 참조 파일에는 적용되지 않았다 → §3 신규 결함 N1 참조.**

### D3 — 감점 폭 "−10 to −20"의 `⚠️ ASSUMPTION` 태그·미출처 명시 여부 → **해소 ✅**
`opportunity-evaluation.md:37`:
> "`⚠️ ASSUMPTION` — suggested deduction magnitude is **−10 to −20 points per landmine, tune to taste**. **This range is not sourced from the research**; it is a default the builder sets. The research establishes only that a subtract layer must exist … not the size of each deduction."

태그 부착 + 미출처 명시 + 근거 범위(감점 레이어 개념만 추적됨)를 정확히 한정. 완전 해소.

### D4 — pro-data-fields.md / pro-buttons-and-filters.md의 API Access 섹션 "out of scope" 표시 여부 → **해소 ✅**
- `pro-data-fields.md:349`: "> **⛔ OUT OF SCOPE.** This skill uses Playwright MCP only and does not use the ET API. The pricing below is recorded for reference completeness — **do not act on it or drive an upgrade flow.**"
- `pro-buttons-and-filters.md:296`: 동일한 ⛔ OUT OF SCOPE 마커 + "do not act on it or drive an upgrade flow."

두 파일 모두 API Access 섹션 최상단에 마커 부착. 요금제/Add Package 버튼은 "reference completeness"로 보존하되 조작 금지 명시 — D4 요구 충족.

### D5 — T-점수 밴드 `[8,12)` 구간 분류 여부 → **해소 ✅**
`opportunity-evaluation.md:92`:
> "**T < 8** = too early (≈70% fail within 24 mo) · **T 8–12** = borderline (≈45%) · **T 12–20** = optimal fast-follower window (≈78% success) · **T > 20** = late (already crowded)."

`[8,12)` 공백이 "T 8–12 = borderline (≈45%)"로 채워짐. raw `agent3-moat-timing.md:420`("8-12 경계(성공률45%)")와 일치. 완전 해소.

**→ Round 1 결함 D1~D5는 5건 모두 해소.**

---

## 2. 체크리스트 항목별 점검 (§4-2B)

### 1. 근거 추적성 — **달성**
스킬의 핵심 수치를 grep으로 근거 문서·raw와 1:1 재대조. 전부 추적됨:

| 스킬 내 수치 | 근거 | 판정 |
|---|---|---|
| T밴드 <8(70% fail/24mo)/8-12(45%)/12-20(78%)/>20 | raw agent3:90,299,420 · synthesis | ✅ |
| 검증 사다리 15% / 3-of-10 / Mom Test | plan:237,301(WeArePresta 2026 인용) | ✅ |
| Dark Funnel 72% | synthesis:147 · raw agent5:189,249 | ✅(주의: §3 관찰 O1) |
| EU AI Act 2027-12-02 | synthesis:203 · raw agent3:283 | ✅ |
| OpenAI 11 incidents/28d, Assistants v1(2024-12), Sora(2026-04) | synthesis:198 · raw agent3:541 | ✅ |
| 복합 SLA 99.9×99.9=99.8% / 17.5hr / p99 80× | synthesis:220,221 | ✅ (수학 검산: 0.2%×8760=17.5h 일치) |
| 리텐션 91% vs 78-85% | raw agent3:483,484 · synthesis:211 | ✅ |
| Hybrid 빌링 21% / ≥$49/mo | raw agent2:57,62,71 | ✅ |
| ODI = Importance + max(Imp−Sat,0) | synthesis:77 · raw agent2:115 | ✅ |
| NFX 3힘 / PMF 4신호 / Four Forces | raw agent3:363 · synthesis:97,86 · agent2:84,151 | ✅ |
| 리포트밀 블랙리스트(DataIntelo·Cognitive·Data Bridge·Maximize·datainsightsmarket 등) | market-research/*.md 실사용+플래그, 00-synthesis F-15-4 | ✅ |
| "코드=해자 아님, AI가 3개월→1-3일 복제" / Motte-Bailey | synthesis:190-193 · raw agent3:11,14 | ✅ |
| 감점 폭 −10~−20 | **근거 없음** — 그러나 `⚠️ ASSUMPTION`+미출처 명시(D3 해소) | ✅(태그로 정직 처리) |

창작·왜곡 수치 없음. D3 감점 폭도 정직하게 가정 태그 처리됨.

### 2. 가정 명시 — **달성**
가중치는 "subjective — adjust per goal"(oe:43), 감점 폭은 `⚠️ ASSUMPTION`(oe:37), Status badge 값 미확정은 "full value set not confirmed"(data-fields:115,318), Startup Details 버튼은 "not confirmed whether it appears on all topics"(buttons:91)로 표기. 숨은 가정 추가 색출되지 않음.

### 3. tech-push(목적 무관 잔존물) 색출 — **미달 → §3 N1**
목적 A~E 매핑은 대체로 양호하나, **$59/mo 유료 TikTok 애드온**이 두 참조 파일에 무경고 조작 대상처럼 잔존(N1). 목적 C("유료 애드온이 스킬에 남아있으면 결함") 위반.

### 4. 결과 vs 메커니즘 — **달성**
방법론이 사용자 결과(랭킹된 기회, WTP 분리, 수요 교차검증, 리스크 게이트) 기반. 메커니즘 자랑 아님.

### 5. 사실 정합성 — **달성(경미 관찰 O1)**
프롬프트·근거가 지정한 수치 전부 근거 문서와 일치. 유일한 뉘앙스는 72% 출처 라벨(O1, 비차단).

### 6. 범위 적정성 — **달성**
A~E 전부 반영. 깊이 사다리(Stage 0→3)로 1인 리소스에 배급, "Stage N 요건 미충족→다음 금지" 게이트. 과대 아님. 목적 누락 없음.

### 7. 반증(실패 시나리오 능동 탐색) — **달성**
- 전수 스캔 허점: Recipe 0 step 5 "DO NOT conclude until all 20 categories are ✅/skip-logged for BOTH passes" + Rule 1 스킵 사유 강제 → "한 구역만 파기"는 매트릭스에 능동적 허위기재를 해야만 가능(수동 중단으로는 불가). 하드 락은 아니나 절차적으로 강제됨(문서형 스킬의 본질적 한계로 수용).
- Playwright 실행 불가 잔여 단계: ET API 호출 없음, CSV는 fallback 강등(SKILL:24,186 / recipes:14 "no CSV"), explodingtopics.com 접근 지시 없음(SKILL:21). **단 유료 애드온 탭이 두 참조 파일에 조작 대상처럼 남음 → N1**(미구독 시 페이월로 실행 불가).

### 8. 측정 가능성 — **달성**
점수 밴드(70+/50-70/<50), T밴드 4구간(공백 제거 D5), 단계 통과요건("in→out count 기록"), 검증 사다리 임계치(15%/3-of-10) 모두 측정 가능하게 정의.

---

## 추가 필수 점검 — Playwright 전용 제약

| 점검 | 결과 |
|---|---|
| explodingtopics.com 접근 지시 잔존? | **없음** ✅ (SKILL:3,21 금지) |
| ET API 호출/요금제 조회 필수 단계? | **없음** ✅ (Recipe 11 삭제; API Access는 ⛔ out-of-scope 마커) |
| CSV 다운로드 의존 필수 단계? | **없음** ✅ CSV는 fallback (SKILL:24,186 · recipes:14 · buttons Export=별도) / snapshot 주력 명시 ✅ |
| Glimpse/TickerTrends/JungleScout 조작 잔존? | **없음** ✅ (SKILL:23 "NOT used") |
| 유료 애드온 조작 잔존? | **잔존** ❌ — TikTok Insights ADD-ON($59/mo)이 `pro-data-fields.md:259-276`, `pro-buttons-and-filters.md:221-234`에 무경고 조작 대상처럼 서술 → **N1** |
| Playwright로 실행 불가 지시? | N1의 애드온 탭·컨트롤 = 미구독 시 페이월 → 실행 불가 |

---

## 3. 신규 결함 (Round 2 능동 색출)

- **[N1 · 차단] `references/pro-data-fields.md:259–276` 및 `references/pro-buttons-and-filters.md:221–234` — 유료 TikTok Insights ADD-ON($59/mo)이 out-of-scope 마커 없이 조작 가능 기능처럼 서술됨.**
  - **문제**: Round 1 D2는 Recipe 7의 애드온 **클릭 단계**만 강등했고, Round 1 D4는 두 참조 파일의 **API Access** 섹션만 ⛔ 마커 처리했다. 그 사이에 낀 **동일 유료 애드온의 데이터필드/탭 컨트롤 서술**은 두 파일에 그대로 남아 아무 경고가 없다.
    - `pro-buttons-and-filters.md:225` Tabs 표: "TikTok Insights ADD-ON | TikTok Overview + Top Recent Posts + Activity Over Time + Top Related Hashtags"
    - `pro-buttons-and-filters.md:230–234` "### TikTok Insights ADD-ON Tab Controls" — "Past Month/Past Week", "Last 12/6/3 Months" 콤보박스를 정상 조작 대상처럼 나열
    - `pro-data-fields.md:259,262,271` "TikTok Insights ADD-ON tab — BETA banner / Overview / Top Recent Posts" — 애드온 지표 필드 전량 서술, 무경고
  - **왜 차단인가**: SKILL.md:163이 사용자를 이 두 파일로 명시 라우팅("Filter taxonomy per section: `pro-buttons-and-filters.md`. Full field lists: `pro-data-fields.md`."). 즉 D4를 정당화한 논리("SKILL이 링크하므로 out-of-scope가 링크로 뚫린다")가 이 유료 애드온에도 **동일하게** 적용된다. Recipe 7(D2)과 API Access(D4)에는 경고를 붙였으면서 **같은 파일 안의 동급 유료 애드온에는 안 붙인** 비대칭 = 데스크로 즉시 고칠 수 있는 잔존 결함. 목적 C("ET API·유료도구·유료 애드온이 스킬에 남아있으면 결함") 직접 위반.
  - **주의(오판 방지)**: 무료 독립 섹션 `/pro/tiktok-insights`(Recipe 8, SKILL App Sections "TikTok Insights BETA")는 **정상 스코프**다. N1은 **제품 상세의 per-product "TikTok Insights ADD-ON" 탭**(유료)만을 가리킨다 — 둘을 혼동하지 말 것.
  - **수정 방향**: API Access와 동일 패턴으로, 두 파일의 TikTok Insights ADD-ON 서술 블록 최상단에 `> ⛔ OUT OF SCOPE — paid add-on ($59/mo), not operated by this skill. Fields recorded for reference completeness only; do not click/operate this tab.` 마커를 추가한다. (Recipe 7이 이미 쓴 문구와 일치시킬 것.)

---

## 관찰 (비차단, 정합성 참고)

- **[O1] 72% Dark Funnel 출처 라벨** — `opportunity-evaluation.md:165` / `SKILL.md:125`는 "72% … (Gartner)"로 표기. 그러나 raw `agent5:189`는 72% 인용문을 **inmotionmktg.com(citing research)** 출처로, `agent5:184-185`는 Gartner를 **별개의 61% rep-free** 통계로 기록한다. 수치(72%)와 근거 문서(synthesis:147이 이미 "(Gartner)"로 라벨)와는 일치하므로 리팩토링이 새 왜곡을 만든 것은 아니며 Round 1도 ✅로 승인했다. 차단하지 않되, 기회가 되면 "(B2B buyers begin in private channels; inmotionmktg.com citing research; 관련 Gartner 통계: 61% rep-free 선호)"로 라벨을 정밀화 권장.
- **[O2] 지표 개수 5 vs 6** — SKILL §3은 "5 indicators"(Growth/Speed/Seasonality/Volatility/Sentiment)로, `pro-data-fields.md:141` 및 `pro-buttons-and-filters.md:100`는 Forecast 포함 "6 indicators"로 표기. Forecast를 별도 토글로 취급하는 의도적 선택이며 기능적 결함 아님. 비차단.

---

## 4. 최종 판정

# **FAIL**

Round 1 결함 D1~D5는 **5건 모두 해소**됐고 핵심 수치는 전부 근거 추적된다. 그러나 Round 2 능동 색출에서 **N1(차단)** 이 발견됐다: $59/mo 유료 TikTok Insights ADD-ON이 SKILL이 명시적으로 링크하는 두 참조 파일(`pro-data-fields.md:259-276`, `pro-buttons-and-filters.md:221-234`)에 **out-of-scope 경고 없이 조작 가능 기능처럼** 남아 있다. 이는 목적 C("유료 애드온이 스킬에 남아있으면 결함")를 위반하며, D4가 같은 파일의 API Access에 붙인 ⛔ 마커·D2가 Recipe 7에 붙인 페이월 경고를 **동급 유료 애드온에는 붙이지 않은 비대칭 누락**으로, 데스크 편집으로 즉시 고칠 수 있다. §4-3에 따라 데스크로 고칠 수 있는 결함이 1개라도 있으면 FAIL이며 "조건부 PASS"는 존재하지 않는다.

## 재작업 (Round 3 진입 전 필수)

1. **[N1]** `pro-data-fields.md`의 "TikTok Insights ADD-ON tab — BETA banner / Overview / Top Recent Posts" 블록(259–276)과 `pro-buttons-and-filters.md`의 "Tabs" 표 애드온 행(225) + "TikTok Insights ADD-ON Tab Controls" 섹션(230–234)에 API Access와 동일한 `⛔ OUT OF SCOPE — paid add-on ($59/mo), do not operate` 마커 추가. Recipe 7(recipes:209) 문구와 일치시킬 것.
2. (권장·비차단) O1의 72% 출처 라벨 정밀화, O2의 5/6 지표 표기 각주 통일.

수정 후 새 general-purpose 적대적 검증 에이전트로 **Round 3** 재실행.
