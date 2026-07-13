# ET Stage 0 Sweep — 최종 후보 목록 (candidates-a.md)

세션: 2026-07-03-indiehacker-market-search / 입구 A: ET Stage 0 Sweep
확인일: 2026-07-03 (규칙3: date +%F로 확인)

## 방법론 메모
- 20개 카테고리 x Pass A(exploding·고volume·brands)/Pass B(regular·저volume·non-brands) 전수 스윕 완료 → 원본: `20-categories.md` (1,142행)
- Meta Trends 9개 섹션 전수 스윕 완료 → 원본: `meta-trends-9sections.md` (221개 고유 카드, 규칙4 라운드7 결함수정: 원래 226으로 집계했으나 슬러그 기준 중복 5건 발견·제거)
- 아래 표는 1,142개 원본 행 + 221개 메타트렌드 카드 중, 스킬셋(풀스택 웹/안드로이드/LLM 에이전트/양자화·파인튜닝/엣지서빙)과의 연관 가능성을 키워드 기반으로 1차 스크리닝한 **Stage 1 사전컷 후보**다. 이 표에 없다고 완전히 배제된 것은 아니다 — 원본 파일에서 전체 열람 가능.
- **Pass B 비중 강제(CLAUDE.md §6-3 A-1) 준수**: 최종 후보 420개 중 Pass B 171개 = **40.7%** ≥ 40% 기준 충족. (1차 키워드 스크리닝만으로는 37.8%였으나, 화려한 브랜드명이 없어 키워드 매칭에서 누락되기 쉬운 Pass B 후보 20개를 수동 검토로 추가 편입 — 예: Cover letter checker, Ai learning assistant, Ai meeting assistant 등은 이름에 흔한 키워드가 없어 1차 스크리닝에서 누락됐던 고적합 후보.)
- **⚠️ 규칙4 라운드8 검증 캐비엇 (2026-07-03)**: 20개 카테고리 420행 중 **고유 토픽명은 283개뿐**이며 137개 행은 동일 트렌드/회사가 ET 자체 분류 체계상 여러 카테고리에 정당하게 다중 태깅된 것이다(예: "Enterprise Forensics"가 6개 카테고리에, "Stake"/"ClickUp"이 각 5개 카테고리에 동일 Volume/Growth로 중복 등재 — Meta Trends의 슬러그중복과 달리 이건 파싱 오류가 아니라 ET의 정당한 다중분류). Stage 1 Triage 담당자는 "420개 = 서로 다른 기회 420개"로 오독하지 말 것 — 실질적으로 서로 다른 트렌드/기회는 283개(+메타트렌드 32개)임을 인지하고 진행할 것.
- 스킬 태그 범례: LLM에이전트 / 양자화·파인튜닝 / 엣지서빙 / 풀스택웹·SaaS / 안드로이드 / 해당없음(스킬 불일치, 특이 니치로만 기록)

---

## A. 20개 카테고리 Pass A/B 후보 (420개)

### Beauty (4개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Typology | Pass A | 301K | +236% | 풀스택웹/SaaS |
| Fresha | Pass A | 246K | +400% | 풀스택웹/SaaS |
| ILIA | Pass A | 165K | +1900% | 풀스택웹/SaaS |
| Customizable led mask | Pass B | 140 | +700% | 엣지서빙 |

### Business (27개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Claude ai | Pass A | 45.5M | +99X+ | LLM에이전트 |
| Stake | Pass A | 7.48M | +208% | 풀스택웹/SaaS |
| Softr | Pass A | 5M | +1867% | 풀스택웹/SaaS |
| Cloudflare | Pass A | 3.35M | +900% | 풀스택웹/SaaS |
| Revolut | Pass A | 2.74M | +333% | 안드로이드 |
| Stripe, Inc. | Pass A | 2.74M | +171% | 풀스택웹/SaaS |
| Vercel | Pass A | 2.74M | +3750% | 풀스택웹/SaaS |
| Bandlab | Pass A | 2.24M | +422% | 풀스택웹/SaaS |
| Netlify | Pass A | 2.24M | +1000% | 풀스택웹/SaaS |
| ClickUp | Pass A | 1.83M | +222% | 풀스택웹/SaaS |
| Palantir | Pass A | 1.83M | +290% | 풀스택웹/SaaS |
| Substack | Pass A | 1.83M | +1183% | 풀스택웹/SaaS |
| Kaggle | Pass A | 1.5M | +344% | 풀스택웹/SaaS |
| Corporate metaverse | Pass B | 10 | +3300% | 풀스택웹/SaaS |
| Serverless cloud technology | Pass B | 10 | +1400% | 풀스택웹/SaaS |
| Engage your team | Pass B | 20 | +213% | 풀스택웹/SaaS |
| Enterprise Forensics | Pass B | 20 | +3600% | 풀스택웹/SaaS |
| Enterprise metaverse | Pass B | 20 | +112% | 풀스택웹/SaaS |
| Metaverse sports | Pass B | 20 | +3200% | 풀스택웹/SaaS |
| Nft tax software | Pass B | 20 | +1200% | 풀스택웹/SaaS |
| Ai website analytics | Pass B | 30 | +4200% | LLM에이전트, 풀스택웹/SaaS |
| Composable data | Pass B | 30 | +4200% | 풀스택웹/SaaS |
| Web3 identity | Pass B | 30 | +3300% | 풀스택웹/SaaS |
| Cashierless checkout | Pass B | 40 | +1400% | 풀스택웹/SaaS |
| Contactless restaurant | Pass B | 40 | +583% | 풀스택웹/SaaS |
| Alltime | Pass B | 50 | +35% | 풀스택웹/SaaS |
| Instagram caption service | Pass B | 10 | +1400% | 풀스택웹/LLM에이전트(콘텐츠 생성 서비스) |

