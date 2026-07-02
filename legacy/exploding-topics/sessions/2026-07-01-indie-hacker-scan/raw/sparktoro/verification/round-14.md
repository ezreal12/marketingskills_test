# 규칙4 적대적 검증 — 라운드 14 (SparkToro 17개 후보목록 및 gaps.md 항목9 재정정 검증)

- 실행일: 2026-07-02
- 실행 방식: 신규 general-purpose 세션(fork 아님). 오케스트레이터의 "라운드13 지적 4건 전부 수정 완료" 주장을 전제하지 않고 전부 직접 재현.
- 검증 대상: candidates.md, gaps.md, phase-plan-and-candidates.md, SKILL.md("🚫 Excluded Data" 절), progress.md, round-1~13.md, CLAUDE.md 규칙4/6-3.

## 0. 배경 재확인

라운드13 FAIL 사유: gaps.md 17행(항목9)이 SKILL.md 원문의 "두 가지 서로 다른 배제 사유"(① get_prompts/get_brands = "AI-generated, not observed" 완전배제, ② get_bio_keywords/get_search_keywords/get_podcasts = "Conservative extra restriction"(OpenAI 후처리 미문서화), Playwright가 오히려 더 진짜 데이터)를 단일 근거로 뭉뚱그려 원문을 왜곡. 부수적으로 candidates.md 55행 "같은 근본원인" 단정에 헤지 필요.

오케스트레이터 주장: (1) gaps.md 항목9 2-사유 분리 재작성, (2) phase-plan 48행도 동일 구분으로 "정정하되 gaps.md를 유일 정본으로 포인터화", (3) progress.md 354행은 append-only 원칙상 미편집, 새 로그 항목으로 정정사실만 추가, (4) candidates.md 55행에 ⚠️ASSUMPTION 헤지 추가.

## 1. 체크리스트 판정 (CLAUDE.md §4-2 원문 기준)

1. **목적 달성도** — 부분 달성. gaps.md 항목9 자체의 2-사유 분리는 SKILL.md 원문과 정확히 일치(§2 참조)하여 라운드13이 지적한 "원문 왜곡"은 실제로 해소됨. 그러나 이 정정 과정에서 phase-plan-and-candidates.md 48행이 gaps.md 자신이 명시한 SSOT 규칙(중복 서술 금지, 포인터만 허용)을 위반하는 새 결함을 만들어냄(§3). "포인터화됐다"는 오케스트레이터 주장은 사실과 다름.
2. **근거 최신성** — 해당 규칙 적용 가능. SKILL.md는 세션 내 최신 버전(2026-07-02 확인, version: 2.1.0), 대조 시점도 오늘. 최신성 문제 없음.
3. **표본 적합성** — 해당 없음(설계 산출물 검증이므로 §4-2B 성격의 항목이 더 적합. 아래 재현 결과에서 다룸).
4. **표본 크기** — 해당 없음.
5. **데이터 독립성** — 해당 없음.
6~7. **해당 없음** (지시사항대로 스킵).
8. **확증편향/반대신호** — 이번 라운드는 "13라운드 연속 FAIL이니 이번엔 통과시켜야 한다"는 압력에 저항하고, 오케스트레이터가 강조하지 않은 각도(파일 경로·포인터 정확성)에서 신규 결함을 능동적으로 찾음(§3, §5). 확증편향 없이 신규 결함 확보.
9. **출처 추적성(핵심)** — **위반 발견**. phase-plan-and-candidates.md 48행이 gaps.md 항목9의 실질 내용(두 도구군의 구체적 사유·도구명)을 재서술한 뒤에야 "상세 근거는 gaps.md 항목9가 유일 정본"이라는 포인터를 덧붙임. gaps.md 자신의 1~3행짜리 헤더 규칙("다른 파일에는 갭 목록을 절대 중복 서술하지 않고, 이 파일을 가리키는 포인터만 남긴다")을 정면 위반. 사실 두 곳(gaps.md 항목9, phase-plan 48행)에 남아 향후 gaps.md가 또 수정되면(예: 라운드15) phase-plan이 다시 stale해질 구조적 위험이 그대로 재발.
10. **갭 명시** — gaps.md 항목9는 "해소됨"으로 표기돼 있으나, 위 9번에서 발견된 신규 결함(phase-plan 재파편화)이 gaps.md에 별도 항목으로 등재돼 있지 않음 — 이번 라운드가 찾은 신규 갭이 아직 문서화되지 않은 상태.

