# 적대적 검증 — ET 스킬 리팩토링 Round 1

- **검증일**: 2026-07-01 (`date +%F` 확인)
- **검증 기준**: CLAUDE.md §4-2B (설계 산출물), §4-3 이진 판정
- **검증자 원칙**: 기본값 FAIL. 결함 없음을 입증해야 PASS. 떨어뜨리는 자.
- **검증 대상 파일**:
  1. `.claude/skills/exploding-topics/SKILL.md` (v2.0.0, 리팩토링됨)
  2. `.claude/skills/exploding-topics/references/opportunity-evaluation.md` (신설)
  3. `.claude/skills/exploding-topics/references/playwright-recipes.md` (Recipe 0/0b 추가)
- **근거 문서**: `exploding-topics-skill-improvement-plan.md`(v1 17개+v2), `deep-research-synthesis.md`(37개), `deep-research-raw/agent{1-5}-*.md`(2,126줄)

---

## 1. 체크리스트 항목별 점검 (§4-2B)

### 1. 근거 추적성 — **부분**
grep로 스킬의 핵심 수치를 근거 문서·raw와 1:1 대조. **대부분 추적됨**:

| 스킬 내 수치 | 근거 | 판정 |
|---|---|---|
| T<8(≈70% fail, within 24mo)/12-20(≈78%)/>20 | synthesis VI-1 + raw agent3:90,299,420 | ✅ |
| 검증 사다리 15% / 3-of-10 / Mom Test | plan §17, synthesis(개선17) | ✅ |
| 검색의도 전환율 informational ~<1% / commercial 2-5%+ | raw agent5:71,77 (DashClicks 인용) | ✅ |
| EU AI Act 2027-12-02 | synthesis VI-4 | ✅ |
| OpenAI 11 incidents/28d(2026-01), Assistants v1(2024-12), Sora(2026-04) | synthesis VI-3 | ✅ |
| 리텐션 91% vs 78-85% horizontal | synthesis VI-6, raw agent3 | ✅ |
| Dark Funnel 72% (Gartner) | synthesis V-1, raw agent5:189,249 | ✅ |
| 복합 SLA 99.8% / 17.5hr / p99 80× | synthesis VI-8 | ✅ |
| Hybrid 빌링 ~21% / ≥$49/mo | synthesis III-7, raw agent2 | ✅ |
| $9/mo 함정 → ≥$49–99/mo | raw agent2:71 ($49), agent4:177,401,438 ($99) | ✅ |
| ODI = Importance + max(Imp−Sat,0) | synthesis III-1 | ✅ |
| 가중치 25/20/20/15/10/10, 밴드 70/50 | plan §9 | ✅ |
| 블랙스완 게이트 5항 | synthesis VI-5 | ✅ |
| 8개 함정 (GT정규화·AI볼륨·미디어·지역착시 포함) | synthesis V-2/4/6/7 | ✅ |

- **미달 1건**: `opportunity-evaluation.md:32–34` SUBTRACT 레이어의 감점 폭 **"−10 to −20"** 은 synthesis·plan·raw **어디에도 없음**(grep 확인). 감점 레이어 개념(III-4)은 추적되나 **수치는 창작**이며 `⚠️ ASSUMPTION` 태그도 없음. 이 파일 line 5는 "미검증 가정은 ⚠️ ASSUMPTION 태그하라"고 스스로 지시했는데 그 규칙을 자기 감점 수치에 적용하지 않음.

### 2. 가정 명시 — **부분**
가중치는 "subjective — adjust per goal"로 표기(양호). 그러나 위 −10/−20 감점 폭은 기본값/가정 표기 없이 확정 루브릭처럼 제시. 숨은 가정 1건.

