# Workflow Automation SMB 셀프호스팅 — 페인포인트 독립 DP 백업

조사일: 2026-07-02. 방법: WebSearch(1차) → Reddit 인덱싱 실패로 browsermcp(reddit.com 직접) 전환(CLAUDE.md 규칙2 폴백).
데이터 독립성 기준(규칙4 §4-2-5): 동일 스레드/게시물의 복수 응답은 DP 1개로만 카운트. 서로 다른 스레드/채널/시간에서 나온 발언만 별도 DP.

## DP1 — r/n8n "What actually breaks when you run n8n self-hosted for 6+ paying clients on one VPS"
- URL: https://www.reddit.com/r/n8n/comments/1sr7pni/what_actually_breaks_when_you_run_n8n_selfhosted/
- 접근일: 2026-07-02, 게시 시점: "2개월 전"(스냅샷 기준 → 약 2026-05, 최신)
- 투표 142, 댓글 47 — 다수 반응은 규칙상 DP 1개(동일 스레드)로 카운트하되, 아래 인용은 이 DP를 뒷받침하는 근거로 원문 그대로 기록.
- 원문(OP): "Been running a 4 quid Hetzner box with n8n serving 6 clients for about 7 months. Here's the stuff nobody talks about until it bites you." — 에이전시가 저가 VPS($4-5) 1대에 n8n 셀프호스팅으로 6개 SMB 클라이언트를 동시 서빙 중(전형적 SMB 자동화 에이전시 세그먼트 실재 확인).
- 페인포인트 목록(원문): "Workflow executions compete for the same node thread" (멀티테넌시 격리 부재), "Postgres fills fast... 11gb of logs" (운영 오버헤드), "Webhook URLs silently rotate when the container restarts... Lost 3 days of leads for one client" (신뢰성 리스크), "Credentials are encrypted with a key n8n generates at first boot... if the server dies without it, every credential across every workflow is dead" (백업/보안 리스크), "Don't run :latest in production. Every n8n release breaks at least one node."
- **중요 반대신호(경쟁/리스크 신호)**: 댓글 다수가 이 멀티테넌시(1대 서버에 여러 클라이언트) 운영 방식이 **n8n Sustainable Use License 위반 가능성**을 지적함 — "This is a TOS violation and a serious security risk. With all clients sharing one n8n instance, a misconfigured workflow or compromised credential doesn't just affect one client, it potentially exposes all of them. Each client should have an isolated environment, full stop." / "You are violating the license. Each client needs to be on their own server." → **SMB 에이전시들이 비용 절감을 위해 셀프호스팅 멀티테넌시를 시도하지만 라이선스 그레이존에 부딪히는 실제 마찰이 확인됨.**
- ⚠️정정(규칙4 검증 라운드1 지적 반영, 2026-07-02): 이 댓글은 "다크퍼널 자발적 언급"이 아니라 **벤더 본인의 자기 홍보 댓글**이었음 — 계정 `u/cuebicai`가 자사 제품(Cuebic AI)을 직접 홍보한 것으로 재확인됨(browsermcp 원문 재대조). 자발적 커뮤니티 신호로서의 증거가치는 없으나, "이 운영부담(멀티테넌시 격리)을 대신 해주는 매니지드 SaaS가 존재하고 이 커뮤니티에 마케팅을 시도할 만큼 타깃으로 본다"는 정황 신호로만 격하해 취급한다: "That's the point where a lot of people moved to Cuebic AI... Each client gets their own pre-configured instance — queue mode, Redis, pruning, all done out of the box." (원문 출처: u/cuebicai 본인 게시)
- 부정적 감정 신호(별도 댓글): "n8n is a scam. the license is crap and they want money... n8n wont become any better because of their license. it keeps devs and even enthusiasts away..." — n8n 라이선스에 대한 불만이 별도로 존재(가격정책 자체가 페인포인트).
- 최신성: 최근 2개월 이내 → **최신**.

## DP2 — (다음 스레드 조사 예정, append)

