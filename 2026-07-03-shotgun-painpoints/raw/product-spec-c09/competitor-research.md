# Raw — C09 제품 명세용 경쟁사/메커니즘 재조사 (2026-07-05, WebSearch/WebFetch)

## 1. dontkillmyapp.com / GitHub urbandroid-team/dont-kill-my-app — 정확한 실체 확인

- **결론: 코드 SDK/라이브러리가 아니라 "문서·가이드 웹사이트 + 커뮤니티 위키"다.** (WebFetch, https://dontkillmyapp.com/problem, 2026-07-05)
  - 미션 인용: "To help set things right whenever possible. Communicate these issues with users and provide them with hacks, workarounds and guides to keep their apps working."
  - 제공 내용: OEM별(Xiaomi/Samsung/OnePlus/Huawei 등) 문서 페이지, 워크어라운드 가이드, 벤더별 "부정 점수" 산정 방법론(transparency report), 개발자 FAQ에서 수집한 정보.
  - **명시적으로 "SDK도 벤치마크 앱도 아니다(not a benchmark app, SDK, or proprietary tool)"** — 오픈소스 문서.
- `about.md`(WebFetch, https://github.com/urbandroid-team/dont-kill-my-app/blob/master/about.md, 2026-07-05) 동일 확인: "hacks, workarounds and guides"를 제공하는 정보 저장소, 코드/SDK 컴포넌트 아님.
- 별도 저장소 `urbandroid-team/dontkillmy-app`(단수 아닌 "dontkillmy-app")는 "벤치마크 툴"이라 명명되어 있으나 이는 OEM 비표준 백그라운드 제한을 **측정**하는 도구이지, 앱에 통합해 회피·재개시키는 SDK가 아님 — 명칭 유사성으로 인한 혼동 주의(체크리스트에서 이미 인지, 확정).
- GitHub 이슈 검색 결과(WebSearch, 2026-07-05): 온디바이스 LLM 추론이나 "checkpoint/resume" 관련 이슈는 검색상 발견되지 않음 — 이슈들은 전부 특정 OEM의 특정 설정이 앱을 죽이는 사례 보고(예: Issue #1142, Motorola batterycare가 토글 상태 무관하게 매시 정각 백그라운드 프로세스를 죽임 — 요청 내용: "이 토글이 실제로 작동하게 하거나, ADB 없이 완전히 제거 가능하게 해달라"). 즉 원문 이슈들의 실제 요청 패턴은 **"이 OEM에서 정확히 어떤 설정을 꺼야 하는지 알려달라"**는 정보 요청이지, 코드 레벨 자동화 요청이 아님.

## 2. RunAnywhere (YC W26) — 실제 SDK 기능 확인

- WebSearch(2026-07-05) + WebFetch(https://docs.runanywhere.ai/, 2026-07-05) 확인.
- iOS/Android/React Native/Flutter 크로스플랫폼 온디바이스 AI SDK. 핵심 기능: LLM(스트리밍 텍스트생성, structured output, system prompt), STT(실시간 전사), TTS(신경망+시스템 음성), 모델 다운로드·관리(보안 다운로드/로드/다중모델 관리).
- **명시적 확인: "체크포인트/재개, 프로세스 킬 이후 상태영속화, 포그라운드서비스 타임아웃 대응"에 관한 언급이 문서 어디에도 없음.** 문서가 언급하는 "resume"은 모델 **다운로드** 재개(다운로드 중단 시 이어받기)이며, 추론 도중 상태 저장/재개와는 다른 기능(기존 raw/stage3-c09/02 노트와 일치, 재확인 완료).
- 오픈소스 SDK 저장소 존재(github.com/RunanywhereAI/runanywhere-sdks) — 라이선스/가격 세부는 이번 조사에서도 미확인(기존 갭 유지).

## 3. 플랫폼 메커니즘 — Android 15 FGS 타임아웃 정확한 동작 (WebSearch, developer.android.com, 2026-07-05)

- `dataSync`/`mediaProcessing` 타입 FGS는 24시간 롤링 윈도우 내 **총 6시간** 실행 가능. 타입별로 개별 집계(둘 다 쓰면 각각 6시간).
- 6시간 초과 시 시스템이 `Service.onTimeout(int, int)` 콜백 호출(Android 15+, API 35). **개발자는 이 콜백을 받으면 수 초 내로 `stopSelf()`를 호출해야 하며, 안 하면 시스템이 실패 처리(ANR류 취급).**
- 앱이 포그라운드로 복귀하면 타이머가 리셋됨.
- 테스트용 adb 명령 존재: `adb shell am compat enable FGS_INTRODUCE_TIME_LIMITS <package>` — Android15 미타겟 앱도 강제 테스트 가능.
- 이 메커니즘은 "타임아웃 콜백에서 정확히 무엇을 해야 하는가"(상태를 어디에 얼마나 저장해야 6시간 재시작 후 이어받을 수 있는가)에 대한 **표준 답이 없음** — Google은 "정리하고 멈춰라"까지만 규정, "어떻게 이어서 계산하는가"는 앱 개발자 몫. 이 공백이 C09의 차별화 지점(§3, §4 참조).

## 4. 종합 — 경쟁 지형 재확인

| 항목 | dont-kill-my-app | RunAnywhere | 우리 SDK(C09) |
|---|---|---|---|
| 형태 | 문서/위키(무료) | 코드 SDK(온디바이스AI 범용) | 코드 SDK(백그라운드킬 대응 특화) |
| OEM별 설정 회피 | O(수동 가이드) | X | O(자동 감지+권장액션 API) |
| 추론 상태 체크포인트/재개 | X(다루지 않음) | X(모델 다운로드 재개만) | **O(핵심 기능)** |
| Android15+ onTimeout 대응 | X | X | **O** |
| 유지보수 모델 | 크라우드소싱 커뮤니티 위키 | 벤처펀딩 스타트업(YC) | 크라우드소싱 OEM DB + 유료 SDK 코드 |

결론: 기존 candidates.md의 판정("이 좁은 각도엔 직접 경쟁사 없음")은 이번 재조사로도 뒤집히지 않음. 단, 두 경쟁 축(정보제공 vs 범용SDK) 각각의 "일부 기능"을 우리가 흡수·결합하는 포지셔닝이라는 점이 명확해짐 — dont-kill-my-app의 OEM DB를 자동화하고, RunAnywhere류가 못 하는 체크포인트/재개를 더한 것.

---

## 5. ROUND1 보강 조사 (2026-07-05, 적대적 검증 FAIL 대응) — 신규 WebSearch/WebFetch

### 5-1. 독립DP 추가 헌팅 결과 (결함1 대응)

**수행한 검색 경로(전부 신규, 2026-07-05):**
1. WebFetch `github.com/urbandroid-team/dont-kill-my-app/issues?q=is:issue+is:open` — 최신 오픈 이슈 12건 전문 제목 확인. 전부 특정 OEM 페이지 피드백/개별 기기 불만("Feedback for Xiaomi page", "Why not working" 등) — 온디바이스 LLM·추론·체크포인트 언급 **0건**.
2. WebFetch `github.com/urbandroid-team/dont-kill-my-app/issues?q=...inference OR model OR compute OR "long running"` — 검색 결과 12건 전부 벤더 피드백/오디오 재생 중단류(`#4109` realme 백그라운드 재생 중단 등) — 추론/모델/컴퓨트 특화 이슈 **0건**.
3. WebSearch "reddit r/androiddev on-device LLM inference killed background app process killed resume checkpoint" — **검색결과 0건**(WebSearch 자체가 링크 없음 반환).
4. WebSearch "stackoverflow foreground service onTimeout dataSync LLM on-device inference android" — 공식 Android 문서·B4X 포럼·Medium 글만 반환, StackOverflow 스레드 자체가 검색결과에 없음.
5. WebSearch `"llama.cpp" android background killed inference interrupted github issue` + WebFetch GitHub 검색 페이지(`ggml-org/llama.cpp` repo 한정) — Termux 관련 메모리킬 언급(#34, "android memory manager would kill termux as soon as the model started to load") 1건 발견되나, 이는 **모델 로딩 시점의 OOM킬**이지 "긴 추론 도중 백그라운드 전환→체크포인트 필요"라는 우리 시나리오B와는 다른 현상(모델 로드 실패, 재개 개념 자체가 성립 안 함). 독립DP로 인정 불가(현상 불일치).
6. WebFetch `github.com/google-ai-edge/mediapipe/issues?q=...` — 관련 이슈 0건(2021년 JS 데모 성능이슈 1건만, 무관).
7. WebSearch `"executorch" android LLM background killed OR "app killed" github issue` — 전부 네이티브 라이브러리 로딩 크래시(SIGABRT 등) 이슈, 백그라운드킬·체크포인트 무관.
8. WebSearch "XDA forum Xiaomi background app killed long running task AI inference local LLM" — XDA 기사 2건(`xda-developers.com/ran-my-local-llm-for-hours...`, `why-your-local-ai-app-feels-slow...`) 발견. WebFetch로 첫 번째 기사 본문 확인 시 **데스크톱(RTX 5090, LM Studio, Windows 11) 환경 얘기이며 안드로이드·백그라운드킬과 무관** — 오검색. XDA 포럼 스레드 2건(`xdaforums.com/t/...MIUI...`)은 WebFetch 시도 시 **HTTP 403**(봇차단, 규칙1 체크리스트 대상) — 제목상 "MIUI가 백그라운드 프로세스를 죽인다"는 일반 불만이나 LLM/추론 특정 여부는 본문 미확인.
9. WebSearch로 발견된 RunAnywhere 자사 블로그(`runanywhere.ai/blog/on-device-llm-android`)가 "Your app gets background-killed mid-inference because Android's LMK decided Spotify was more important"라고 서술 — **단, 이는 경쟁사(RunAnywhere)의 자사 마케팅 콘텐츠이지 실제 고객의 자발적 커뮤니티 발언이 아니므로 §4-2-5(데이터 독립성 — 벤더 자기 홍보 제외) 원칙상 독립DP로 카운트 불가.** 다만 "온디바이스 LLM 추론 중 백그라운드킬"이라는 현상 자체는 이 경쟁사도 문제로 인지하고 마케팅 소구점으로 쓰고 있다는 정황 증거로만 기록.

**결론(정직 표시): 신규 탐색 경로 9개 전부 수행했으나 독립DP 순증 = 0건.** 기존 candidates.md 갭1(독립DP 5개 미충족)은 **여전히 미충족 상태로 정식 재확정**한다 — "범위 밖이라 미실행"이 아니라 "실행했으나 못 채움"으로 상태 변경. 접근 실패(XDA 포럼 2건 403)는 아래 규칙1 체크리스트에 등재.

**규칙1 체크리스트(접근 실패):**
- [ ] https://xdaforums.com/t/is-there-any-way-of-not-having-miui-terminate-background-apps-every-few-hours.4641583/ — 온디바이스 LLM 추론과 백그라운드킬 불만의 연관성 확인 목적 — HTTP 403(봇차단) — 2026-07-05
- [ ] https://xdaforums.com/t/miui-kills-background-processes-and-possible-solution.3532397/ — 상동 — HTTP 403(봇차단) — 2026-07-05

### 5-2. 인접시장 가격 앵커 조사 결과 (결함3 대응)

**모바일 크래시리포팅/APM SDK 실제 공개가격(WebSearch, 2026-07-05):**

| 제품 | 가격 구조 | 확인된 수치 | 출처 |
|---|---|---|---|
| Firebase Crashlytics | 완전 무료, MAU 티어 없음 | $0 (사실상 시장의 "0원 기준선") | firebase.google.com/pricing (WebSearch 2026-07-05) |
| Bugsnag | 이벤트/스팬 기반 티어 | Free: 7,500 events+1M spans/mo. Select: $20/mo~ (5만~300만 events). Preferred: $33/mo~(10만~300만 events, 고급기능). Enterprise: 협의 | bugsnag.com/pricing (WebFetch 2026-07-05) |
| Instabug(현 Luciq로 리브랜딩) | 세션+기능 기반 티어, 세일즈led | Basic $249/mo($2,990/yr), Pro $499/mo($5,990/yr), Ultimate $749/mo($8,990/yr), Enterprise 협의 | WebSearch 2026-07-05(saasworthy/pricingnow 등 3개 출처 교차 확인) |
| Embrace | 세션 기반(RUM) | Teams(무료): 연 100만 세션까지. Pro: 30일 트라이얼 후 유료 전환, 정확한 $ 비공개(세션량 기반 커스텀 견적) | WebSearch 2026-07-05(g2/vendr 등) |

**해석 및 앵커링:**
- 소규모 개발자 대상 진입 티어는 **$0(Crashlytics, 완전 무료 대체재 존재) ~ $20~33/mo(Bugsnag Select/Preferred 하단)** 구간에서 시작하고, 세션리플레이·인앱설문 등 고급기능이 붙는 Instabug/Luciq는 **$249~749/mo**로 훌쩍 뜀 — 두 구간 사이에 상당한 공백이 있음.
- C09의 제안 가격(Solo $49/mo, Team $99/mo)은 이 스펙트럼에서 **"무료 대체재는 있으나(Crashlytics) 기능이 안 맞고, Bugsnag류 최하단 유료보다는 약간 위, Instabug류 세일즈led 티어보다는 한참 아래"**인 합리적 중간지대에 위치 — 단, 이는 **동일 카테고리(크래시리포팅)가 아닌 인접 카테고리 유추**이므로 여전히 근사 앵커일 뿐 직접 앵커는 아님(품목이 다름: 크래시 리포팅 vs 추론 체크포인트/재개는 가치제안이 다르므로 WTP가 그대로 이전된다는 보장 없음 — 이 한계는 §5·§7에 명시).
- **핵심 발견**: Firebase Crashlytics가 완전 무료라는 사실은 "개발자들이 진단/모니터링류 SDK에 돈을 내는 것 자체에 저항이 있을 수 있다"는 반대신호로도 읽을 수 있음(§8 반증에 반영 필요).

### 5-3. ROUND2 재검증 — Bugsnag·Instabug/Luciq 가격 앵커 오류 정정 (2026-07-05, WebFetch 직접 확인)

**배경**: 규칙4 적대적 검증 라운드2(`raw/spec-verify/verify-c09-round2.md`)에서 §5-2의 Bugsnag $20/$33, Instabug $249/$499/$749 인용이 1차 출처 미검증 상태로 등재됐다는 결함이 지적됨. WebSearch로 수집한 서드파티 애그리게이터(saasworthy/pricingnow 등) 수치를 공식 페이지 원문 대조 없이 그대로 표로 옮긴 것이 원인. 이번 라운드에서 두 공식 pricing 페이지를 WebFetch로 직접 재확인했다.

**WebFetch 1 — https://www.bugsnag.com/pricing (2026-07-05)**
- Free 플랜: "$0/month" (구체 무료 명시).
- Select 플랜: **"STARTING AT $0 /month"** — 이벤트량(5만~300만/월)·스팬량(100만~3억/월) 슬라이더에 따라 견적이 달라지는 구조이나, 페이지에 $20이라는 숫자는 등장하지 않음.
- Preferred 플랜("MOST POPULAR" 라벨): **"STARTING AT $0 /month"** — 마찬가지로 $33이라는 숫자는 페이지에 없음.
- Enterprise: "Custom plans for enterprises that need to scale" — 협의제, 비공개.
- **결론: ROUND1이 인용한 "Select $20/mo~, Preferred $33/mo~"는 공식 1차 출처로 재현되지 않는다.** ROUND1 조사 시 WebSearch로 얻은 서드파티 자료의 숫자를 공식 페이지 확인 없이 그대로 표에 옮긴 것으로 추정 — 정정 필요.

**WebFetch 2 — https://www.luciq.ai/pricing (2026-07-05)**
- 셀프서브 요금제(Basic/Pro/Ultimate처럼 구체 $ 숫자가 붙은 티어) 자체가 페이지에 존재하지 않음.
- 과금 축: "We charge only for users. Not logs, sessions, or traces." (DAU 기반) + "Flexible seats as your team grows... Only pay for who needs access." (시트 기반).
- CTA 전부 "Book a demo" — 구체 가격은 데모 요청 후에만 안내됨.
- FAQ: "If your average DAU consistently exceeds your current tier we'll reach out to discuss moving to the next tier" — 티어는 있으나 금액 비공개.
- Enterprise / Enterprise Premier 두 지원등급 언급되나 가격 없음.
- **결론: ROUND1이 인용한 "Basic $249/Pro $499/Ultimate $749"는 Instabug가 Luciq로 리브랜딩되며 폐지된 과거 셀프서브 요금제로 추정된다.** 현재 공식 페이지에는 이 숫자들이 전혀 등장하지 않고, 과거 셀프서브 가격도 서드파티 자료마다 상이(예: 별도 확인된 자료에서 $124/mo 언급도 존재 — 자료 간 불일치 자체가 신뢰도 저하 근거)해 화이트리스트 기준(공식 1차 출처 일치)을 충족하지 못한다.

**정정 요약표**

| 항목 | ROUND1 인용 | ROUND2 재확인 결과 | 처리 |
|---|---|---|---|
| Bugsnag Select | $20/mo~ | 공식 페이지 "STARTING AT $0/mo" — 구체 숫자 없음 | 정정: "구체 가격 비공개" |
| Bugsnag Preferred | $33/mo~ | 공식 페이지 "STARTING AT $0/mo" — 구체 숫자 없음 | 정정: "구체 가격 비공개" |
| Instabug/Luciq Basic/Pro/Ultimate | $249/$499/$749/mo | 셀프서브 폐지, 현재 DAU+시트 기반 데모전용(구체 숫자 없음) | 정정: "셀프서브 폐지, 엔터프라이즈 전용" + 과거가격 신뢰도 낮음(⚠️가정) 표기 |

**SPEC-DRAFT.md §5·§7·§8 반영**: 위 정정에 따라 "인접시장 앵커로 C09 가격이 두 구간 사이 합리적 중간지대"라는 ROUND1 논증은 철회하고, C09 가격($49/$99)을 앵커 없는 순수 ⚠️가정으로 하향 재분류함. 상세 수정 이력은 `ROUND2-FIXES.md` 참조.