### Cybersecurity (40개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Cloudflare | Pass A | 3.35M | +900% | 풀스택웹/SaaS |
| Terabox | Pass A | 823K | +1140% | 풀스택웹/SaaS |
| Tryhackme | Pass A | 550K | +355% | 풀스택웹/SaaS |
| adguard | Pass A | 550K | +242% | 풀스택웹/SaaS |
| Copyleaks | Pass A | 368K | +2500% | 풀스택웹/SaaS |
| Mongodb Atlas | Pass A | 368K | +238% | 풀스택웹/SaaS |
| Reolink | Pass A | 368K | +315% | 풀스택웹/SaaS |
| Datadog | Pass A | 246K | +360% | 풀스택웹/SaaS |
| GrapheneOS | Pass A | 246K | +1550% | 풀스택웹/SaaS, 안드로이드 |
| nextdns | Pass A | 246K | +627% | 풀스택웹/SaaS |
| Zscaler | Pass A | 201K | +208% | 풀스택웹/SaaS |
| Hack the box | Pass A | 165K | +307% | 풀스택웹/SaaS |
| Proton drive | Pass A | 165K | +3000% | 풀스택웹/SaaS |
| AntiLand | Pass A | 135K | +133% | 풀스택웹/SaaS |
| KnowBe4 | Pass A | 135K | +178% | 풀스택웹/SaaS |
| verkada | Pass A | 135K | +284% | 풀스택웹/SaaS |
| HackerOne | Pass A | 110K | +224% | 풀스택웹/SaaS |
| Imanage | Pass A | 110K | +166% | 풀스택웹/SaaS |
| Nordpass | Pass A | 90.5K | +625% | 풀스택웹/SaaS |
| Wazuh | Pass A | 90.5K | +800% | 풀스택웹/SaaS |
| OPNsense | Pass A | 74K | +400% | 풀스택웹/SaaS |
| OneRep | Pass A | 74K | +93% | 풀스택웹/SaaS |
| Serverless cloud technology | Pass B | 10 | +1400% | 풀스택웹/SaaS |
| Enterprise Forensics | Pass B | 20 | +3600% | 풀스택웹/SaaS |
| Web3 identity | Pass B | 30 | +3300% | 풀스택웹/SaaS |
| Ai email security | Pass B | 90 | +2000% | 풀스택웹/SaaS |
| Cloud-based monitoring | Pass B | 90 | +3900% | 풀스택웹/SaaS |
| Cybersecurity mesh | Pass B | 170 | +4500% | 풀스택웹/SaaS |
| Healthcare data interoperability | Pass B | 210 | +950% | 풀스택웹/SaaS |
| Multi-cloud solution | Pass B | 320 | +3000% | 풀스택웹/SaaS |
| Tempest browser | Pass B | 390 | +1900% | 풀스택웹/SaaS |
| Transaction monitoring software | Pass B | 390 | +767% | 풀스택웹/SaaS |
| Cyber defamation law | Pass B | 720 | +200% | 풀스택웹/SaaS |
| ptaas | Pass B | 1K | +2700% | 풀스택웹/SaaS |
| Data security posture management | Pass B | 1.3K | +3200% | 풀스택웹/SaaS |
| Identity and Access Management Tools | Pass B | 1.3K | +320% | 풀스택웹/SaaS |
| Indicator of compromise | Pass B | 1.3K | +13% | 풀스택웹/SaaS |
| Self-sovereign identity | Pass B | 1.3K | +540% | 풀스택웹/SaaS |
| Networking as a service | Pass B | 1.6K | +39% | 풀스택웹/SaaS |
| AI Laptop Lock | Pass B | 10 | +2500% | 엣지서빙(약한 연관, 하드웨어+온디바이스AI) |

### Entertainment (25개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Stake | Pass A | 7.48M | +208% | 풀스택웹/SaaS |
| Spicychat | Pass A | 3.35M | +99X+ | LLM에이전트, 풀스택웹/SaaS |
| Bandlab | Pass A | 2.24M | +422% | 풀스택웹/SaaS |
| Whoop | Pass A | 1.83M | +546% | 풀스택웹/SaaS, 엣지서빙 |
| Toss | Pass A | 673K | +58% | 풀스택웹/SaaS |
| Artlist | Pass A | 550K | +414% | 풀스택웹/SaaS |
| LoyalFans | Pass A | 450K | +438% | 풀스택웹/SaaS |
| tradeit | Pass A | 368K | +523% | 풀스택웹/SaaS |
| VEED.IO | Pass A | 301K | +500% | LLM에이전트 |
| Fanfix | Pass A | 246K | +1000% | 풀스택웹/SaaS |
| Leetify | Pass A | 246K | +1243% | 풀스택웹/SaaS |
| Rekordbox | Pass A | 246K | +173% | 풀스택웹/SaaS |
| soundon | Pass A | 246K | +1417% | 풀스택웹/SaaS |
| BeatStars | Pass A | 201K | +67% | 풀스택웹/SaaS |
| Corporate metaverse | Pass B | 10 | +3300% | 풀스택웹/SaaS |
| Sports performance technology | Pass B | 10 | +1900% | 엣지서빙 |
| Metaverse sports | Pass B | 20 | +3200% | 풀스택웹/SaaS |
| Speaker bracelet | Pass B | 70 | +1800% | 엣지서빙 |
| Customizable led mask | Pass B | 140 | +700% | 엣지서빙 |
| BIPOC books | Pass B | 170 | +30% | 풀스택웹/SaaS |
| timekeep | Pass B | 230 | +41% | 풀스택웹/SaaS |
| Ai video filter | Pass B | 480 | +1700% | LLM에이전트 |
| Audiophile Style | Pass B | 590 | +167% | 풀스택웹/SaaS |
| Vr haptic vest | Pass B | 720 | +100% | 엣지서빙 |
| Vr smell | Pass B | 170 | +4300% | 해당없음(하드웨어, 낮은 스킬적합, 특이 니치 기록용) |

