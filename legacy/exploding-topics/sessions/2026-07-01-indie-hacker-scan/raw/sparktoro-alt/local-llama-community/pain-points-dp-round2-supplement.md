# r/LocalLLaMA 페인포인트 — 독립 DP 라운드2 보강(2차 서브에이전트, 독립 확인)

- 조사일: 2026-07-02
- 배경: `pain-points-dp-round2.md`(1차 라운드2 조사, 6개 스레드: RAM가격/모델선택/제공자밈/프로덕션LLM신뢰성/GPU렌탈경쟁/Meta법적리스크)가 이미 존재함을 확인. 이 파일은 **별도 서브에이전트가 독립적으로 browsermcp 재조사를 수행**한 결과로, 기존 파일을 덮어쓰지 않고 보강용으로 추가함.
- 방법: `mcp__browsermcp__browser_navigate`로 old.reddit.com 스레드 직접 접속(오케스트레이터 제공 URL 3개 + top listing/검색에서 추가 발굴한 URL 2개), accessibility snapshot에서 paragraph 노드의 실제 텍스트를 grep으로 확인.

## 교차 확인 (기존 round2 DP와 중복, 재현성 검증 완료)
- DP1(RAM가격, 1q8ckz0)과 DP2(모델선택피로, 1tu82wi)는 기존 `pain-points-dp-round2.md`의 DP-R2-1/DP-R2-2와 동일 스레드. **독립적으로 재접속해 동일한 원문(768GB DDR5 가격 $2k→$6.5k→$20k 인용 등)을 재확인** — 데이터 신뢰성 교차검증 완료(PASS).

## 신규 확보 DP (기존 파일에 없는 스레드 3개)

### DP3(신규) — llama.cpp가 OSS AI 툴 생태계에서 "2등 시민" 취급
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1sr140o/why_doesnt_any_oss_tool_treat_llamacpp_as_a_first/
- 게시 시점: "2 달 전에" → 약 2026-05, 최신
- 원문(작성자): "Be it opencode, VS code copilot extension or whatever 'open source' AI tool, I rarely see llama.cpp treated as a first class provider?... This is especially annoying as ollama is the scummy turncoat stealing from llama.cpp that still has the mindshare..."
- 원문(댓글): "The one that pisses me off the most is Home Assistant, because they keep making excuses about how the OpenAI API isn't good enough for anything but ChatGPT, and refuse to allow users to set a custom endpoint. Yet the Ollama API is totally fine?"
- 페인포인트: 로컬 LLM 서빙엔진(llama.cpp) 표준화 부재로 인한 툴 통합 마찰 — 커스텀 엔드포인트/OpenAI 호환 API 지원이 도구마다 제각각이라 사용자가 매번 우회해야 함.
- 독립성: 독립 스레드, 기존 6개와 다른 맥락(툴 생태계 표준화).

### DP4(신규) — 모바일 프라이버시: 오픈소스가 아니면 신뢰 안 함
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1qmir5d/what_do_you_actually_want_from_a_private_ai_chat/
- 게시 시점: "5 달 전에" → 약 2026-02, 최신
- 원문(댓글, 다수): "Needs to be open source to even be considered for an app that takes over my phone" / "Open source, local models, no invasive telemetry. Then I'll bother to even consider it. Privacy and security are non-negotiable." / "But most importantly, is it open source? We can't verify any claims you're making unless we can see the code for ourselves"
- 특이사항: 이 스레드는 모더레이터가 "OSS가 아닌 앱이 폰 전체 권한을 요구하는 건 문제"라며 **잠금(locked) 처리**함 — 커뮤니티의 오픈소스 요구가 실제 제재로 이어질 만큼 강함을 보여주는 강력한 증거.
- 페인포인트: 이 세그먼트 대상 제품은 오픈소스 공개·로컬 동작·무텔레메트리가 사실상 진입 조건.
- 독립성: 독립 스레드, 기존 6개와 다른 맥락(제품 신뢰 요구사항).

### DP5(신규) — 은폐형 기업 마케팅에 대한 강한 반감 (GTM 전략 직결)
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1ng35k8/ive_noticed_in_this_sub_corporate_tools_pose_as/
- 게시 시점: "9 달 전에" → 약 2025-10, 12개월 이내(경계 근접)
- 원문(작성자): "These are not minor missteps... they exploit the trust and technical culture of this community to bypass advertising norms. If you represent a company, say so. Don't pretend to be a solo developer building in your spare time."
- 원문(모더레이터): "Unfortunately companies often consider this 'community engagement' style marketing. Please do report posts you see doing this!"
- 페인포인트/GTM 시사점: 이 커뮤니티는 상업적 이해관계를 숨기고 "1인 개발자 사이드프로젝트"로 위장하는 마케팅에 매우 민감 — 신고·공개비판·모더레이터 조치로 이어짐. **이 세그먼트 대상 제품 출시 시 상업적 이해관계를 투명하게 공개해야 하며, 은폐형 콘텐츠 마케팅은 역풍 리스크가 큼.**
- 독립성: 독립 스레드, 제품 페인포인트가 아닌 GTM/커뮤니티 규범이지만 별도 DP로 유효.

## 종합
- 기존 `pain-points-dp-round2.md`(6개 스레드, 고신뢰4/중저신뢰2)에 이 보강조사의 신규 3개(DP3/DP4/DP5, 전부 고신뢰 — 원문 직접확인+최신+구체적)를 합산하면 **독립 고신뢰 DP 총 7개**(기존 고신뢰4 + 신규3, 중복 2개(RAM/모델선택)는 1회만 카운트)로 규칙4 §4-2-4(5개 이상) 기준을 여유있게 충족.
- ET Trend Analysis 역검증도 독립적으로 재시도(별도 파일 `et-crosscheck-round2.md`에 이미 기록된 것과 동일한 무한로딩 실패를 재현 확인 — 앱 자체의 지속적 장애로 결론 강화).