### 3. tech-push(목적 무관 잔존물) 색출 — **미달**
목적 A~E에 매핑되지 않는 **out-of-scope 잔존물**이 리팩토링된 파일에 남음:
- `playwright-recipes.md:281–288` **Recipe 11 "Check API Pricing"** — /pro/api로 이동해 유료 API 요금제(1K $1000 / 5K $2000 / 25K $4000)를 읽는 레시피. 목적 C가 "제거됐어야" 한다고 명시한 **ET API** 콘텐츠.
- `playwright-recipes.md:206–210` **Recipe 7**의 "TikTok Insights ADD-ON tab" 조작 단계 — v2-1이 "❌ 완전 제거"로 분류한 **$59/월 유료 애드온**.
둘 다 A~E 어느 목적과도 무관한 장식/잔존 절차.

### 4. 결과 vs 메커니즘 — **달성**
방법론이 사용자 결과(랭킹된 기회 발굴, WTP 분리, 수요 교차검증) 기반. 기능 자랑 아님.

### 5. 가격/사실 정합성 — **부분**
프롬프트가 지정한 수치(T밴드·15%/3-of-10·EU 2027-12·OpenAI 통계·91%) 전부 근거와 일치, 왜곡 없음. 단 항목1의 −10/−20 창작 수치 1건이 정합성 흠결.

### 6. 범위 적정성 — **달성(경미 흠결)**
A~E 모두 반영. 깊이 사다리로 1인 리소스에 맞춰 배급. 과대 아님. (경미: API·TikTok 애드온·물리상품 섹션 잔존이 약간의 군더더기.)

### 7. 반증(실패 시나리오 능동 탐색) — **달성**
시각 전용 지표→스크린샷, CSV 다운로드 불안정→fallback 강등, 대형 테이블 토큰 폭증→필터 선축소 등 실패 모드를 능동 대응. (한계: 전수 스캔 강제는 커버리지 매트릭스+"결론 금지" 지시라는 절차적 게이트로, 하드 락은 아님 — 스킬 문서의 본질적 한계로 수용.)

### 8. 측정 가능성 — **부분**
점수 밴드(70+/50-70/<50), 단계 게이트("단계 N 요건 미충족→다음 금지"), T밴드 정의됨. 경미 갭: T ∈ [8,12) 구간이 밴드에 없어 판정 공백(raw agent3:420은 "8-12 경계 성공률45%"로 정의). 프롬프트가 3밴드를 정답으로 제시하므로 비차단 관찰로 처리.

---

## 추가 필수 점검 — Playwright 전용 제약

| 점검 | 결과 |
|---|---|
| explodingtopics.com 접근 지시 잔존? | **없음** ✅ (SKILL:21 금지 명시) |
| ET API **호출** 필수 단계? | 없음(호출은 없음). 단 **API 요금제 조회 Recipe 11 잔존**(결함, 아래 D1) |
| CSV 다운로드 의존 필수 단계? | 없음. CSV는 fallback으로 강등 ✅ (SKILL:24,186 / recipes:14,19 "no CSV") |
| snapshot 주력 명시? | ✅ (SKILL:24, recipes:14 "Read via snapshot, not CSV") |
| Glimpse/TickerTrends/JungleScout/n8n 잔존? | **없음** ✅ (SKILL:23은 "NOT used"로만 언급 — 올바름) |
| ET API+n8n 자동화 잔존? | 없음(단 API 요금제 Recipe 11 잔존) |
| TikTok Insights 유료 애드온 의존 잔존? | **잔존**(Recipe 7, 결함 D2) |
| Playwright로 실행 불가 지시? | Recipe 7 애드온 탭은 미구독 시 페이월→실행 불가 가능(D2) |

---

## 2. 결함 목록

- **[D1] `references/playwright-recipes.md:281–288` — Recipe 11 "Check API Pricing" 잔존.**
  문제: 목적 C("ET API 제거")·SKILL 자체 선언("API: out of scope", SKILL:161,188 / "ET API ... are NOT used", SKILL:23)과 정면 모순되는 API 요금제 조회 레시피가 리팩토링된 파일(타임스탬프 7/1 10:00)에 그대로 남음.
  수정: Recipe 11 전체 삭제. (선택) SKILL App Sections 표의 API 행도 "out of scope"만 남기고 요금 세부는 제거.