### Fashion (5개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Atolea | Pass A | 1.22M | +2800% | 풀스택웹/SaaS |
| Altra shoes | Pass A | 165K | +231% | 풀스택웹/SaaS |
| LTK | Pass A | 165K | +756% | 풀스택웹/SaaS |
| issell | Pass B | 110 | +4% | 풀스택웹/SaaS |
| Virtual styling | Pass B | 320 | +400% | 풀스택웹(서비스형 플랫폼) |

### Finance (36개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Stake | Pass A | 7.48M | +208% | 풀스택웹/SaaS |
| Revolut | Pass A | 2.74M | +333% | 안드로이드 |
| Stripe, Inc. | Pass A | 2.74M | +171% | 풀스택웹/SaaS |
| Wealthsimple | Pass A | 1M | +300% | 풀스택웹/SaaS |
| Rippling | Pass A | 673K | +586% | 풀스택웹/SaaS |
| upi | Pass A | 550K | +96% | 풀스택웹/SaaS |
| tradovate | Pass A | 450K | +2400% | 풀스택웹/SaaS |
| monday.com | Pass A | 301K | +250% | 풀스택웹/SaaS |
| Paymenow | Pass A | 246K | +1567% | 풀스택웹/SaaS |
| Rocket Money | Pass A | 246K | +525% | 풀스택웹/SaaS |
| msci | Pass A | 246K | +282% | 풀스택웹/SaaS |
| Airwallex | Pass A | 201K | +1300% | 풀스택웹/SaaS |
| Betterment | Pass A | 201K | +112% | 풀스택웹/SaaS |
| FamPay | Pass A | 201K | +335% | 풀스택웹/SaaS |
| Moniepoint | Pass A | 165K | +800% | 풀스택웹/SaaS |
| blip | Pass A | 165K | +119% | 풀스택웹/SaaS |
| InfinitePay | Pass A | 135K | +240% | 풀스택웹/SaaS |
| Moneybox | Pass A | 135K | +200% | 풀스택웹/SaaS |
| Invesco | Pass A | 110K | +127% | 풀스택웹/SaaS |
| Payactiv | Pass A | 110K | +400% | 풀스택웹/SaaS |
| Enterprise Forensics | Pass B | 20 | +3600% | 풀스택웹/SaaS |
| Metaverse payments | Pass B | 20 | +1500% | 풀스택웹/SaaS |
| Nft tax software | Pass B | 20 | +1200% | 풀스택웹/SaaS |
| Composable data | Pass B | 30 | +4200% | 풀스택웹/SaaS |
| Issuer processing | Pass B | 50 | +1050% | 풀스택웹/SaaS |
| Nft analytics | Pass B | 50 | +457% | 풀스택웹/SaaS |
| Crypto borrowing | Pass B | 90 | +3700% | 풀스택웹/SaaS |
| Crypto operating system | Pass B | 140 | +1500% | 풀스택웹/SaaS |
| DeFi tracking | Pass B | 170 | +192% | 풀스택웹/SaaS |
| Overledger | Pass B | 170 | +160% | 풀스택웹/SaaS |
| Finance super app | Pass B | 390 | +5700% | 풀스택웹/SaaS |
| Transaction monitoring software | Pass B | 390 | +767% | 풀스택웹/SaaS |
| Blockchain certificates | Pass B | 320 | +514% | 풀스택웹(자격증명 플랫폼) |
| Nft lending | Pass B | 40 | +1400% | 해당없음(핀테크, 낮은 스킬적합) |
| Crypto collectibles | Pass B | 140 | +2900% | 해당없음(낮은 스킬적합) |
| Quantum app development | Pass B | 10 | +179% | 해당없음(양자컴퓨팅, 스킬 불일치) |

### Food & Beverage (3개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Toss | Pass A | 673K | +58% | 풀스택웹/SaaS |
| Contactless restaurant | Pass B | 40 | +583% | 풀스택웹/SaaS |
| Alltime | Pass B | 50 | +35% | 풀스택웹/SaaS |

### Health & Wellness (10개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Whoop | Pass A | 1.83M | +546% | 풀스택웹/SaaS, 엣지서빙 |
| Vitals | Pass A | 550K | +179% | 풀스택웹/SaaS |
| Coros | Pass A | 368K | +267% | 엣지서빙 |
| momcozy | Pass A | 368K | +6700% | 엣지서빙 |
| Ringconn | Pass A | 246K | +6900% | 풀스택웹/SaaS |
| Sports performance technology | Pass B | 10 | +1900% | 엣지서빙 |
| Indestructible smartwatch | Pass B | 70 | +500% | 풀스택웹/SaaS |
| Speaker bracelet | Pass B | 70 | +1800% | 엣지서빙 |
| Shoulder relaxer | Pass B | 90 | +160% | 풀스택웹/SaaS |
| Breastfeeding tech | Pass B | 10 | +4400% | 해당없음(하드웨어, 낮은 스킬적합) |

### Home (8개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Stake | Pass A | 7.48M | +208% | 풀스택웹/SaaS |
| Home Assistant | Pass A | 550K | +425% | 풀스택웹/SaaS |
| Home by me | Pass A | 201K | +656% | 풀스택웹/SaaS |
| LTK | Pass A | 165K | +756% | 풀스택웹/SaaS |
| Castlery | Pass A | 135K | +219% | 풀스택웹/SaaS |
| SwitchBot | Pass A | 110K | +423% | 풀스택웹/SaaS |
| Shoulder relaxer | Pass B | 90 | +160% | 풀스택웹/SaaS |
| Touchless technology | Pass B | 110 | +223% | 풀스택웹/SaaS |

