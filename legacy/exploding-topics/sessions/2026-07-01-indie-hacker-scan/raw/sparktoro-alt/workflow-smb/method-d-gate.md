# Workflow Automation SMB 셀프호스팅 — Method D 경쟁사 SMB 침투 재확인

조사일: 2026-07-02. 목적: ET Stage3가 확인한 대형펀딩 경쟁자(Gumloop $70.6M·Lindy $49.9M+·Relay $30M+·Bardeen $21.8M)가 "SMB 셀프호스팅" 세그먼트까지 실제로 침투하는지, 배포모델(셀프호스팅 지원 여부)을 근거로 재확인.

## 1. Gumloop
- 검색: "Gumloop self-hosted on-premise deployment option 2026" — 2026-07-02 접근.
- 확인: **퍼블릭 셀프호스팅 옵션 없음.** 주로 클라우드 호스팅 플랫폼("primarily cloud-based platform and can't be fully self-hosted"). 엔터프라이즈 등급에 한해 VPC/on-prem 배포가 비공개 협의로 존재할 가능성 시사되나 표준 공개 제공은 아님.
- 출처: automationatlas.io/answers/gumloop-review-2026(2026), cybernews.com/ai-tools/gumloop-vs-n8n(2026), budibase.com/blog/alternatives/gumloop(2026). (2026년 발행, 최신이나 3차 비교블로그 — 신뢰도 중간)

## 2. Lindy AI
- 검색: "Lindy AI self-hosted on-premise option enterprise deployment" — 2026-07-02 접근.
- 확인: **클라우드 전용 플랫폼("cloud-only platform")**. Enterprise 등급에 한해 "on-premise deployment, data never leaves their infrastructure"를 커스텀 옵션으로 언급하는 출처 있으나 표준 셀프호스팅 제품은 없음. SOC2/HIPAA/GDPR 등 컴플라이언스는 Enterprise 티어 전용.
- 출처: lindy.ai 자체 블로그/제품 페이지, cloudtalk.io/blog/lindy-ai-pricing(2026). (2026년, 최신)

## 3. Relay.app
- 최초 검색(오염 결과): "Relay.app self-hosted on-premise deployment option" → **docs.relay.md(전혀 다른 제품, 문서/마크다운 동기화 툴 "Relay Server")가 상위 결과로 혼입 — 동명이인 오염, 실제 워크플로 자동화 Relay.app 아님. 재검색으로 정정.**
- 재검색: `"relay.app" workflow automation cloud only deployment pricing SMB target` — 2026-07-02 접근.
- 확인: **"Relay.app is cloud-only with no self-hosting capability."** 가격 구조 자체가 SMB/솔로프리너 겨냥(Free/Professional/Team $138/월 10인) — SMB 고객을 명시적으로 타깃하나 셀프호스팅은 아예 제공하지 않음.
- 출처: relay.app 자체 pricing/features 페이지, workflowautomation.net/reviews/relay-app(2026), automationatlas.io(2026). (2026년, 최신)

## 4. Bardeen
- 검색: "Bardeen self-hosted on-premise deployment SMB target customer" — 2026-07-02 접근.
- 확인: **클라우드 전용("Bardeen operates as a cloud-only service, unlike alternatives such as n8n that offer self-hosting options")**. SMB向 Business 플랜($15/user/월, 팀기능) 존재 — SMB 타깃은 맞으나 셀프호스팅 미제공.
- 출처: bardeen.ai 자체 pricing 페이지, automationatlas.io/answers/bardeen-pricing-explained-2026(2026), 11x.ai(2026). (2026년, 최신)

## 결론 (Method D 판정)
**4개 경쟁자(Gumloop·Lindy·Relay.app·Bardeen) 전부 클라우드 전용이며, 셀프호스팅 자체를 표준 제품으로 제공하지 않는다.** Gumloop·Lindy는 Enterprise 등급 한정 커스텀 on-prem 협의 가능성만 시사(SMB 접근 불가 수준의 가격/영업 프로세스로 사실상 SMB에게는 닫힌 옵션). Relay.app·Bardeen은 아예 셀프호스팅 자체가 없음(명시적으로 n8n과 대비되는 특성으로 3차 소스들이 서술).

→ **"데이터 통제·비용·커스터마이징을 이유로 셀프호스팅을 원하는 SMB/기술팀" 세그먼트는 이 4개 대형펀딩 경쟁자로부터 구조적으로 절연된다** — 이들이 SMB 고객을 마케팅상 타깃하더라도(가격티어 존재), "셀프호스팅 자체가 안 됨"이라는 배포모델의 근본적 제약 때문에 이 세그먼트의 핵심 니즈(데이터 주권/비용상한/커스텀 노드)를 원천적으로 충족시키지 못한다.
→ 단, 이 절연은 **"경쟁자가 이 세그먼트를 인지·타깃하지 않는다"는 의미가 아니다** — SMB 고객 확보 경쟁 자체는 치열하다(가격티어로 명백히 SMB 겨냥). 절연되는 것은 "셀프호스팅을 요구하는 서브세그먼트"뿐이며, "셀프호스팅을 신경쓰지 않고 AI 에이전트 기능만 원하는 SMB"는 오히려 이 4개 경쟁자의 정면 타깃이다.