## 2. 재현: gaps.md 항목9 ↔ SKILL.md 원문 한 글자 단위 대조

- SKILL.md 14~24행(`.claude/skills/sparktoro/SKILL.md`) 재확인:
  - "AI Prompt Topics | `get_prompts`, `/prompts` | ... real search keywords are fed to an AI that generates 'likely' prompts — not prompts anyone was observed typing"
  - "Brands | `get_brands` | No corresponding report page exists anywhere in the app — a pure AI-inferred score with nothing to cross-check it against"
  - "**Conservative extra restriction**: `get_bio_keywords`, `get_search_keywords`, and `get_podcasts` all call OpenAI internally on first fetch, and exactly what that call does to the output is undocumented. ... read the equivalent Playwright page ... which surfaces real, licensed third-party data (MarketMuse search volume/CPC, actual episode counts and hosts) that the MCP versions don't even return."
- gaps.md 17행(항목9)과 대조한 결과:
  - get_prompts 사유: "실제 검색어를 AI에 넣어 '그럴듯한' 프롬프트를 생성한 것뿐 실제로 누가 입력한 프롬프트가 아니고" — 원문과 의미 일치.
  - get_brands 사유: "대응하는 리포트 페이지 자체가 앱에 없어 대조할 방법이 없는 순수 AI 추정치라 완전 배제(Playwright 대안도 없음)" — 원문과 의미 일치, "Playwright 대안도 없음"은 원문의 "완전 배제(Neither)" 취급과 정합.
  - get_bio_keywords/get_search_keywords/get_podcasts 사유: "최초 호출 시 내부적으로 OpenAI를 호출하는데 그 후처리 내용이 미문서화라 보수적으로 MCP 호출을 피하는 것" + "MCP 버전보다도 더 진짜인 실측 라이선스 데이터(MarketMuse 검색량/CPC, 실제 에피소드수·호스트)를 얻을 수 있어 Playwright로 대체 가능" — 원문의 "call OpenAI internally on first fetch", "undocumented", "real, licensed third-party data (MarketMuse search volume/CPC, actual episode counts and hosts)"와 정확히 대응.
  - **판정: 라운드13이 지적한 "원문 왜곡"은 실제로 해소됨.** 두 사유가 명확히 분리됐고, 세부 근거(도구별 이유)까지 원문과 일치. 이 부분은 PASS 요소로 인정.

## 3. 재현: phase-plan-and-candidates.md 48행 — "포인터화" 주장 검증

- 실제 48행 원문(전문 인용):
  > 2. `/sparktoro` 커맨드 재실행 중 **SparkToro 스킬 자체가 업데이트**됨: `get_prompts`/`get_brands`/`get_bio_keywords`/`get_search_keywords`/`get_podcasts` 5개 MCP 도구가 호출 금지됨(⚠️정정, 규칙4 라운드13 지적 반영: 사유는 단일하지 않고 두 가지임 — get_prompts/get_brands는 "관측 데이터가 아니라 AI가 지어낸 것"이라 완전 배제, get_bio_keywords/get_search_keywords/get_podcasts 3개는 반대로 "실제 데이터이나 MCP 경로가 미문서화된 OpenAI 후처리를 거쳐 보수적으로 회피"하는 것이며 Playwright 경로가 오히려 더 진짜인 실측 데이터를 준다 — 상세 근거는 gaps.md 항목9가 유일 정본).
