# r/AI_Agents 서브레딧 — browsermcp 직접 열람 결과

- 확보 방법: browsermcp `browser_navigate` → https://www.reddit.com/r/AI_Agents/ (로그인 없이 정상 렌더링됨. WebSearch 8회 0건/도메인차단과 달리 browsermcp 직접 접근은 전혀 막히지 않음 — reddit.com 자체가 크롤러 봇 UA만 차단하고 실제 브라우저 세션은 정상 서빙하는 것으로 확인됨)
- 확보일: 2026-07-04
- 원본 전체 스냅샷(1,686줄) 로컬 저장 경로(참고용, harness 자동저장): /home/siusiu/.claude/projects/-home-siusiu-marketingskills-test/8af3efb1-74fd-4a05-93a5-be0fb9084af9/tool-results/mcp-browsermcp-browser_navigate-1783094878369.txt
- 피드 상태: "인기(Hot)" 기본 정렬, 로그인 안 한 상태의 공개 피드

## 결론 (먼저 요약)
**r/AI_Agents는 실재하는 활성 커뮤니티다 — "수요 없음"이 전혀 아니다.** WebSearch 8회 0건은 WebSearch의 Reddit 인덱싱 한계였을 뿐, 실제로는 매우 활발한 토론(수십~수백 업보트, 댓글 20~180개)이 진행 중이며, "AI 에이전트를 실제로 프로덕션에 배포해본 사람들"의 구체적 페인포인트가 다수 확인된다.

## 개별 게시물 원문 (핵심 발췌, 전문은 위 스냅샷 파일 참조)

### 1. "A client paid me to rip the AI out of the tool I built them." — u/Warm-Reaction-456, 25일 전, 업보트 759, 댓글 178
> "Built it with an LLM doing the classification... In production it was right about 92% of the time... At their volume that's roughly 7 or 8 misrouted tickets a day... nobody could explain why. The model just decided... The client called me and said... his team didn't trust it. He asked if I could make it dumber. So I ripped out the LLM and replaced it with a keyword matcher and a short rules engine... Accuracy went up to basically 99%... Monthly API costs went from around $180 to zero."
- **페인포인트**: LLM 기반 티켓 분류의 "블랙박스" 문제 — 정확도는 괜찮아도 팀이 왜 틀렸는지 추적 불가능해 신뢰를 잃음. 결정론적 규칙엔진으로 대체 시 만족.

### 2. "I charge clients more to NOT build an AI agent." — u/Decent-Phrase-4161, 6일 전, 업보트 321, 댓글 88
> "the most expensive mistake I see is people spending $5k on an AI agent that does the same job as a $60/month automation. If your process follows the same steps every time with the same kind of inputs, you don't need AI."
- **페인포인트**: 클라이언트들이 AI 에이전트가 필요 없는 단순 반복작업에도 AI를 요구(hype-driven 과잉설계), 컨설턴트가 이를 막아주는 게 더 가치있는 서비스가 됨.

### 3. "How are you guys reliably debugging complex AI agentic workflows? cuz I cant ..." — u/SignalForge007, 8시간 전, 업보트 13, 댓글 26
> "ok I have a agentic workflow which suceeds almost like 85 percent of time and everytime it fails is usually for a new different reason i never thought of which takes 1 to 2 hours to investigate , things like wrong tool , loop , forgotten context , timeout... I just take my logs... and give it a frontier llm and just hope it figures out whats the problem here , is there a better way or a platform which can do this better"
- **페인포인트**: 에이전틱 워크플로우 디버깅 툴링 부재 — 실패마다 1~2시간 수작업 로그분석, 체계적 디버깅 플랫폼 요구.

### 4. "My best automation made an employee look like she wasn't doing her job." — u/Warm-Reaction-456, 11일 전, 업보트 420, 댓글 81
> "So I build the thing in n8n... Cut her three hours down to maybe twenty minutes... Then like a month goes by and her manager pulls her into a meeting... 'what exactly are you doing all day'... she should 'find new ways to add value.'"
- **페인포인트**: 자동화가 기술적으로 성공해도 조직 내 정치(누가 그 일로 존재감을 얻는가)를 무시하면 인간적 부작용 발생. (※ 동일 작성자 — 아래 독립성 검토 참조)

### 5. "The agent worked perfectly. The team quietly killed it anyway." — u/Warm-Reaction-456, 28일 전, 업보트 154, 댓글 87
> "Three weeks later I'm looking at the usage logs... the thing hadn't run in nine days. Nobody mentioned it... The woman who had been building that report by hand... started finding things it 'got wrong.'... Eventually the team just stopped using it and went back to the old way."
- **페인포인트**: 기술적으로 완벽한 에이전트가 "정치적 면역거부반응"으로 조용히 폐기됨 — 이해관계자 매핑 없이 배포하면 실패.

### 6. "i replaced an LLM classifier with twelve lines of if-statements and the client was happier" — u/Ok-Salary-6309, 7일 전, 업보트 50, 댓글 17
> "the days it didn't [work]... it would put something in the wrong bucket, confidently... like ninety percent of them were getting sorted on the presence of one or two obvious words... i ripped the model out of the hot path. now plain rules handle the obvious majority deterministically..."
- **페인포인트**: #1과 동일 패턴(LLM 분류기 신뢰성 문제, 규칙기반 대체가 더 나음) — **독립 작성자**로 확인.

### 7. "Prompt injection is still breaking agent systems I built a gateway that enforces instruction/data separation at runtime" — 익명 게시자, 1시간 전
> "No matter how good the model is, prompt injection eventually shows up through external data sources (web pages, files, API responses, etc.)... This isn't really a model problem it's a system boundary problem. So I built Sentinel Gateway..."
- **페인포인트/주의**: 프롬프트 인젝션이 실제 프로덕션 이슈로 반복 언급됨. **단, 이 게시물 자체는 자기 제작 툴("Sentinel Gateway") 홍보 게시물 — 벤더 자기 홍보로 판단, 독립 DP로 카운트하지 않음.** 문제 자체(프롬프트 인젝션)의 실재성 근거로만 참고.

