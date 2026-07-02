# 규칙4 검증 라운드 13 (신규 general-purpose 에이전트, fork 아님)

- 대상: `raw/sparktoro/candidates.md`, `raw/sparktoro/gaps.md`, `raw/sparktoro/phase-plan-and-candidates.md`
- 검증 시각: 2026-07-02
- 무편향 원칙 적용: "12라운드나 돌았으니 통과시켜도 된다"는 근거로 사용하지 않음. 기본값 FAIL, 결함 없음을 직접 재현으로만 입증.

## 판정: **FAIL**

## 체크리스트 10개 판정

1. **목적달성도** — 부분 달성. 세 파일 간 수치 불일치(get_prompts 등 5개 도구) 표면은 정정됐으나, 정정 과정에서 스킬 원문의 두 가지 서로 다른 배제 근거를 하나로 뭉뚱그리는 **새로운 왜곡**이 발생(아래 상세).
2. **근거최신성** — 인용 출처(SKILL.md v2.1.0, 2026-07-02 수정)는 최신. 날짜 표기 문제 없음.
3. **표본적합성** — 해당 없음(정책 문서 검증이므로 표본 개념 비적용).
4. **표본크기** — 해당 없음.
5. **데이터독립성** — 해당 없음.
6~7. **해당없음** — CLAUDE.md 원문대로 시장규모/경쟁사 항목은 이 페이즈에 비적용.
8. **확증편향/반대신호** — 오케스트레이터의 "정정 완료·완전 일치" 주장을 그대로 믿지 않고 SKILL.md 원문을 직접 열어 대조한 결과 반증 발견(아래). candidates.md 55행 신규 문구("같은 근본원인")도 타당성 자체를 의심하고 별도 평가함.
9. **출처추적성(핵심)** — **FAIL.** gaps.md 17행이 "5개 도구가 모두 'AI 추론이지 실측 관측 데이터가 아니다'라는 동일한 정책적 이유로 금지된다"고 서술하나, SKILL.md 14-24행 원문은 이걸 **두 개의 별개 근거**로 구분한다:
   - `get_prompts`/`get_brands` (+ MCP 도구가 없는 AI Insights Summary) = "🚫 Excluded Data — **AI-generated, not observed**" 절 소속. 근거: "AI inference dressed up as audience data, not something SparkToro observed."
   - `get_bio_keywords`/`get_search_keywords`/`get_podcasts` = **별도 문단** "**Conservative extra restriction**" 소속. 근거는 전혀 다름: "all call OpenAI internally on first fetch, and exactly what that call does to the output is undocumented." 이어서 Playwright 버전이 "real, licensed third-party data ... that the MCP versions don't even return"라고 명시 — 즉 이 3개는 "가짜 AI추론 데이터"라서 배제된 게 아니라, **진짜 데이터인데 미문서화된 OpenAI 후처리 단계를 거칠 위험이 있어 보수적으로 회피**하는 것이다.
   gaps.md는 이 구조적 차이를 지우고 5개 전부를 "AI 추론이지 실측 아니다"라는 단일 프레이밍으로 통합했다. 이는 라운드12가 지적한 "수치 오류"는 고쳤지만, 그 수정 과정에서 원문을 인용하는 척하며 원문의 논리 구조를 왜곡한 **신규 결함**이다(§4-2-9 정면 위반: "원문 근거로 재작성"이라 자칭하나 원문과 불일치).
10. **갭명시** — gaps.md 자체 형식(해소됨/실행경로확정/진행중/미해소 4값)은 유지되고 있으나, 위 9번 결함으로 인해 "해소됨" 처리된 항목9가 실제로는 미해소 상태다.

## "특별히 직접 재현할 것" 5개 항목 결과

1. **gaps.md 항목9 vs SKILL.md 원문 직접 대조** — 불일치 확인(위 9번 상세 참조). SKILL.md `/home/siusiu/marketingskills_test/.claude/skills/sparktoro/SKILL.md` 14-24행을 직접 Read했음. 원문은 "AI-generated, not observed"(3항목: AI Prompt Topics/Brands/AI Insights, 그중 도구 있는 건 get_prompts·get_brands 2개뿐)와 "Conservative extra restriction"(get_bio_keywords/get_search_keywords/get_podcasts, 사유: OpenAI 내부호출+미문서화)을 **명확히 별개 단락·별개 사유**로 구분. gaps.md는 이를 "5개 도구, 동일 정책적 이유(AI추론)"로 뭉뚱그려 왜곡.
   - 구조적 분류(완전배제 2 vs Playwright대체가능 3)와 Playwright 경로(`/bio-keywords`,`/keywords`,`/podcasts`)는 원문과 정확히 일치함(이 부분은 정확).
   - "18개 도구 목록에 전부 존재·로드됨"도 정확(현재 세션 도구 목록에 18개 SparkToro MCP 도구명 실존 확인, `create_report`+17개 `get_*`/`list_reports` = 18개).