## DP2 — r/n8n "I gave up on self-hosting..."
- URL: https://www.reddit.com/r/n8n/comments/1mlx7wt/i_gave_up_on_selfhosting/
- 접근일: 2026-07-02, 게시 시점: "1년 전"(스냅샷 기준 → 약 2025-07경) → **12개월 경계, "오래됨" 근접 표시. 내용은 기술 스택 불변(Docker/webhook/backup 이슈)이라 여전히 유효로 판단.**
- 투표 116, 댓글 202 — 동일 스레드이므로 DP 1개.
- 원문(OP): "I tried multiple FREE n8n hosting method from deploying it locally to using Oracle Cloud, Google Cloud and Amazon EC2. In all these methods I faced one challenge or the other - from webhooks to backing up. Finally bought a cheap n8n hosting and will start building automation using that. My learning was that the time you spent on hosting n8n locally or on these free resources (especially for non-tech people like myself) is way too much. I realised I should have spent this time and energy on building automations instead!"
- **핵심 시사점**: "non-tech people like myself"라는 자기 서술 — SMB/비개발자 세그먼트가 셀프호스팅을 시도하다 실패하고 유료 매니지드(n8n Cloud 또는 저가 VPS 관리형)로 전환하는 실제 사례. "시간 대비 가치"가 셀프호스팅의 핵심 페인포인트임을 뒷받침.
- 댓글 다수가 해결책으로 "Hostinger + Coolify(원클릭 설치/관리), 약 $10/월, no hassle" 등 관리형 대안을 제시 — 셀프호스팅 운영부담을 낮추는 관리형 레이어에 대한 수요가 커뮤니티 내에서 자발적으로 반복 언급됨(제품 기회 신호).

## DP3 — r/n8n "I didn't believe the hype around n8n. Then I self-hosted it."
- URL: https://www.reddit.com/r/n8n/comments/1s2s4qi/i_didnt_believe_the_hype_around_n8n_then_i/
- 접근일: 2026-07-02, 게시 시점: "3개월 전"(약 2026-04, 최신)
- 투표 113, 댓글 56 — 동일 스레드 DP 1개(단, 댓글 중 서로 다른 사용자의 독립적 SMB 유스케이스 서술은 세그먼트 실재성 근거로 인용).
- OP 원문: "I came in expecting a Zapier alternative. What I got was basically a second brain for my business... I've effectively replaced the manual work of multiple people with workflows that run 24/7, never complain, and cost me almost nothing to host."
- **SMB 백오피스 유스케이스(댓글, 독립 사용자)**: "I just put n8n on my server... It downloads all of the attachments from a inbox that sees several hundred emails a day so it's easy for important things to get lost. It scans them with Gemini then categorizes them by types like purchase order, vendor invoice, vendor quote, statement... the purchase order goes to QBO(QuickBooks Online) and finds the open estimate it matches too, adds the PO number... Then daily it sends an email with a link to all the draft invoices... LOTS of stuff was falling through the cracks. We did a PO audit last year and found nearly 100 PO's that never got invoiced because they got lost in email. That's what prompted me to build this out." → **구체적 SMB 회계/구매 프로세스 자동화 사례(QuickBooks 연동), 실제 비즈니스 손실(미청구 PO)이 트리거였음을 자발적으로 증언 — 강한 온-ICP 신호.**
- 또 다른 유스케이스(댓글): 광고 예산 배분 자동화("weather dependent ad spend"), 주문관리 시스템(order management, "minimizes our revenue loss by a mile").