- 이 문장은 **포인터가 아니다**. 도구명(5개 전부), 2-분류 구성(2개 vs 3개), 각 분류의 사유 요약("관측 데이터가 아니라 AI가 지어낸 것" / "실제 데이터이나 MCP 경로가 미문서화된 OpenAI 후처리를 거쳐 보수적으로 회피" / "Playwright 경로가 오히려 더 진짜인 실측 데이터")까지 전부 재서술한 뒤 문장 맨 끝에 "상세 근거는 gaps.md 항목9가 유일 정본"이라는 구절 하나만 덧붙였다. 이는 "포인터"가 아니라 "요약 재서술 + 형식적 포인터 라벨"이다.
- **직접 증거**: gaps.md 3행(파일 헤더 규칙)은 명시적으로 이렇게 규정한다 — "다른 파일(candidates.md, phase-plan-and-candidates.md 등)에는 갭 목록을 절대 중복 서술하지 않고, 이 파일을 가리키는 포인터만 남긴다." phase-plan 48행은 이 규칙을 **gaps.md가 명시적으로 이름까지 거론한 대상 파일에서** 직접 위반하고 있다.
- 이 결함은 라운드11이 candidates.md 55·59행에서 이미 지적한 "SSOT가 파일 경계 넘어 재파편화" 문제와 완전히 동일한 유형이 phase-plan-and-candidates.md 48행에서 재발한 것이다. "역사적 서사이므로 괜찮다"는 방어는 성립하지 않는다 — 이 문단은 "무엇을 논의했는가"(과거 사실: 스킬이 업데이트됐다, 그래서 태스크를 재작성했다)를 넘어 "그 사유의 구체적 내용"(사실 자체의 세부 분류·근거)까지 담고 있어, phase-plan 파일 자신의 편집원칙 배너("이 파일에는 더 이상 현재 상태·진행상태 서술을 일절 추가하지 않는다", "그 내용이 갭 관련이면 gaps.md에 쓰고 여기에는 그때 무엇을 논의/결정했는가만 남긴다")도 함께 위반한다.
- 향후 gaps.md 항목9가 또 수정되면(예: SKILL.md가 재차 갱신되거나 추가 오류가 발견되면) phase-plan 48행은 자동으로 갱신되지 않으므로 다시 두 파일이 어긋날 구조적 위험이 그대로 남아있다. 이는 라운드10~13이 반복 지적해온 whack-a-mole 패턴의 14번째 형태다.

## 4. 재현: progress.md 354행 처리 방식 검증

- 354행 실제 원문(미편집 확인): "SparkToro 스킬 업데이트 반영: get_prompts/get_brands/get_bio_keywords/get_search_keywords/get_podcasts MCP 5종 제외(AI추론 vs 실측 구분), 3종은 Playwright 실측 페이지로 대체."
- 이 줄은 그대로 남아있고(append-only 준수 자체는 사실), 아직도 "AI추론 vs 실측 구분"이라는 단일·모호한 표현을 쓰고 있어 **이 줄만 단독으로 읽으면 라운드13이 지적한 왜곡("5개를 단일 근거로 뭉뚱그림")이 그대로 남아있는 것처럼 보인다.**
- 그러나 progress.md는 시간순 로그이며, 이후 라운드10~14 항목들(414·415·417·418·419·420행)이 순차적으로 354행의 서술이 틀렸음을 지적하고 정정 경위를 기록하고 있다. 420행(최신 "결함 수정" 항목)에 "354행(이 줄 자체)은 과거 시점 실시간 로그이므로 직접 편집하지 않고 그대로 보존 — 대신 이 새 항목으로 정정 사실을 append"라는 명시적 해설이 있어, 로그를 처음부터 순서대로 읽는 미래 독자는 354행이 최신 정본이 아님을 알 수 있는 경로가 존재한다.
- 다만 354행 자체에도, 412행 이후 어딘가에도 "354행은 이제 stale하다"는 **인라인 마커(예: ⚠️표시)**가 없어, 이 로그를 처음부터 끝까지 읽지 않고 354행 근처만 발췌·인용하는 사람에게는 여전히 오도 소지가 있다. 다만 이는 append-only 원칙과 직접 충돌하는 강한 결함이라기보다는 "권장 개선"에 가깝다 — append-only 정책상 354행을 소급 수정하지 않는 것 자체는 CLAUDE.md가 금지하지 않으며, 오히려 규칙5의 "raw 보존" 정신과 합치한다. 이 항목은 **PASS 요소로 인정**하되 §5에서 경미 권고로만 남긴다.