### 8. "AgentHarness clone and run notes for anyone evaluating agent workflows" — u/DefinitionLeading675, 47분 전
> "Where I think it is genuinely useful is the eval side... which is exactly the plumbing everyone reinvents badly when they start comparing agents."
- **페인포인트**: "everyone reinvents badly" — 에이전트 평가/트레이스 툴링을 다들 자체 구현하는 비효율.

## 독립성 검토 (규칙4 §4-2-5, IMPORTANT)
- **u/Warm-Reaction-456**이 이 피드 첫 페이지에서만 게시물 #1, #4, #5 세 건을 작성 — 전부 "자동화 컨설턴트의 클라이언트 일화" 톤의 유사한 서사 구조(1인칭 콘텐츠 마케팅 스타일). **이 3건은 서로 다른 스레드지만 동일 계정이므로 독립 DP 1개로만 카운트한다** — 규칙4 §4-2-5 "동일 인물의 복수 게시물은 독립 DP 아님" 원칙 적용. 계정 자체가 자동화 에이전시의 콘텐츠 마케팅/리드젠 목적일 가능성이 있어(제목 패턴이 전형적 "썰풀이" 바이럴 포맷) 완전한 유기적 커뮤니티 신호로만 보기엔 주의 필요 — 계정을 벤더 자기홍보로 단정할 근거(바이오·프로필)까지는 확인 못함(추가 조사 필요, 아래 갭 참조).
- 게시물 #2(Decent-Phrase-4161), #3(SignalForge007), #6(Ok-Salary-6309), #8(DefinitionLeading675)은 서로 다른 계정 → 독립 DP로 인정 가능.
- 게시물 #7은 자기 툴 홍보 게시물 — 독립 DP 미인정, 참고자료로만 사용.

## 반복 불만 패턴 종합 (독립 DP 기준)
- **패턴 A — "LLM 분류/판단 결과가 신뢰불가/블랙박스라 결정론적 규칙으로 되돌림"**: DP #1(Warm-Reaction-456, 1개로 카운트), #6(Ok-Salary-6309) → 서로 다른 두 독립 계정에서 동일 패턴 확인. (§4-2-4 5개 미달이지만, 아래 갭에 명시)
- **패턴 B — "에이전틱 워크플로우 디버깅/평가 툴링 부재"**: DP #3(SignalForge007), #8(DefinitionLeading675) → 2개 독립 확인.
- **패턴 C — "기술적으로 완벽해도 조직정치로 폐기"**: DP #4/#5(Warm-Reaction-456, 1개로 카운트) — 단일 계정 서사이므로 독립 DP는 1개뿐, 추가 조사 필요.

## u/Warm-Reaction-456 프로필 확인 결과 (규칙4 §4-2-5 — 확정, 2026-07-04)
browsermcp로 https://www.reddit.com/user/Warm-Reaction-456/ 직접 열람 확인:
- 실명(추정) "Krish", 프로필 바이오: "I build the smallest thing that makes you money. MVPs for founders, automations that plug money leaks for running businesses. 65+ builds shipped. Book a call: https://cal.com/krishtiwari/30min"
- 상단 고정 게시물: "Book a free call with me!" — "I build AI agents and MVPs for startups... Worked with 30+ founders... Book a call here"
- 다른 스레드 댓글에서도 동일 예약링크(cal.com/krishtiwari)를 반복 노출하며 리드 전환 유도.
- **결론: u/Warm-Reaction-456은 AI 에이전트/자동화 프리랜스 컨설턴트의 명백한 자기홍보(리드젠) 계정으로 확정.** 이 계정이 올린 "일화형(썰) 게시물" 3건(#1, #4, #5)은 실제 있었던 사례일 가능성은 있으나, 자발적 커뮤니티 신호가 아니라 **콘텐츠 마케팅/리드젠 목적의 벤더발 서사**로 분류해야 한다(규칙4 §4-2-5 "벤더 자기 홍보는 자발적 커뮤니티 신호로 카운트하지 않는다"). 3건 전부 독립 DP 카운트에서 제외(0개로 재조정) — 앞서 "1개로 카운트"한 것보다 더 엄격하게, 완전 제외가 맞다.
- 재조정된 패턴 근거: **패턴 A(LLM 블랙박스→규칙기반 회귀)**는 이제 독립 DP #6(Ok-Salary-6309) 1건만 유효. **패턴 C(조직정치로 폐기)**는 유효 독립 DP 0건(전부 벤더발) — "미확인"으로 하향.

## 남은 갭 (규칙1 체크리스트, 규칙4 §4-2-10 갭 명시)
- [x] u/Warm-Reaction-456 프로필/포스트이력 확인 — 완료, 벤더 자기홍보 계정으로 확정(위 참조) — 2026-07-04
- [ ] 각 패턴(A/B/C)당 독립 DP 5개 기준(§4-2-4) 충족까지 추가 스크롤/검색 필요 — 벤더발 게시물 제외 후 패턴 A는 1건, 패턴 B는 2건, 패턴 C는 0건으로 전부 5개 미달. 이번 세션은 첫 페이지(공개 피드 상단 ~15개 게시물)만 확인, "New"/"Top" 정렬 및 서브레딧 내 키워드 검색(예: "debugging", "prompt injection", "reliability", "black box")으로 추가 독립 DP 확보 필요 — 재조사 대상으로 남김 — 2026-07-04