- **[D2] `references/playwright-recipes.md:198–215` — Recipe 7의 "TikTok Insights ADD-ON tab" 조작 단계 잔존.**
  문제: v2-1이 "❌ 완전 제거"로 명시한 $59/월 유료 애드온(게시물수·조회·좋아요·Top 영상 = deep-research I-6와 동일 필드)에 의존. 미구독 계정에선 페이월로 Playwright 실행 불가. 목적 C의 "유료 애드온 제거" 위반.
  수정: 애드온 탭 단계(step 3–4) 삭제, 또는 "⚠️ 유료 애드온 — 미보유 시 페이월. 보유 확인 전 사용 금지"로 강등 명시.

- **[D3] `references/opportunity-evaluation.md:32–34` — SUBTRACT 감점 폭 "−10 to −20" 무근거·무태그.**
  문제: 감점 레이어 개념은 synthesis III-4로 추적되나 −10/−20 **수치는 어떤 근거 문서·raw에도 없음**(grep 확인). 같은 파일 line 5의 자기 규칙("미검증 가정은 ⚠️ ASSUMPTION 태그")도 미적용.
  수정: 근거 제시하거나 `⚠️ ASSUMPTION (default, tune per goal)`로 태그. 가중치처럼 "subjective — adjust" 문구 추가.

- **[D4 · 2차] map 참조 파일의 API 요금제 무경고 노출.**
  `references/pro-data-fields.md:347–359`, `references/pro-buttons-and-filters.md:294–296`가 API 요금제 4티어를 정상 구매기능처럼 서술. 이 파일들은 리팩토링 대상 3개에 포함되진 않으나 **SKILL:163이 사용자를 이 파일들로 라우팅**하므로 목적 C의 "API 제거"가 링크를 통해 뚫림. `pro-site-map.md:18`처럼 API 행을 blank/"out of scope"로 통일 권장.

- **[D5 · 관찰(비차단)] T-점수 밴드 8–12 구간 미정의.**
  `opportunity-evaluation.md:90`의 3밴드가 T∈[8,12)를 미분류. raw agent3:420은 해당 구간을 정의함. 프롬프트가 3밴드를 정답 기준으로 제시하므로 차단 결함으로 올리지 않되, 측정 가능성 보완을 위해 "8–12 = 경계" 추가 권장.

---

## 3. 최종 판정

# **FAIL**

목적 C(Playwright 전용·API/유료도구/유료애드온 제거)를 **데스크로 고칠 수 있는데 안 고친** 잔존 결함(D1 Recipe 11 API, D2 Recipe 7 TikTok 애드온)이 리팩토링된 파일에 남아 있고, opportunity-evaluation의 감점 수치가 무근거·무태그(D3)다. §4-3에 따라 고칠 수 있는 결함이 1개라도 있으면 FAIL이며, "조건부 PASS"는 존재하지 않는다.

## 4. 재작업 우선순위

1. **[D1]** Recipe 11 삭제 (목적 C 직결, 즉시).
2. **[D2]** Recipe 7 애드온 탭 단계 삭제 또는 "유료 애드온·페이월" 경고로 강등 (목적 C).
3. **[D3]** opportunity-evaluation −10/−20 감점 폭에 근거 or `⚠️ ASSUMPTION` 태그.
4. **[D4]** pro-data-fields.md / pro-buttons-and-filters.md의 API 요금제를 pro-site-map처럼 "out of scope"로 통일(SKILL이 링크하므로).
5. **[D5]** (권장) T-점수 8–12 경계 밴드 추가.

수정 후 새 general-purpose 적대적 검증 에이전트로 Round 2 재실행.