## 5. 재현: candidates.md 55행 헤지 문구 확인

- 실제 55행(전체 파일 6번째 줄, `sed -n '55p'`로 정확히 이 문장임을 확인): "(⚠️ASSUMPTION, 규칙4 라운드13 지적 반영 — 헤지: 이 공백과 '방법B/ET Pass B 재스윕 미실행'이 실제로 같은 인과 사슬인지는 검증되지 않았다. 확실한 것은 둘 다 '17개 후보 중 다수의 ET Pass A/B 원류 정보가 애초에 기록되지 않았다'는 같은 데이터 부재에서 파생된 별개의 두 증상이라는 관찰뿐이다. 해소상태·담당 태스크는 gaps.md 항목2가 유일 정본, 여기서 재서술하지 않는다.)"
- 헤지가 실제로 삽입됐고, "인과관계"를 명시적으로 부정("검증되지 않았다")한 뒤 "별개의 두 증상"이라는 약한 주장으로 다운그레이드했다. 은근한 단정 뉘앙스는 남아있지 않다 — "확실한 것은 ~뿐이다"라는 제한 어법을 씀. **이 항목은 실질적으로 해소됨(PASS 요소).**
- 아울러 이 문장 자체가 "해소상태·담당 태스크는 gaps.md 항목2가 유일 정본, 여기서 재서술하지 않는다"는 순수 포인터 형식을 지키고 있어(§3의 phase-plan 48행과 대조적으로), gaps.md 항목2의 실질 내용을 재서술하지 않는다. candidates.md 쪽은 포인터 원칙을 올바르게 지킨 반면 phase-plan 쪽은 어겼다는 비대칭이 확인된다.

## 6. 재현: 파일 경로·포인터 정확성 전수 검토

| 포인터 표기 | 실제 대상 | 정확성 |
|---|---|---|
| phase-plan 48행 "gaps.md 항목9" | gaps.md 17행(9번 항목) | 정확 |
| candidates.md 55행 "gaps.md 항목2" | gaps.md 10행(2번 항목, 방법B 재스윕) | 정확 |
| candidates.md 59행 "gaps.md 항목4" | gaps.md 12행(4번 항목, 방법E 드롭) | 정확 |
| gaps.md 헤더 3행 "candidates.md, phase-plan-and-candidates.md 등" | 실재 파일명과 일치 | 정확 |
| progress.md 414·418행 "phase-plan-and-candidates.md 48행" | 실제 48행 | 정확(줄번호 밀림 없음) |

포인터가 **가리키는 대상 자체**는 전부 정확하다(엉뚱한 줄을 가리키는 사례 없음). 문제는 대상 지정의 정확성이 아니라, phase-plan 48행이 "포인터"라고 주장하면서 실제로는 포인터+재서술 혼합형이라는 내용상 결함이다(§3).

## 7. "특별히 직접 재현할 것" 5개 항목 요약