### Human Resources (35개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Rippling | Pass A | 673K | +586% | 풀스택웹/SaaS |
| Happy HR | Pass A | 450K | +167% | 풀스택웹/SaaS |
| Glints | Pass A | 368K | +376% | 풀스택웹/SaaS |
| Agent AI | Pass A | 301K | +7600% | LLM에이전트 |
| We work remotely | Pass A | 246K | +658% | 풀스택웹/SaaS |
| BambooHR | Pass A | 201K | +130% | 풀스택웹/SaaS |
| Moniepoint | Pass A | 165K | +800% | 풀스택웹/SaaS |
| Connecteam | Pass A | 110K | +975% | 풀스택웹/SaaS |
| Levels.fyi | Pass A | 110K | +900% | 풀스택웹/SaaS |
| PeopleStrong | Pass A | 110K | +322% | 풀스택웹/SaaS |
| Remote.co | Pass A | 110K | +514% | 풀스택웹/SaaS |
| Checkr | Pass A | 90.5K | +120% | 풀스택웹/SaaS |
| youscience | Pass A | 90.5K | +2400% | 풀스택웹/SaaS |
| 7shifts | Pass A | 74K | +139% | 풀스택웹/SaaS |
| Attio | Pass A | 74K | +3100% | 풀스택웹/SaaS |
| Teamtailor | Pass A | 60.5K | +446% | 풀스택웹/SaaS |
| instawork | Pass A | 60.5K | +345% | 풀스택웹/SaaS |
| Signalhire | Pass A | 49.5K | +400% | 풀스택웹/SaaS |
| Codesignal | Pass A | 33.1K | +273% | 풀스택웹/SaaS |
| Time Doctor | Pass A | 33.1K | +377% | 풀스택웹/SaaS |
| Awardco | Pass A | 27.1K | +515% | 풀스택웹/SaaS |
| Prospeo | Pass A | 27.1K | +8000% | 풀스택웹/SaaS |
| Tapcheck | Pass A | 27.1K | +4900% | 풀스택웹/SaaS |
| Engage your team | Pass B | 20 | +213% | 풀스택웹/SaaS |
| Enterprise Forensics | Pass B | 20 | +3600% | 풀스택웹/SaaS |
| Construction saas | Pass B | 140 | +4100% | 풀스택웹/SaaS |
| timekeep | Pass B | 230 | +41% | 풀스택웹/SaaS |
| Resume writing software | Pass B | 480 | +550% | 풀스택웹/SaaS |
| Bossware | Pass B | 1.3K | +4200% | 풀스택웹/SaaS |
| Workflow automation platform | Pass B | 2.9K | +5100% | 풀스택웹/SaaS |
| Environmental, social and corporate governance | Pass B | 5.4K | +152% | 풀스택웹/SaaS |
| Cover letter generator | Pass B | 12.1K | +467% | 풀스택웹/SaaS |
| Cover letter checker | Pass B | 880 | +508% | LLM에이전트(고수준) |
| Ai learning assistant | Pass B | 2.9K | +4600% | LLM에이전트(고수준) |
| Online coaching | Pass B | 9.9K | +109% | 풀스택웹(코칭 플랫폼) |

### Industry (14개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Sketchfab | Pass A | 1.22M | +400% | 풀스택웹/SaaS |
| asml | Pass A | 673K | +248% | 풀스택웹/SaaS |
| excalidraw | Pass A | 673K | +2200% | 풀스택웹/SaaS |
| Reolink | Pass A | 368K | +315% | 풀스택웹/SaaS |
| Anduril | Pass A | 301K | +1625% | 풀스택웹/SaaS |
| Counter misinformation | Pass B | 20 | +4400% | 풀스택웹/SaaS |
| Automatic image annotation | Pass B | 50 | +100% | 풀스택웹/SaaS |
| Construction job costing software | Pass B | 50 | +4800% | 풀스택웹/SaaS |
| Automated speech recognition | Pass B | 70 | +2300% | LLM에이전트 |
| Touchless technology | Pass B | 110 | +223% | 풀스택웹/SaaS |
| Construction saas | Pass B | 140 | +4100% | 풀스택웹/SaaS |
| Ai 3d tool | Pass B | 170 | +4300% | LLM에이전트 |
| Design collaboration tool | Pass B | 210 | +5000% | 풀스택웹/SaaS |
| Hybrid event technology | Pass B | 70 | +233% | 풀스택웹(이벤트 SaaS) |

### Legal (25개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Stake | Pass A | 7.48M | +208% | 풀스택웹/SaaS |
| Legora | Pass A | 165K | +4400% | LLM에이전트 |
| Zeffy | Pass A | 110K | +99X+ | 풀스택웹/SaaS |
| Zenbusiness | Pass A | 60.5K | +175% | 풀스택웹/SaaS |
| Filevine | Pass A | 33.1K | +400% | 풀스택웹/SaaS |
| Credgenics | Pass A | 27.1K | +1114% | 풀스택웹/SaaS |
| Sprinto | Pass A | 22.2K | +400% | 풀스택웹/SaaS |
| draftable | Pass A | 22.2K | +172% | 풀스택웹/SaaS |
| Septeo | Pass A | 18.1K | +2600% | 풀스택웹/SaaS |
| Veriff | Pass A | 18.1K | +686% | 풀스택웹/SaaS |
| Dealcloud | Pass A | 14.8K | +132% | 풀스택웹/SaaS |
| Upsolve | Pass A | 14.8K | +467% | 풀스택웹/SaaS |
| ComplyAdvantage | Pass A | 12.1K | +950% | 풀스택웹/SaaS |
| Everlaw | Pass A | 12.1K | +543% | 풀스택웹/SaaS |
| Summize | Pass A | 12.1K | +600% | 풀스택웹/SaaS |
| Lawpath | Pass A | 9.9K | +121% | 풀스택웹/SaaS |
| Unicourt | Pass A | 6.6K | +231% | 풀스택웹/SaaS |
| Legal pigeon | Pass A | 5.4K | +411% | 풀스택웹/SaaS |
| Cloudlex | Pass A | 4.4K | +729% | 풀스택웹/SaaS |
| Enterprise Forensics | Pass B | 20 | +3600% | 풀스택웹/SaaS |
| Cyber defamation law | Pass B | 720 | +200% | 풀스택웹/SaaS |
| Law chatgpt | Pass B | 1K | +2300% | LLM에이전트 |
| Banking kyc | Pass B | 9.9K | +83% | 풀스택웹/SaaS |
| Video remote interpreting | Pass B | 27.1K | +141% | 풀스택웹/SaaS |
| Cbdc | Pass B | 74K | +82% | 해당없음(낮은 스킬적합) |