2. **세 파일 완전 일치 재확인** — `grep -n "get_prompts"` 결과 gaps.md(17행)·phase-plan(48행)·progress.md(354행) 세 곳 모두 "5개, get_bio_keywords/get_search_keywords/get_podcasts 3개는 Playwright 대체 가능, get_prompts/get_brands는 완전배제"라는 **수치·분류는 이제 서로 일치**한다(라운드12가 지적한 수치 오류 자체는 해소됨). 그러나 세 파일 모두 위 9번의 동일한 원문 왜곡(단일 이유로 뭉뚱그림)을 공유하고 있어, "일치"는 됐으나 "일치하는 내용이 틀렸다."
3. **candidates.md 55행 연결근거 확인** — 문구 실존 확인: "(이 공백은 \"방법B/ET Pass B 재스윕 미실행\"과 같은 근본원인이다 — 해소상태·담당 태스크는 gaps.md 항목2가 유일 정본, 여기서 재서술하지 않는다.)" 논리적 타당성 평가: 두 갭은 사실 **서로 다른 근본원인**이다. gaps.md 항목2("방법B 미실행")는 "ET에서 새 스윕을 아예 안 했다"는 실행 누락이고, candidates.md 55행이 설명하는 갭은 "17개 후보 중 14개가애초에 Pass A/B 이분법 바깥 트랙(Meta Trends·Batch D)에서 나와 소급 분류가 불가능하다"는 **소급 적용 불가능성** 문제다. 전자는 "안 함"이고 후자는 "이미 다른 방식으로 했는데 나중에 만든 분류체계를 못 씌운다"는 것으로 원인의 성격이 다르다. 관련성은 있으나("Pass A/B 규율이 처음부터 전체 프로세스에 적용되지 않았다"는 상위 공통점) "같은 근본원인"이라는 단정은 헤지 없이 과확신된 신규 주장이며, 이전 라운드(Method E "시점 문제")에서 이미 지적된 것과 동일한 유형의 결함이다(검증 불가능한 인과 주장을 단정형으로 서술).
4. **숫자·목록 전수 재대조** — candidates.md "17개(9+6+2)"·gaps.md "15개 항목(9+2+1+3)"·phase-plan "17개 후보"·리포트 쿼터 "월 4개" 모두 세 파일 및 CLAUDE.md 원문과 일치 확인. Pass A/B 확정 3건(LocalLLaMA/Obsidian/기업AI거버넌스) 서술도 candidates.md 내부에서 일관. 이 부분은 결함 없음.
5. **synthesis.md 라운드 기록 무결성** — "## SparkToro 후보목록 — 규칙4 검증 라운드 기록" 섹션(1846행~) 아래 라운드 1~12 헤더가 순서대로 결번 없이 존재함(1848,1868,1885,1901,1916,1933,1951,1969,1988,2007,2027,2050행). 결함 없음.

## 최종 판정: **FAIL**

### 결함 목록 (구체적 파일·줄번호 + 수정 방향)

1. **[핵심] `gaps.md` 17행** — "5개(`get_prompts`/`get_brands`/`get_bio_keywords`/`get_search_keywords`/`get_podcasts`) 도구가 'AI 추론이지 실측 관측 데이터가 아니다'라는 정책적 이유로 MCP 호출이 금지된다"는 서술을 SKILL.md 14-24행 원문에 맞게 **두 개의 별개 근거로 분리**해서 재작성할 것:
   - get_prompts/get_brands (2개) = "AI-generated, not observed" 근거(AI가 지어낸 가짜 데이터).
   - get_bio_keywords/get_search_keywords/get_podcasts (3개) = **다른 근거**: "Conservative extra restriction" — 실제 데이터이지만 OpenAI 내부호출의 미문서화된 부작용 때문에 보수적으로 MCP 호출을 피하는 것. Playwright 버전은 오히려 "real, licensed third-party data"로 MCP보다 더 신뢰할 수 있다는 원문 뉘앙스까지 반영할 것.
2. **동일 결함이 `phase-plan-and-candidates.md` 48행, `progress.md` 354행에도 동일하게 존재** — gaps.md 수정 후 이 두 곳도 (포인터 방식이든 직접 서술이든) 같은 이유 구분을 반영해야 함. 현재는 세 파일이 "일치"하지만 "함께 틀려" 있음.
3. **[권장] `candidates.md` 55행** — "같은 근본원인"이라는 단정형 인과 주장에 헤지(예: "관련성이 있으나 독립적으로 검증되지 않은 추정") 또는 두 갭이 실제로 다른 성격(실행누락 vs 소급분류불가)임을 명시할 것. 최소한 이전 라운드에서 "Method E 시점 문제" 서술에 적용한 것과 동일한 캐비어트("이 연결은 검증 불가능한 추정") 패턴을 적용해야 §4-2-8(확증편향) 기준을 통과함.

### 12라운드 동안 반복된 패턴에 대한 코멘트

라운드11(4가지 표준상태값 통일)·라운드12(수치오류 발견)에 이어, 이번 라운드도 "한 곳의 결함을 고치는 과정에서 원문을 재인용하며 새로운 종류의 왜곡을 만드는" 동일 계열의 실패다. 다만 이번엔 숫자 불일치가 아니라 **원문의 인과/분류 구조 자체를 오독**한 것으로, 이전 라운드들의 grep 기반 대조(`#38|#35|#36`, `15개`, `get_prompts`)로는 발견되지 않았을 유형이다 — 실제로 grep은 "5개"라는 숫자 자체는 세 파일에서 일치시켰지만, 그 숫자에 붙은 "이유" 설명까지는 검증하지 않았다. 이는 규칙4가 요구하는 §4-2-9(출처추적성)이 "숫자 일치"가 아니라 "원문 의미 보존"까지 요구한다는 점을 재확인시킨다.