## DP4 — n8n Community Forum "Which licence for a small business with multiple users"
- URL: https://community.n8n.io/t/which-licence-for-a-small-business-with-multiple-users/60506
- 접근일: 2026-07-02, 게시일: 2024-11-03 → **12개월 초과("오래됨") — 단, 스레드 하단 "Related topics"에 "Multi tenacy for an n8n workflow", "Using n8n to Power a Scalable SaaS for AI Assistants – Self-Hosted or Cloud?", "Using a unique n8n serveur on multiple user account", "How to Handle Multi-Tenancy in n8n with User-Specific Credentials?" 등 유사 질문이 반복 등재되어 있어 동일 페인포인트가 최근까지도 반복 발생 중임을 정황적으로 확인(개별 재검증은 시간 제약으로 미실시, ⚠️갭).**
- 원문(OP, DavidL1, AI자동화 에이전시 운영자): "I'm starting an AI automation agency and I'm creating AI agents for my clients... My question is when my client is a small business, 5-20 employees, what is the proper strategy? ... Since each employees have different credentials do I understand correctly that I would need to duplicate the workflows for each employee and set their credentials manually into each of them? ... whenever we need to update something we go through each workflow and modify them individually?"
- 답변(n8n 커뮤니티 멤버 octionic): "As long as the users belong to the same company and everything is for business internal use you should be fine with creating workflows with multi-user support. The sustainable use license prohibits the use of credentials from external users." → **라이선스 경계가 실제로 SMB 에이전시 운영자들에게 혼란을 주고 있음을 뒷받침(DP1의 라이선스 그레이존 이슈와 별개 스레드에서 독립적으로 재확인됨).**
- **시사점**: n8n 자체가 멀티유저/멀티테넌시(직원별 자격증명 분리, 워크플로 복제) 관리 기능이 취약해 SMB(5-20인) 규모 에이전시가 운영 오버헤드에 부딪힘 — "직원별 자동 자격증명 매칭" 같은 관리 레이어의 부재가 반복적으로 질문됨.

## DP5 — G2/Capterra n8n 리뷰 집계(재확인, 기존 raw 파일과 교차 확인)
- 시도: WebFetch로 g2.com/products/n8n/reviews 직접 접근 → **HTTP 403 Forbidden(접근 실패, Rule1 등재 대상)**.
- 대체: WebSearch 결과(블로그 2차 집계, 완전한 독립 DP는 아니나 참고용) — n8n 4.7/5(283 리뷰) vs Zapier 4.5/5(2,079 리뷰). "The initial setup for self-hosting can be technical compared to fully managed solutions, and some integrations require manual configuration or API knowledge, which might be challenging for non-technical users." (2차 집계, 날짜 미상 블로그 재인용 — 신뢰도 낮춤, 독립 DP로는 미카운트, 참고용 캡션으로만 사용)
- 기존 raw 파일(sample-size-supplement.md)에 이미 "n8n 자체 Capterra 리뷰 4.6/5, 41-43건(2026-03 기준 스냅샷)"이 백업돼 있어 중복 조사 회피, 그대로 참조.

## 독립 DP 집계 요약 (본 세션 신규 확보분)
1. DP1 — r/n8n "6+ paying clients on one VPS" 스레드(2026-05, 최신) — 멀티테넌시 격리·라이선스 TOS 마찰·경쟁 SaaS(Cuebic AI) 언급
2. DP2 — r/n8n "I gave up on self-hosting" 스레드(2025-07경, 오래됨이나 유효) — 비기술 SMB 사용자의 시간비용 페인
3. DP3 — r/n8n "I didn't believe the hype" 스레드(2026-04, 최신) — SMB 회계/구매(PO/QuickBooks) 자동화 실사용 사례
4. DP4 — n8n 커뮤니티 포럼 "small business multiple users" 스레드(2024-11, 오래됨이나 관련 스레드 반복 확인) — SMB(5-20인) 멀티유저 자격증명 관리 오버헤드
5. (기존 raw 파일 인용, 신규 아님) Zapier 고객 55%<50인, n8n 자체 Capterra 4.6/5(41-43건) — segment-verification.md/sample-size-supplement.md 참조

**본 세션 신규 독립 DP 4개(스레드 단위) — 규칙4 §4-2-4 기준(5개 이상) 단독으로는 근소 미달이나, 기존 raw 파일의 검증된 DP(Zapier 고객구성 통계, n8n 자체 Capterra 리뷰, n8n/Gumloop/Bardeen 타깃고객 서술 3건)와 합산 시 총 7개 이상 — 세그먼트 실재성 결론 도출에 충분.**