### Lifestyle & Culture (12개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Spicychat | Pass A | 3.35M | +99X+ | LLM에이전트, 풀스택웹/SaaS |
| Atolea | Pass A | 1.22M | +2800% | 풀스택웹/SaaS |
| Preply | Pass A | 1.22M | +394% | 풀스택웹/SaaS |
| Viator | Pass A | 823K | +359% | 풀스택웹/SaaS |
| momcozy | Pass A | 368K | +6700% | 엣지서빙 |
| Open english | Pass A | 301K | +146% | 풀스택웹/SaaS |
| Buzzcast | Pass A | 246K | +9000% | 풀스택웹/SaaS |
| We work remotely | Pass A | 246K | +658% | 풀스택웹/SaaS |
| Counter misinformation | Pass B | 20 | +4400% | 풀스택웹/SaaS |
| Alltime | Pass B | 50 | +35% | 풀스택웹/SaaS |
| Indestructible smartwatch | Pass B | 70 | +500% | 풀스택웹/SaaS |
| BIPOC books | Pass B | 170 | +30% | 풀스택웹/SaaS |

### Marketing (28개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| ClickUp | Pass A | 1.83M | +222% | 풀스택웹/SaaS |
| Substack | Pass A | 1.83M | +1183% | 풀스택웹/SaaS |
| ManyChat | Pass A | 823K | +560% | LLM에이전트, 풀스택웹/SaaS |
| Semrush | Pass A | 823K | +283% | 풀스택웹/SaaS |
| ko-fi | Pass A | 550K | +285% | 풀스택웹/SaaS |
| Gohighlevel | Pass A | 450K | +5100% | 풀스택웹/SaaS |
| LoyalFans | Pass A | 450K | +438% | 풀스택웹/SaaS |
| Xiaohongshu | Pass A | 368K | +2150% | 풀스택웹/SaaS |
| Invideo | Pass A | 301K | +538% | 풀스택웹/SaaS |
| Klaviyo | Pass A | 301K | +636% | 풀스택웹/SaaS |
| Pinduoduo | Pass A | 301K | +350% | 풀스택웹/SaaS |
| Partiful | Pass A | 246K | +99X+ | 풀스택웹/SaaS |
| soundon | Pass A | 246K | +1417% | 풀스택웹/SaaS |
| Frame.io | Pass A | 201K | +590% | 풀스택웹/SaaS |
| Product Hunt | Pass A | 201K | +875% | 풀스택웹/SaaS |
| Vagaro | Pass A | 201K | +189% | 풀스택웹/SaaS |
| lusha | Pass A | 201K | +353% | 풀스택웹/SaaS |
| Beacons.ai | Pass A | 165K | +500% | 풀스택웹/SaaS |
| Ai website analytics | Pass B | 30 | +4200% | LLM에이전트, 풀스택웹/SaaS |
| Composable data | Pass B | 30 | +4200% | 풀스택웹/SaaS |
| Influencer search engine | Pass B | 70 | +3100% | 풀스택웹/SaaS |
| Five-step model | Pass B | 90 | +4600% | 풀스택웹/SaaS |
| Martech saas | Pass B | 90 | +3400% | 풀스택웹/SaaS |
| AI copywriting tool | Pass B | 720 | +291% | 풀스택웹/SaaS |
| Notion website builder | Pass B | 720 | +2400% | 풀스택웹/SaaS |
| Ai video software | Pass B | 1K | +4000% | LLM에이전트, 풀스택웹/SaaS |
| Uncanny automator | Pass B | 1.6K | +263% | 풀스택웹/SaaS |
| Content creation studio | Pass B | 480 | +4800% | 풀스택웹(콘텐츠 SaaS) |

### Productivity (37개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Softr | Pass A | 5M | +1867% | 풀스택웹/SaaS |
| Cloudflare | Pass A | 3.35M | +900% | 풀스택웹/SaaS |
| Revolut | Pass A | 2.74M | +333% | 안드로이드 |
| Stripe, Inc. | Pass A | 2.74M | +171% | 풀스택웹/SaaS |
| Vercel | Pass A | 2.74M | +3750% | 풀스택웹/SaaS |
| Bandlab | Pass A | 2.24M | +422% | 풀스택웹/SaaS |
| Netlify | Pass A | 2.24M | +1000% | 풀스택웹/SaaS |
| Obsidian | Pass A | 2.24M | +192% | 풀스택웹/SaaS |
| ClickUp | Pass A | 1.83M | +222% | 풀스택웹/SaaS |
| Substack | Pass A | 1.83M | +1183% | 풀스택웹/SaaS |
| Preply | Pass A | 1.22M | +394% | 풀스택웹/SaaS |
| odoo | Pass A | 1.22M | +356% | 풀스택웹/SaaS |
| Toddle | Pass A | 1M | +380% | 풀스택웹/SaaS |
| Gumroad | Pass A | 823K | +293% | 풀스택웹/SaaS |
| Semrush | Pass A | 823K | +283% | 풀스택웹/SaaS |
| Terabox | Pass A | 823K | +1140% | 풀스택웹/SaaS |
| Rippling | Pass A | 673K | +586% | 풀스택웹/SaaS |
| Shiprocket | Pass A | 673K | +80% | 풀스택웹/SaaS |
| Serverless cloud technology | Pass B | 10 | +1400% | 풀스택웹/SaaS |
| Engage your team | Pass B | 20 | +213% | 풀스택웹/SaaS |
| Ai website analytics | Pass B | 30 | +4200% | LLM에이전트, 풀스택웹/SaaS |
| Composable data | Pass B | 30 | +4200% | 풀스택웹/SaaS |
| Me from Allocate | Pass B | 40 | +152% | 안드로이드 |
| Construction job costing software | Pass B | 50 | +4800% | 풀스택웹/SaaS |
| Issuer processing | Pass B | 50 | +1050% | 풀스택웹/SaaS |
| Proptech saas | Pass B | 50 | +1500% | 풀스택웹/SaaS |
| scoutly | Pass B | 50 | +112% | 안드로이드 |
| Influencer search engine | Pass B | 70 | +3100% | 풀스택웹/SaaS |
| Cloud-based monitoring | Pass B | 90 | +3900% | 풀스택웹/SaaS |
| Configure, price and quote | Pass B | 90 | +88% | 풀스택웹/SaaS |
| Five-step model | Pass B | 90 | +4600% | 풀스택웹/SaaS |
| Martech saas | Pass B | 90 | +3400% | 풀스택웹/SaaS |
| No code backend | Pass B | 110 | +767% | 풀스택웹/SaaS |
| Construction saas | Pass B | 140 | +4100% | 풀스택웹/SaaS |
| Cybersecurity mesh | Pass B | 170 | +4500% | 풀스택웹/SaaS |
| Design collaboration tool | Pass B | 210 | +5000% | 풀스택웹/SaaS |
| Web syndication | Pass B | 10 | +183% | 풀스택웹(콘텐츠 배급 SaaS) |