1. gaps.md 항목9 ↔ SKILL.md 원문 대조: **일치 확인, 세부 근거까지 정확**(§2).
2. phase-plan 48행 "포인터화" 여부: **거짓 — 실질 재서술 후 포인터 라벨만 부착, gaps.md 자신의 SSOT 규칙 위반**(§3). 이것이 이번 라운드 FAIL의 핵심 근거.
3. progress.md 354행 처리방식: **append-only 원칙은 지켰으나, 인라인 stale 마커 부재로 발췌독 시 오도 소지 있음(경미, PASS 저해 요소는 아님)**(§4).
4. candidates.md 55행 헤지: **실질적으로 인과관계 미검증으로 하향됨, 은근한 단정 없음, 포인터 원칙도 준수**(§5, PASS 요소).
5. 출처 URL·파일경로 표기 전수검토: **모든 포인터의 대상 지정은 정확**하나(§6), phase-plan 48행은 애초에 "순수 포인터가 아니라는 것" 자체가 결함이므로 "대상은 맞지만 형식이 규칙 위반"인 사례.

## 8. 최종 판정: **FAIL**

### 결함 목록 (구체적, 실행 가능)

**결함 1 (핵심, 재발 유형 — 14번째 whack-a-mole)**: `raw/sparktoro/phase-plan-and-candidates.md` 48행이 gaps.md 항목9의 실질 내용(도구명·2-분류·사유 요약)을 재서술한 뒤 형식적으로만 "gaps.md 항목9가 유일 정본"이라는 포인터 문구를 덧붙였다. 이는 gaps.md 자신이 3행에서 명시한 SSOT 규칙("다른 파일에는 갭 목록을 절대 중복 서술하지 않고, 이 파일을 가리키는 포인터만 남긴다" — phase-plan-and-candidates.md를 대상으로 명시)을 직접 위반한다. 라운드11이 candidates.md에서 지적했던 것과 동일한 유형의 결함이 다른 파일에서 재발했다.
- **수정 방향**: phase-plan 48행을 "`get_prompts`/`get_brands`/`get_bio_keywords`/`get_search_keywords`/`get_podcasts` 5개 MCP 도구가 호출 금지됨(⚠️정정, 규칙4 라운드13 지적 반영 — 상세 사유·분류는 gaps.md 항목9가 유일 정본, 여기서 재서술하지 않는다)"처럼 도구명 나열 이상의 "사유·분류 설명"을 전부 제거하고 순수 포인터로 재작성할 것. candidates.md 55·59행이 이미 이 형식의 올바른 선례이므로 그대로 모방하면 됨.

**결함 2 (경미, 권고 수준)**: progress.md 354행이 stale한 서술("AI추론 vs 실측 구분")을 그대로 담고 있는데, 354행 근처(또는 354행 직후 새 줄)에 "⚠️ 이 줄의 근거 서술은 라운드13에서 부정확함이 확인됨 — 최신 정본은 420행 이하 참조"같은 인라인 마커가 없어 로그를 처음부터 순서대로 읽지 않는 독자에게 오도 소지가 있다. append-only 원칙을 깨지 않는 선에서(354행 본문은 유지) 그 바로 다음 줄에 정정 포인터를 신설하는 것을 권고한다. 이 결함은 §4-2 10항(갭 명시) 기준으로는 "메울 수 있는 결함"에 해당하므로 FAIL 사유에 포함한다.

**결함 3 (문서화 누락)**: 이번 라운드에서 발견된 결함1(phase-plan 재파편화)이 gaps.md에 별도 항목으로 아직 등재되지 않았다. gaps.md는 "미해결 갭의 유일한 정본"이라 자처하는데, 방금 발견된 이 갭이 목록에 없다.
- **수정 방향**: gaps.md에 16번째 항목으로 "phase-plan-and-candidates.md 48행이 gaps.md 항목9 내용을 재서술(포인터 원칙 위반) — 미해소" 추가.

결함 1·3이 "데스크 작업으로 즉시 메울 수 있는데 안 메운 결함"에 해당하므로 CLAUDE.md §4-3 기준상 **조건부 PASS는 불가하며 FAIL**이다. "13라운드나 돌았으니 이번엔 통과"는 무편향 원칙상 고려하지 않았다.

다음 라운드 진입 전 결함 1·2·3을 전부 수정한 뒤 규칙4 검증 라운드15를 신규 general-purpose 에이전트(fork 아님)로 재실행할 것.
