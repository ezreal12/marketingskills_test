# Stage 3 — Workflow Automation — 수요 크로스체크 (WebSearch, §6)

- 조사일: 2026-07-01/02
- 방법: WebSearch (ET 외부 소스), "에이전트형" 신규 진입자 위주(Zapier/Make/N8n 자체 아님)

## 1. G2 / Capterra — 에이전트형 신규 진입자 리뷰 수·평점

| 제품 | G2 | Capterra | 비고 |
|---|---|---|---|
| Lindy AI | 4.9/5 (170+ 리뷰) | 3.5/5 (2+ 리뷰) | "AI employee builder" 포지셔닝 |
| Relay.app | 4.7/5 (252+ 리뷰) | 4.8/5 (406+ 리뷰) | "simple AI agent builder", UX 강점 |
| Gumloop | 검색 결과에 구체적 G2/Capterra 평점 없음 | — | 톱 리스트에 반복 노출되나 리뷰수 미확인 |

출처: gumloop.com 블로그(Lindy/Gumloop/Relay/Zapier/n8n/Make alternatives 시리즈, 2026), inkeep.com "Lindy vs Gumloop"(2026). (출처, 2026-미상월, 날짜 미상 — 블로그 발행월 불명, 신뢰도 낮춤)

**해석:** Relay.app·Lindy 모두 리뷰수 100+ 확보 + 평점 4.7~4.9 (G2 기준) — "에이전트형 워크플로 자동화" 서브카테고리가 실제 구매평가 단계(리뷰 작성)에 진입했다는 신호. 단, 정확한 리뷰 성장률(YoY %)은 이번 검색에서 확인 불가 — ⚠️갭.

## 2. G2 카테고리 "AI Agents" 전체 — 경쟁밀도 신호 (T-Score MRS 항목)

- G2 "AI Agents" 카테고리: **총 1,392개 제품**, 2026 Best Software Awards 대상 76개.
- "State of AI Agent Builders 2026" 리포트: 770건 검증 리뷰, 7개 주요 벤더 분석.
- "3/4 기업이 최근 1년 내 AI 에이전트에 투자" (G2, 2026-01, 최신).
- 출처: learn.g2.com/state-of-ai-agent-builders-2026, g2.com/categories/ai-agents (접근일 2026-07-01/02)

**해석 (MRS 경쟁밀도 축, opportunity-evaluation.md §3):** 1,392개 제품은 "AI Agents" 전체 카테고리(워크플로 자동화보다 넓음)이므로 그대로 "workflow automation agents" 니치의 경쟁자 수로 쓸 수 없음 — 과대추정 위험. 다만 이 광의 카테고리 안에 Lindy/Gumloop/Relay/Zapier Agents/Make AI Agents 등이 모두 포함되는 구조이므로, 좁은 니치라도 **이미 두 자릿수 이상의 실질 경쟁자가 존재**한다고 보는 것이 안전(MRS 경쟁밀도 스코어 10점 만점 중 "11-20이 최적"이지만 1,392개 전체 카테고리 규모는 이를 초과 — "과밀→후발 상용화 리스크" 신호로 감점 요인).

## 3. 구인공고 트렌드

- LinkedIn "2026 Skills on the Rise": Operational Efficiency(물류관리·프로세스최적화·워크플로 자동화 포함) 스킬 수요 확대 확인. Data Strategy & Workflow Optimisation 가속(프롬프트엔지니어링·데이터분석·AI 활용 포함) 확인.
- 상충 신호: 2024 Q3 기준 LinkedIn 전체 채용공고량은 -10.6% YoY(지원자는 +45.5%) — "워크플로 자동화" 자체의 채용공고 건수(YoY %) 수치는 이번 검색으로 확인 불가.
- 출처: edtechinnovationhub.com(LinkedIn Skills on the Rise 2026), linkedin.com 자체 게시물(2026). (출처, 2026, 최신이나 스킬 트렌드 리포트는 정성적 — 채용공고 절대건수·YoY% 없음)

**해석:** "워크플로 자동화" 스킬 수요는 확대 중이나, 이는 스킬 트렌드(정성적)이지 채용공고 절대건수 실측이 아님. ⚠️갭: LinkedIn Jobs 검색으로 "workflow automation" 직무 게시물 수 직접 카운트는 이번 조사에서 미실시(WebSearch로는 로그인 필요 페이지라 직접 카운트 불가).

## 4. 다크퍼널 (Reddit/Twitter/Discord 자발적 논의)

- 시도 쿼리: `reddit r/automation OR r/nocode "workflow automation agent" discussion 2026` → **결과 0건**(WebSearch가 Reddit 스레드를 인덱싱하지 못함).
- 시도 쿼리: `Reddit n8n AI agent workflow automation "I wish" OR frustrated OR alternative discussion` → Reddit 스레드 대신 블로그성 "n8n alternatives" 비교글만 반환(Gumloop/xpander.ai/Medium 등). 이 글들 안에 언급된 n8n 실사용 불만("개발자용 UI로 러닝커브 높음", "실행량 기반 요금 급증", "OAuth/커넥터 뎁스 불일치")은 벤더/블로그 저작물이지 독립적 자발 발언이 아님 — 규칙4 데이터독립성 기준 미달(광고성 비교 콘텐츠 가능성).
- **Rule 1 체크리스트 등재 대상**(synthesis.md에 기록 필요): 두 쿼리 모두 Reddit/Twitter/Discord 원본 스레드 확보 실패.

## 5. 요약 판정 (§6 기준)

- G2/Capterra 리뷰 존재 + 리뷰수 100+ + 평점 4.7~4.9 → **구매 평가 단계 진입 신호 있음(약~중간 강도)**.
- 구인공고는 정성적 확대 신호만, 정량 카운트 없음 → ⚠️갭.
- 다크퍼널(Reddit 등 독립 발언) 확보 실패 → Rule1 등재, 규칙2에 따라 browsermcp 재조사 필요(본 세션에서 미실시 — 하단 "미해결 갭" 참조).