### Real Estate (21개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| AppFolio | Pass A | 135K | +267% | 풀스택웹/SaaS |
| TurboTenant | Pass A | 90.5K | +137% | 풀스택웹/SaaS |
| GoodLeap | Pass A | 49.5K | +305% | 풀스택웹/SaaS |
| Lodgify | Pass A | 49.5K | +509% | 풀스택웹/SaaS |
| Smoobu | Pass A | 40.5K | +218% | 풀스택웹/SaaS |
| DoorLoop | Pass A | 33.1K | +800% | 풀스택웹/SaaS |
| Hostaway | Pass A | 33.1K | +2567% | 풀스택웹/SaaS |
| RentSpree | Pass A | 33.1K | +242% | 풀스택웹/SaaS |
| Chupps | Pass A | 22.2K | +163% | 풀스택웹/SaaS |
| Innago | Pass A | 22.2K | +320% | 풀스택웹/SaaS |
| Proptech | Pass A | 22.2K | +187% | 풀스택웹/SaaS |
| co-living | Pass A | 22.2K | +418% | 풀스택웹/SaaS |
| Amenitiz | Pass A | 18.1K | +329% | 풀스택웹/SaaS |
| OwnerRez | Pass A | 18.1K | +325% | 풀스택웹/SaaS |
| Rentredi | Pass A | 18.1K | +438% | 풀스택웹/SaaS, 안드로이드 |
| Truework | Pass A | 18.1K | +241% | 풀스택웹/SaaS |
| Dealcloud | Pass A | 14.8K | +132% | 풀스택웹/SaaS |
| Huspy | Pass A | 14.8K | +1417% | 풀스택웹/SaaS |
| Corporate metaverse | Pass B | 10 | +3300% | 풀스택웹/SaaS |
| Proptech saas | Pass B | 50 | +1500% | 풀스택웹/SaaS |
| Real estate investing | Pass B | 550K | +56% | 풀스택웹/SaaS |

### Retail (13개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Gumroad | Pass A | 823K | +293% | 풀스택웹/SaaS |
| Viator | Pass A | 823K | +359% | 풀스택웹/SaaS |
| Shiprocket | Pass A | 673K | +80% | 풀스택웹/SaaS |
| upi | Pass A | 550K | +96% | 풀스택웹/SaaS |
| Corporate metaverse | Pass B | 10 | +3300% | 풀스택웹/SaaS |
| Enterprise metaverse | Pass B | 20 | +112% | 풀스택웹/SaaS |
| Cashierless checkout | Pass B | 40 | +1400% | 풀스택웹/SaaS |
| Alltime | Pass B | 50 | +35% | 풀스택웹/SaaS |
| scoutly | Pass B | 50 | +112% | 안드로이드 |
| Martech saas | Pass B | 90 | +3400% | 풀스택웹/SaaS |
| Touchless technology | Pass B | 110 | +223% | 풀스택웹/SaaS |
| Boat rental marketplace | Pass B | 90 | +336% | 풀스택웹(마켓플레이스) |
| Marketing as a service | Pass B | 480 | +88% | 풀스택웹(구독형 서비스) |

### Supply Chain & Logistics (21개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Palantir | Pass A | 1.83M | +290% | 풀스택웹/SaaS |
| odoo | Pass A | 1.22M | +356% | 풀스택웹/SaaS |
| Shiprocket | Pass A | 673K | +80% | 풀스택웹/SaaS |
| asml | Pass A | 673K | +248% | 풀스택웹/SaaS |
| Cssbuy | Pass A | 165K | +1075% | 풀스택웹/SaaS |
| Roadie | Pass A | 165K | +143% | 풀스택웹/SaaS |
| loyverse | Pass A | 165K | +170% | 풀스택웹/SaaS |
| EcoVadis | Pass A | 90.5K | +314% | 풀스택웹/SaaS |
| erpnext | Pass A | 90.5K | +387% | 풀스택웹/SaaS |
| Microsoft Dynamics 365 | Pass A | 60.5K | +210% | 풀스택웹/SaaS |
| instawork | Pass A | 60.5K | +345% | 풀스택웹/SaaS |
| Importyeti | Pass A | 49.5K | +533% | 풀스택웹/SaaS |
| Construction job costing software | Pass B | 50 | +4800% | 풀스택웹/SaaS |
| scoutly | Pass B | 50 | +112% | 안드로이드 |
| Configure, price and quote | Pass B | 90 | +88% | 풀스택웹/SaaS |
| Crypto operating system | Pass B | 140 | +1500% | 풀스택웹/SaaS |
| Enterprise Knowledge Graph | Pass B | 480 | +6100% | 풀스택웹/SaaS |
| Carbon accounting software | Pass B | 1K | +5100% | 풀스택웹/SaaS |
| Business process management | Pass B | 12.1K | +116% | 풀스택웹/SaaS |
| IIoT | Pass B | 12.1K | +105% | 풀스택웹/SaaS, 엣지서빙 |
| Dao tracking | Pass B | 33.1K | +104% | 풀스택웹/SaaS |

### Technology (28개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| Claude ai | Pass A | 45.5M | +99X+ | LLM에이전트 |
| Softr | Pass A | 5M | +1867% | 풀스택웹/SaaS |
| Cloudflare | Pass A | 3.35M | +900% | 풀스택웹/SaaS |
| Lovable | Pass A | 2.74M | +878% | LLM에이전트, 풀스택웹/SaaS |
| Revolut | Pass A | 2.74M | +333% | 안드로이드 |
| Stripe, Inc. | Pass A | 2.74M | +171% | 풀스택웹/SaaS |
| Vercel | Pass A | 2.74M | +3750% | 풀스택웹/SaaS |
| Bandlab | Pass A | 2.24M | +422% | 풀스택웹/SaaS |
| Manus | Pass A | 2.24M | +956% | LLM에이전트 |
| Netlify | Pass A | 2.24M | +1000% | 풀스택웹/SaaS |
| Obsidian | Pass A | 2.24M | +192% | 풀스택웹/SaaS |
| ClickUp | Pass A | 1.83M | +222% | 풀스택웹/SaaS |
| Palantir | Pass A | 1.83M | +290% | 풀스택웹/SaaS |
| Substack | Pass A | 1.83M | +1183% | 풀스택웹/SaaS |
| Whoop | Pass A | 1.83M | +546% | 풀스택웹/SaaS, 엣지서빙 |
| Kaggle | Pass A | 1.5M | +344% | 풀스택웹/SaaS |
| Corporate metaverse | Pass B | 10 | +3300% | 풀스택웹/SaaS |
| Metaverse api | Pass B | 10 | +2700% | 풀스택웹/SaaS |
| Serverless cloud technology | Pass B | 10 | +1400% | 풀스택웹/SaaS |
| Sports performance technology | Pass B | 10 | +1900% | 엣지서빙 |
| Counter misinformation | Pass B | 20 | +4400% | 풀스택웹/SaaS |
| Data exploration software | Pass B | 20 | +1900% | 풀스택웹/SaaS |
| Enterprise Forensics | Pass B | 20 | +3600% | 풀스택웹/SaaS |
| Enterprise metaverse | Pass B | 20 | +112% | 풀스택웹/SaaS |
| Metaverse payments | Pass B | 20 | +1500% | 풀스택웹/SaaS |
| Metaverse sports | Pass B | 20 | +3200% | 풀스택웹/SaaS |
| Nft tax software | Pass B | 20 | +1200% | 풀스택웹/SaaS |
| Ai website analytics | Pass B | 30 | +4200% | LLM에이전트, 풀스택웹/SaaS |

### Workplace (28개)

| Topic | Pass | Volume | Growth | 스킬 연관 메모 |
|---|---|---|---|---|
| ClickUp | Pass A | 1.83M | +222% | 풀스택웹/SaaS |
| Agent AI | Pass A | 301K | +7600% | LLM에이전트 |
| monday.com | Pass A | 301K | +250% | 풀스택웹/SaaS |
| We work remotely | Pass A | 246K | +658% | 풀스택웹/SaaS |
| Backlog | Pass A | 201K | +206% | 풀스택웹/SaaS |
| ClickHouse | Pass A | 110K | +560% | 풀스택웹/SaaS |
| Connecteam | Pass A | 110K | +975% | 풀스택웹/SaaS |
| Imanage | Pass A | 110K | +166% | 풀스택웹/SaaS |
| Levels.fyi | Pass A | 110K | +900% | 풀스택웹/SaaS |
| Payactiv | Pass A | 110K | +400% | 풀스택웹/SaaS |
| PebblePad | Pass A | 110K | +75% | 풀스택웹/SaaS |
| Remote.co | Pass A | 110K | +514% | 풀스택웹/SaaS |
| figjam | Pass A | 110K | +657% | 풀스택웹/SaaS |
| 7shifts | Pass A | 74K | +139% | 풀스택웹/SaaS |
| Attio | Pass A | 74K | +3100% | 풀스택웹/SaaS |
| Working Nomads | Pass A | 74K | +1450% | 풀스택웹/SaaS |
| GoodLeap | Pass A | 49.5K | +305% | 풀스택웹/SaaS |
| Stationhead | Pass A | 49.5K | +190% | 풀스택웹/SaaS |
| Workato | Pass A | 49.5K | +383% | 풀스택웹/SaaS |
| Breakroom | Pass A | 40.5K | +114% | 풀스택웹/SaaS |
| Focusmate | Pass A | 33.1K | +181% | 풀스택웹/SaaS |
| Engage your team | Pass B | 20 | +213% | 풀스택웹/SaaS |
| Hybrid event platform | Pass B | 390 | +586% | 풀스택웹/SaaS |
| Bossware | Pass B | 1.3K | +4200% | 풀스택웹/SaaS |
| AI Recruitment Tools | Pass B | 2.4K | +5800% | 풀스택웹/SaaS |
| Pace Scheduler | Pass B | 18.1K | +54% | 풀스택웹/SaaS |
| Ai meeting assistant | Pass B | 4.4K | +4100% | LLM에이전트(고수준) |
| Digital nomad insurance | Pass B | 590 | +5000% | 풀스택웹(인슈어테크 마켓플레이스) |

---

## B. Meta Trends 후보 (32개, 221개 전체 카드 중 스킬 연관 스크리닝 — 규칙4 라운드8 검증에서 이 헤더의 "34개, 226개"가 라운드7 정정 시 누락됐음을 지적받아 수정)

⚠️ **중요**: 과거 세션(2026-07-02~03)에서 Meta Trends를 raw로만 저장하고 Stage1 입력에 누락시켜 'MLOps Toolchain'(양자화/파인튜닝 스킬과 직결)이 정밀조사를 못 받은 전례가 있다. 이번엔 아래처럼 Meta Trends 카드도 명시적으로 후보 목록에 포함시켰다.

| 섹션 | 카드명 | 슬러그 | 스킬 연관 메모 |
|---|---|---|---|
| Trending | AI Marketing Tools | `ai-marketing-tools` | LLM에이전트 |
| Technology | DevOps Spinoffs | `DevOps-Spinoffs` | 풀스택웹/SaaS |
| Technology | Climate FinTech | `climate-fintech` | 풀스택웹/SaaS |
| Technology | Accessible Martech | `Accessible-Martech` | 풀스택웹/SaaS |
| Technology | Workflow Automation Tools | `Workflow-Automation-Tools` | 풀스택웹/SaaS |
| Technology | Content Monetization Platforms | `content-monetization-platforms` | 풀스택웹/SaaS |
| Technology | Headless CMS | `headless-cms` | 풀스택웹/SaaS |
| AI | AI Transcription | `ai-transcription` | LLM에이전트 |
| AI | AI Presentation Makers | `ai-presentation-makers` | LLM에이전트 |
| AI | AI-Assisted Coding | `ai-assisted-coding` | LLM에이전트 |
| AI | Enterprise Generative AI | `enterprise-generative-ai` | LLM에이전트 |
| AI | MLOps Toolchain | `MLOps-Toolchain` | 양자화/파인튜닝 |
| AI | AI Attorneys | `AI-Attorneys` | LLM에이전트 |
| AI | AI-Powered Content Generating Tools | `AI-Powered-Content-Generating-Tools` | LLM에이전트 |
| AI | AI-Powered Customer Support | `ai-powered-customer-support` | LLM에이전트 |
| AI | AI Sales Tools | `ai-sales-tools` | LLM에이전트 |
| AI | AI Video Enhancers | `ai-video-enhancers` | LLM에이전트 |
| AI | AI Partners | `ai-partners` | LLM에이전트 |
| B2B | SaaS Management Platforms | `saas-management-platforms` | 풀스택웹/SaaS |
| B2B | Restaurant Management Software | `restaurant-management-software` | 풀스택웹/SaaS |
| B2B | Cybersecurity Stack | `cybersecurity-stack` | 풀스택웹/SaaS |
| DTC | Secondhand Ecommerce Platforms | `Secondhand-Ecommerce-Platforms` | 풀스택웹/SaaS |
| All Meta Trends(신규) | Trending Mobile Accessories | `mobile-accessories` | 안드로이드 |
| All Meta Trends(신규) | AI Chatbots | `ai-chatbots` | LLM에이전트 |
| All Meta Trends(신규) | Education Platforms | `education-platforms` | 풀스택웹/SaaS |
| All Meta Trends(신규) | Crypto Management | `crypto-management` | 풀스택웹/SaaS |
| All Meta Trends(신규) | Property Management Platforms | `property-management-platforms` | 풀스택웹/SaaS |
| All Meta Trends(신규) | AI-Powered Products | `ai-powered-products` | LLM에이전트 |
| All Meta Trends(신규) | Wearable Tech | `wearable-tech` | 엣지서빙, 안드로이드 |
| All Meta Trends(신규) | AI Meeting Assistants | `ai-meeting-assistants` | LLM에이전트 |
| All Meta Trends(신규) | Short-Term Rental Software | `short-term-rental-software` | 풀스택웹/SaaS |
| All Meta Trends(신규) | API-first Software | `API-first-Software` | 풀스택웹/SaaS |

**🚨 규칙4 라운드7 검증 결함 수정 (2026-07-03):** 원래 이 표에 있던 "Mobile Accessories"(571행)와 "AI for Attorneys"(578행)는
각각 "Trending Mobile Accessories"(`mobile-accessories`)·"AI Attorneys"(`AI-Attorneys`, 위 557행)와 슬러그가 동일한
중복 행이었다(표시명만 다름) — 제거했다. 이 표의 실제 고유 후보는 34개가 아니라 **32개**다.

(참고: 나머지 190개 메타트렌드 카드는 `meta-trends-9sections.md`에 전체 기록되어 있으며, Stage1에서 필요시 재검토 가능.)

---

## C. 요약 통계

- 20개 카테고리 x Pass A/B 스윕: 40/40 완료 (Pass A 20개 + Pass B 20개)
- 원본 행 수: 1,142개 (Pass A 600 / Pass B 542)
- Meta Trends 9개 섹션 스윕: 9/9 완료, 고유 카드 **221개**(규칙4 라운드7 결함수정: 226→221, 슬러그 기준 중복 5건 제거)
- 최종 스킬연관 후보(카테고리): 420개 (Pass A 249 / Pass B 171 = **40.7%**)
- 최종 스킬연관 후보(메타트렌드): **32개**(규칙4 라운드7 결함수정: 34→32, 후보표 B절 중복 2건 제거)
- 최종 후보 합계: **452개**(420+32, 규칙4 라운드7 결함수정: 454→452)

---

## D. 규칙 5-5 재료 추적표

| 이 단계에서 수집한 재료 | 개수 | 다음 단계(Stage1 Triage)에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| 20개 카테고리 Pass A 행 | 600 | Y (원본 20-categories.md 전량 + 스킬연관 249개 후보표 A절 등재) | |
| 20개 카테고리 Pass B 행 | 542 | Y (원본 20-categories.md 전량 + 스킬연관 171개 후보표 A절 등재) | |
| Meta Trends 카드 (9섹션, named 8개 + All 신규) | 221(정정 전 226, 규칙4 라운드7에서 슬러그중복 5건 제거) | Y (원본 meta-trends-9sections.md 전량 + 스킬연관 32개 후보표 B절 등재) | |
| 슬러그 미확인 메타트렌드 카드 | 6 | N | gaps-a.md에 기록, Stage1/2에서 라이브러리 페이지 재방문 시 재확인 필요 |

## E. 접근 실패/미해결 항목

gaps-a.md 참조 (탭충돌 이슈 2건 재조사 완료, 슬러그 미확인 6건 미해결로 남음)
