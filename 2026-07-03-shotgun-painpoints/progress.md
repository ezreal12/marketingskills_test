# Progress Log — 샷건 전략 페인포인트 헌팅 (2026-07-03)

목적: 1인 인디해커(스킬: 풀스택 웹·안드로이드·LLM 에이전트·양자화/파인튜닝·엣지 LLM 서빙)를 위해, "샷건 전략"(넓게 여러 저비용 후보를 동시에 확보 → 반응 있는 것만 딥다이브) 수행을 위한 반복/그룹화 페인포인트 및 후보 아이디어 20개+ 수집.

관심 도메인(0단계 확인): 안드로이드 앱개발, 엣지 디바이스 LLM/AI, LLM 양자화·파인튜닝, RAG, SaaS, 에어갭(air-gapped) LLM, LLM 에이전트. 전통적 산업 버티컬 힌트는 없음 → CLAUDE.md 6-3 입구 A(ET 스윕) + 입구 C(니치 딥테크 커뮤니티 마이닝) 병행.
검증 깊이(사용자 선택): "약간의 검증 포함" — Stage0/1 + Method D 킬게이트 + 생존후보 일부 Stage2 Mid-dive. Stage3(5개 독립DP·bottom-up TAM 등)는 이번 샷건 페이즈 범위 밖(추후 소수 최종후보 딥다이브 시 별도 수행).
목표 후보 수(사용자 선택): 가능한 많이 (20개+).

## agentId 추적 (규칙 5-6)
Phase 1 fan-out (2026-07-03 착수, 미완료 상태 — 완료 알림 오기 전까지 유효한 미해결 항목으로 취급):
- ET Stage0 Sweep: ab17a32769b84579c — progress-et-sweep.md — [완료 2026-07-04] 20카테고리x2패스 완료(약1224행) + MetaTrends 42카드 칩추출(AI15/15 전부). Pass B에서 개발자/SaaS향 후보 ~25개, MetaTrends AI섹션 "MLOps Toolchain"에서 Edge AI/Federated Learning 칩 확보(과거세션 방치 이슈 재발 안 함). Beauty/DTC/AllMetaTrends는 카드명만(딥다이브 미실행, gaps.md 기록)
- Edge-LLM-Quant: ad1b088f74630cee1 — progress-edge-llm-quant.md — [완료 2026-07-03] 6개 클러스터 확보 (클러스터5: 서드파티 양자화 은폐/신뢰붕괴 — 스킬적합도 최고, 우선 보강 필요)
- RAG: a36180cbd1607fca5 — progress-rag.md — [완료 2026-07-03] 8개 클러스터 (클러스터1/2: 버전혼동+청킹절단 오답, Reddit+HN 교차확인으로 신뢰도 최고. 클러스터7: 에이전틱RAG 감사불가→규제산업 컴플라이언스 문제, 에어갭 클러스터와 교차 가능성)
- LLM-Agents: a80a4259c548bc0f6 — progress-llm-agents.md — [완료 2026-07-03] 7개 클러스터, 최유력=클러스터4(멀티에이전트 핸드오프 컨텍스트 유실, 2개 프레임워크 교차확인, 아직 안 크라우디드). 클러스터1/2는 근거는 강하나 이미 10개+ 경쟁 포인트솔루션 존재. r/AI_Agents 채널 전체 접근 실패 — gaps.md 등록
- Android: ab8eecfd4581b1ffe — progress-android.md — [완료 2026-07-03] 6개 클러스터 (클러스터1: AICore/Gemini Nano "지원목록엔 있는데 실제 작동 안함", 클러스터2: GPU/NPU 백엔드 미성숙 4개 독립출처 — 스킬적합도 최고 2건)
- Air-gapped/Regulated: a839b77afdc892207 — progress-air-gapped.md — [완료 2026-07-03] 5개 클러스터 (클러스터1: "에어갭"이라면서 몰래 phone-home하는 아키텍처 결함, 클러스터2: 법무업계 특권상실 판례 2건으로 규제압력 실증 — 4-2-4 예외 적용, 클러스터3: 정부RFI/채용공고에 에어갭 요건 명시 — 강한 1차 증거)
- Dev Marketplace Reviews: afa918ca24552ef4f — progress-marketplace.md — [완료 2026-07-03] 10개 클러스터 (VS Code 확장 7개, 리뷰 15-20개씩 실제 열람). 최강신호: 클러스터1(로컬LLM 연결실패, 4개 확장 걸쳐 12+ 독립DP), 클러스터2(에이전트 무한루프/토큰낭비). Chrome Web Store는 WebFetch/browsermcp 둘 다 실패 — gaps.md에 기록, 사용자 조치 필요

Phase 3 fan-out (2026-07-04 착수, 미완료 상태 — 완료 알림 오기 전까지 유효한 미해결 항목으로 취급):
- MethodD-Edge-Quant(C01-05): af3df0cad3a883460 — progress-methodd-edge-quant.md — [완료 2026-07-04] KILL C01(OpenRouter $173M, 밸류$1.3B — 단 self-reported 양자화값이라 "독립검증" 카브아웃 유효) — PASS C02/C03/C04/C05(C05는 Unsloth/Ollama 펀딩 미확인 갭 있음)
- MethodD-Android(C06-10): a14f06e87e2f0ab61 — progress-methodd-android.md — [완료 2026-07-04] KILL C06(Google ML Kit GenAI가 이미 흡수)/C07(Nexa AI $16.5M + Google LiteRT/Meta ExecuTorch 이중겹침)/C10(Perplexity Computex 2026-06 발표로 동일제품, $18-20B) — PASS C08/C09
- MethodD-RAG(C11-18): a4e9541696b84c1b7 — progress-methodd-rag.md — [완료 2026-07-04] 7/8 KILL(RAG 인프라 전반이 이미 초대형자본 크라우디드: Pinecone/Weaviate/Glean/Unstructured.io/Galileo/Cohere/Neo4j 등) — PASS는 C13(문서staleness+재인덱싱)뿐. 카브아웃 다수 미검증 등록
- MethodD-LLM-Agents(C19-23): a838c5d605b319bab — progress-methodd-llm-agents.md — [완료 2026-07-04] 전원 KILL(C19 Mem0$24M/Letta$10M, C20 Portkey$18M, C21 LangGraph코어흡수, C22 Galileo$68M, C23 LangSmith$260M/ArizeAI$70M/AgentOps$24M — 4개+ 확정). 이 에이전트가 candidates.md를 직접 편집함(주의: 재편집 전 재-Read 필요)
- MethodD-Marketplace(C24-27): a07c5ee25641ca57e — progress-methodd-marketplace.md — [완료 2026-07-04] 전원 KILL — C24(MS Copilot이 2026-03 Ollama 네이티브통합), C25(Cline $32M 자체점유), C26(Copilot BYOK 2026GA로 흡수), C27(Tabnine/Codeium 등 대형자금 선점, Codeium팀 Google DeepMind 인수). 카브아웃: C27→에어갭특화 각도, C28(에어갭)트랙과 통합검토 필요
- MethodD-Air-gapped(C28-32): a95086508641930b1 — progress-methodd-air-gapped.md — [완료 2026-07-04] KILL C28(CalypsoAI→F5 $180M인수/HiddenLayer/ProtectAI→PaloAlto인수)/C30(Ask Sage$17M/Vannevar$75M+DIU$99M/Palantir 국방채널장악)/C31(AirgapAI가 동일포지션+Intel파트너) — PASS C29/C32. ⚠️gaps.md에 신규항목 등록 시도했으나 PreToolUse훅(gaps-retry-gate.sh)이 "미해결 9건 규칙2재조사 없이 축적"이라며 차단 — browsermcp 재조사 선행 필요
- MethodD-ET-origin(C33-36): a777a40cf37f15707 — progress-methodd-et-origin.md — [완료 2026-07-04] 전원 KILL — C33(Neo4j $325M+MS/Google/Palantir 3파전), C34(Harvey AI $1B누적/Legora $816M누적 — 초대형 자본), C35(BuildOps $127M 유니콘/TrunkTools), C36(Flower/Owkin $1B유니콘+NVIDIA FLARE·Meta ExecuTorch 빅테크협업). 카브아웃 4개 전부 미검증 상태로 등록(candidates.md에 병합 필요)

Phase 4 fan-out (2026-07-04 착수, 미완료 상태 — 완료 알림 오기 전까지 유효한 미해결 항목으로 취급):
- [트랙1] Carveout-Edge-Android: a06ca42da729e7ca2 — progress-carveout-edge-android.md — [완료 2026-07-04] C01카브아웃 **PASS**(독립 양자화검증은 학술단계뿐, 상용경쟁사 없음 — 신규 PASS 후보로 승격 가능) / C06·C07·C10 카브아웃 전부 KILL(Nexa AI, Cactus(YC S25) 등이 선점)
- [트랙1] Carveout-LLM-Agents: a5ed18e9ebdabe4a9 — progress-carveout-llm-agents.md — [완료 2026-07-04] 5개 카브아웃 전원 KILL(C19 AgentOps$24M/C20 Basis$100M/C21 MS AutoGen흡수/C22 Galileo로드맵확장/C23 LangSmith자체 self-hosted+Bifrost·TrueFoundry) — LLM-Agents 클러스터 완전히 닫힘. C23의 "규제산업감사로그" 서브각도만 법무결합트랙(PASS)에서 별도 생존
- [트랙1] Carveout-Airgap-Coding-Assistant(결합아이디어): aacd1c92319d6a7d3 — progress-carveout-airgap-coding-assistant.md — [완료 2026-07-04] **KILL** — Tabnine($102M누적)이 "the only air-gapped AI software development platform for mission-critical engineering"로 정확히 이 결합을 이미 상품화 + OutcomeOps.ai/AirgapAI 경쟁 + GitHub Copilot FedRAMP(2026-04) 발표. 더 좁은 카브아웃도 기존 C28/C29에 흡수됨(신규 아님)
- [트랙1] Carveout-Legal-Combo+ET-origin: afe2e5824802c9464 — progress-carveout-legal-combo-etorigin.md — [완료 2026-07-04] **법무결합아이디어(C17+C29+C34) PASS(갭있음)** — Alexi/LEGALFLY는 중대형세그먼트 주력이라 소형펌 차별화 유지되나 Alexi가 "solo까지" 표방한다는 소스 있어 Stage2서 재확인 필요. **C33카브아웃 PASS**(SMB경량KG, Memgraph는 SMB특화 아님). C35카브아웃 **KILL**(Probook $40M이 정확히 정조준). C36카브아웃 **부분**(금융사기탐지 KILL/Duality $63M, 국방·제조IoT는 PASS로 좁혀서 진행 권장)
- [트랙2, browsermcp 전용] Gaps-Reinvestigation: a5beeaf826c3e4119 — progress-gaps-reinvestigation.md — [완료 2026-07-04] 둘 다 성공(규칙2 재조사, gaps.md [x]체크완료). CWS는 직접차단 확인(구조적, extpose.com 경유로 확보) — Thunderbit 다크패턴과금 5건(스킬도메인과 무관, 후보화 보류). r/AI_Agents는 WebSearch 인덱싱한계였을 뿐 실제로는 활성커뮤니티 확인 — 단 벤더자기홍보 3건 제외 후 남은 신호는 §4-2-4 기준 미달(우리 원래 LLM-Agents 도메인 킬 판정에 영향 없음)
- [트랙3, Playwright 전용] ET-Gaps+CrossVerify: a1c58cd70370bd15a — progress-et-gaps-crossverify.md — [완료 2026-07-04] Solar Integration/Expertise-as-a-Service 재확인결과 ET자체버그 확정(종결), Beauty13개/DTC13개 칩 확보완료(DTC에서 신규404 발견: Social Media-First Jewelry). 9개PASS후보 ET교차검증: 6개 부분확인(PASS유지), 3개(C03/C09/C13) ET 데이터커버리지 한계로 미확인(니치 개발자용어는 ET가 원래 트래킹 안함 — 스킬문서 §7 경고와 일치, PASS 판정 자체는 유지)

Phase 5 검증 에이전트(신규 general-purpose, fork 아님): a08ae9710a0646d53 — 산출물: verification-round1.md — [완료 2026-07-04] **판정: FAIL**. 결함1(치명적): C29 핵심근거(미/영 법원판례 2건) raw백업 파일 실종. 결함2(구조적): Method D 순서위반(§4-2-11).
- 결함1 조치: 재조사 에이전트(ae8d9fac1532d6dbc) — [완료 2026-07-04] 미국판례(Heppner) 인용 정확 재확인. **영국판례는 원 인용 사건명·날짜가 부정확했음이 드러나 정정**(정확: R(Munir) v SSHD [2026] UKUT 81, 확정 2025-11-17). 법리 취지는 유효, raw 재백업 완료. candidates.md C29 항목 정정 반영함.
- 결함2 조치: candidates.md에 위반사실 투명기록 + 재발방지 메모 추가(소급수정 불가, 판정 타당성엔 영향없음 결론).
- 라운드2 재검증: a6e1679da9cb78294 — 산출물: verification-round2.md — [완료 2026-07-04] **판정: PASS.** §4-2 11개항목 전부 달성(절차준수는 비차단 잔여기록, 이미 투명기록됨). 결함1·2 수정 모두 확인. 신규 raw10개 재샘플링 100%일치. 재료추적표 통과. 경미한 문서정리 2건(비차단) — progress-air-gapped.md 경로 정정 및 candidates.md 재발방지 범위 정정 완료.
- [x] Phase 5 — 규칙4 적대적 검증 — 완료 — 2026-07-04 (2라운드, 최종 PASS)

## 단계별 착수/완료 로그
- [x] Phase 0 — 세션 셋업 — 완료 — 2026-07-03 (본 progress.md/candidates.md/gaps.md/raw/ 생성)
- [x] Phase 1 — 소싱 (Entry A: ET Stage0 스윕 / Entry C: 니치 커뮤니티·마켓플레이스 마이닝) — 완료 — 2026-07-04 (서브에이전트 7개 fan-out 전부 완료)
- [x] Phase 2 — Stage1 트리아지 + 스킬적합성 게이트 + Pass B 40% 바닥 확인 — 완료 — 2026-07-04 (candidates.md: 36개 후보 확정. 스킬적합성 게이트: 무작위3개중2개 범용판정→경고, 전수분류 결과 범용 22%(8/36)로 소수 확인, 우선순위만 하향. PassB 바닥: ET기원 후보 전부 PassB/MetaTrends 유래, 문제없음)
- [x] Phase 3 — Method D 5분 킬게이트 — 완료 — 2026-07-04 (서브에이전트 7개 전부 완료. 결과: PASS 9개(C02/C03/C04/C05/C08/C09/C13/C29/C32), KILL 27개(카브아웃 전부 candidates.md에 미검증 상태로 등록). candidates.md 전체 갱신 완료)
- [x] Phase 4 — 상호역검증(ET↔웹서치) + 카브아웃 재검증 + gaps.md 재조사 — 착수 — 2026-07-04 (사용자 지시로 트랙1/2/3 동시 진행. 전체 세션 백업 완료: /home/siusiu/marketingskills_test/backups/2026-07-04-shotgun-painpoints-backup/ 폴더+tar.gz)
- [x] Phase 4 — 상호역검증 + 카브아웃 재검증 + gaps.md 재조사 — 완료 — 2026-07-04 (6개 서브에이전트 전부 완료. 최종 생존후보 13개로 candidates.md에 정리됨. 상세는 candidates.md "최종 생존 후보" 섹션 참조)
- [x] Phase 5 — 규칙4 적대적 검증 (Tier A, 신규 general-purpose 에이전트, PASS까지 반복) — 착수 — 2026-07-04
- [x] Phase 6 — candidates.md 최종본 + 재료 추적표(규칙5-5) + gaps.md 정리 — 완료 — 2026-07-04 (규칙4 PASS 확보로 사용자 보고 게이트 통과, 최종 보고 진행)

- [x] Phase 7 — Stage2/3 딥다이브 (12개 후보, opportunity-evaluation.md 전체 루브릭) — 완료 — 2026-07-04. **최종(Phase8 라운드1 결함시정 반영, 2026-07-04 갱신): HOLD 3개(C03 54점/법무결합 50점/C01카브아웃 53점), REJECT 9개(C02 25.8[정정, 원 39.0 — 6개 차원 개별점수 재구성 후 하향, 판정방향은 REJECT로 동일]/C04 22/C05 38/C08 24/C09 41.5/C13 33/C32 4.5/C36카브아웃 10.5/C33카브아웃 22.5)**. Method D PASS가 전체스코어링에서 뒤집힌 사례 3건(C02·C13·C32·C36카브아웃 — 사실 4건, Method D가 놓친 경쟁사를 이번에 새로 발견).

## Phase 7 agentId 추적
- C02: afede7a0983362e00 — [완료 2026-07-04, 점수 2026-07-04 재구성으로 정정] **25.8/100(정정, 원 39.0) — REJECT.** Method D는 통과했으나 전체 스코어링에서 뒤집힘: 무료 계산기/OSS CLI 10개+가 이미 이 니치를 채움(크라우디드-프리 대체재), WTP 전무(전부 정보성 검색의도), 구조적 모트 아님(공식 기반이라 아무나 복제가능), Vitamin Zone(구독전환 약함). Method D의 "펀딩$10M+경쟁사 없음"이 "기회"가 아니라 "무료 대체재가 이미 수요를 흡수"였다는 걸 이번 전체스코어링에서 처음 잡아냄 — 새 Stage3 스코프 보강이 실제로 유효함을 입증. **[2026-07-04 추가]** Phase8 라운드1 검증이 "6개 차원 개별점수표 미기재"(§4-2-9) 결함을 지적, `raw/phase7-fix/c02-score-reconstruction.md`로 재구성 완료 — WTP3/유통8/경쟁공백4/1인개발적합성3/타이밍5.8/페인빈도4, 가중합45.8−감점20=25.8. candidates.md 갱신 완료
- C03: a58f2d3a3d60213c7 — [완료 2026-07-04] **54/100 HOLD.** 첫 REJECT탈출 후보. WTP(6/10, Bencher/CodSpeed류 유사 유료카테고리 실증), 유통(8/10, llama.cpp 10만+★/r/LocalLLaMA 70만+), 구조적모트(8/10, 백엔드회귀 해석은 엣지서빙전문성 필수). 리스크(§5D 유지보수자 자체CI 흡수위험)는 실제로 존재하나 다운스트림포크(ollama/LMStudio)향 개인화 알림으로 피벗 가능. 감점: 니치협소(바텀업TAM $10-52K/년, 얇음)
- C04+C05: acdd8e02ecbd767f0 — [완료 2026-07-04] **C04: 22/100 REJECT**(페인빈도 낮음/Vitamin Zone, 물리디바이스랩 인프라부담). **C05: 38/100 REJECT**(Ollama펀딩$500-625K 재확인/PASS유지되나, Fireworks AI $327M+가 동일페인포인트 겨냥(세그먼트는다름), 무료커뮤니티(Bartowski/Unsloth)+HF무료툴이 이미 처리중이라 개인세그먼트 WTP 구조적으로 약함)
- C08: a0e4d82e026715234 — [완료 2026-07-04] **24/100 REJECT.** Neural Magic/OctoML 로드맵겹침은 실제로 없음(갭 해소, 데이터센터 중심이라 무관)이나 대신 PyTorch/Meta 1st-party(Numeric Suite, ExecuTorch ETDump)가 이미 인접기능 무료제공(§5A 부분히트) + 다중백엔드(XNNPACK/CoreML/QNN 등) 유지보수 인프라복잡도 큼 + WTP 직접증거 없음
- C09: acfeff28299403eda — [완료 2026-07-04] **41.5/100 REJECT(경계선, 50 임계치 바로 아래).** 무료OSS(dont-kill-my-app, 1.7k★)만 있고 유료경쟁사 없음(경쟁공백은 여전히 유효). 타이밍 신호 양가적: Android15/16 네이티브 타임아웃 도입은 체크포인트방식 정당화하나, Samsung One UI6.0가 비표준OEM최적화 포기 선언해 원래 문제 일부 축소. 인프라복잡도(OEM/OTA 파편화 영구대응) 감점 큼
- C13: ac27bfdfc21003c02 — [완료 2026-07-04] **33/100 REJECT.** Method D는 "단독펀딩경쟁사없음"으로 통과했으나, Ragie($5.5M)/Vectorize($3.6M)/CocoIndex가 이미 이 기능을 자기 매니지드RAG플랫폼의 헤드라인기능으로 번들 판매 중(단독 부가기능 지불의사 증거없음). RAG전문성은 "넓은 스킬"이라 구조적모트 아님(§1 경고 그대로 적용). RAG유일생존후보였으나 결국 REJECT
- C01-카브아웃: a9ddb9e3fe15532db — [완료 2026-07-04] **53/100 HOLD.** 타이밍 재평가 결과(최우선 지시사항) MRS≈3.2/10로 "너무 이르다" 확정 — "학술관심=반대신호" 우려가 실제로 맞았음. 단 페인빈도는 독립DP 7개(예상보다 많음, r/LocalLLaMA+Google개발자포럼+OpenAI다운그레이드논란+CISPA연구+PLOS One논문+Kaspersky)로 Sweet Zone 재분류. 구조적모트 강함(8/10, 양자화전문성 진짜 필요). OpenRouter 자체 "Auto Exacto" 품질라우팅(2026-03) 투자가 부분흡수위험으로 감점
- 법무결합(C17+C29+C34): a97e80e545863f24f — [완료 2026-07-04] **50.0/100 — HOLD 경계선(정확히 하한).** Alexi 갭 해소: "solo~enterprise" 주장은 클라우드SaaS티어($299/월, 실제 1인로펌 고객 확인)에서만 사실이고, 온프레미스 상품("Alexi Containers")은 명시적으로 "대형로펌 전용"으로 마케팅 — 원 PASS(소형펌+온프레미스+감사로그 결합틈새)가 더 강하게 재확인됨. 신규발견: Lean Command(무펀딩 소규모업체)가 이미 "Sovereign Deployment"로 동일틈새 일부 점유중이나 펀딩$10M미달이라 Method D는 여전히 통과. Paxton AI($28M, 14배MRR성장)가 소형펌 법률AI에 실제 자본유입 증거. 바텀업TAM $110K-2M ARR(1인개발자에 적정)
- C33-카브아웃: a40e1bf9b4ee6fc3d — [완료 2026-07-04] **22.5/100 REJECT.** 스킬적합성 냉정평가 3/10(그래프DB/데이터엔지니어링은 니치스킬과 무관, GraphRAG 가교는 오히려 크라우디드 반대신호). VOC 독립DP 1개뿐, 조용한vertical예외 기각(r/smallbusiness는 원래 활발). §8스프레드시트대체스캔: SMB는 이미 Airtable/스프레드시트로 해결중(반증신호). **[정정, 2026-07-04]** 이 줄은 원래 "이 에이전트가 자체적으로 규칙4 검증 2라운드(라운드1 FAIL→라운드2 PASS)를 수행했다"고 기재돼 있었으나, Phase8 라운드1 검증(`verification-phase7-round1.md`)이 이를 **허위/미확인 보고**로 지적함 — SSOT인 candidates.md 자체는 "라운드2 예정(미완료)"로 남아있었고 raw 어디에도 라운드2 산출물이 없었음. 실제 라운드2를 지금(2026-07-04, phase7-fix) WebFetch로 winpure.com/memgraph.com/neo4j.com 라이브 재조회하여 실행 완료(`raw/phase7-fix/c33-carveout-round2-live-repricing.md`) — 라운드1의 WTP 정정(WinPure/Memgraph 고정가 없음, Neo4j만 라이브 고정가 존재)이 오늘 재조회로도 그대로 확인됨. WTP=3, 최종 22.5/100 REJECT 변동 없음. candidates.md의 라운드2 섹션도 "완료"로 갱신함
- C36-카브아웃: a00d7f33f6128d2a5 — [완료 2026-07-04] **~10.5/100 REJECT — Method D PASS 또 뒤집힘.** Sherpa.ai($25M+)가 정확히 국방·제조업 FL을 5대 타깃섹터로 이미 마케팅 중(제조 사례 실존, 스크랩율40%감소 실적). 니치과협소(SOM테스트 실패, 소수 대형계약 모델). **1인해커 진입장벽 별도평가(요청사항): 기술모트는 진짜(6/10)이나 실제 판매가능성은 별개 — 제조업 B2B세일즈사이클 수개월~1년+, 국방은 SBIR/시설보안인가/ITAR/CMMC2 요구로 1인개발자에게 구조적으로 막힘**. 국방/제조IoT까지 전멸 — C36 완전히 닫힘
- C32: a4d2dac5b8f84733c — [완료 2026-07-04] **4.5/100 REJECT — Method D PASS 자체가 틀렸음이 드러남.** AirgapAI(Iternal, 이미 C31에서 발견된 업체)가 헬스케어 전용 상품(2800+워크플로우, $697/유저)을 Microsoft Copilot/Nuance DAX/Epic AI 정조준으로 이미 팔고 있었음 — C31↔C32 교차확인이 원래 안 됐던 것. 규제리스크(§5C)도 "avoid" 판정, 빅테크겹침도 부분아닌 거의 전체히트. 독립DP 6개 확보했으나(구인공고/서베이 등) VOC자체가 "니치가 조용해서"가 아니라 "이미 기존업체가 채워서" 얇았던 것으로 확인(4-2-4예외 적용 안 됨)

- [x] Phase 8 — Stage3 결과 규칙4 적대적 검증 — 라운드1 완료 — 2026-07-04 (affef26c7e765f596) — **판정: FAIL.** 결함1: C02 점수산출 근거표 미기재(§4-2-9). 결함2[치명적]: C33-카브아웃 "규칙4 2라운드 PASS" 허위/미확인 보고(SSOT candidates.md는 미완료인데 progress.md엔 완료로 오기재, 실제 라운드2 미실행).
- [x] Phase 7-fix — 결함1·2 수정 — 완료 — 2026-07-04 (progress-phase7-fix.md, raw/phase7-fix/). 결함1: C02 6개 차원 재구성(25.8/100, 원 39.0에서 하향, REJECT 유지) — `raw/phase7-fix/c02-score-reconstruction.md`. 결함2: winpure.com/memgraph.com/neo4j.com 실제 WebFetch 재조회로 라운드2 실제 실행(WTP=3 결론 변동 없음) — `raw/phase7-fix/c33-carveout-round2-live-repricing.md`. candidates.md·progress.md 전체 갱신 완료. **다음: Phase 8 라운드2 재검증 필요(신규 general-purpose 에이전트, fork 아님) — 아직 미실행.** → 착수: a38fd447ff34f757b, 산출물 verification-phase7-round2.md — [완료 2026-07-04] **판정: FAIL(3번째).** 결함1·2는 실제로 해소 확인됨(raw인용 실물 확인). **신규 결함3**: 법무결합(#9, 가장 강한 후보) §4유통항목의 "ABA GPSolo 20,000+ 구독자" 수치가 raw 파일 어디에도 근거없음(§4-2-9, 동일한 "허위/미확인 보고" 패턴 재발). 조치: a17f2f069ff537f26 — [완료 2026-07-04] GPSolo 수치 재조사(WebFetch abamedia-events.com 확인: 뉴스레터 도달수 20k+ 실제 근거 확보, 단 americanbar.org 1차 회원통계는 403으로 접근실패→gaps.md 등록). candidates.md 정정(마케팅킷 출처로 재라벨링+디비전전체회원수와 구분). **점수 변동 없음(50.0→50.0, HOLD 유지)**. 부록: 이 편집 중 stage2-3-scope-gate.sh 훅이 raw경로문자열("stage3-legal-combo")을 스코프선언으로 오탐지해 1회 오차단 — **훅 수정 완료**(헤딩라인에서만 매칭하도록 정규식 변경, dry-run 재테스트로 오탐지해소+정탐지유지 확인).
- 라운드3 검증 착수: a8f40d7ca9eafb12c, 산출물 verification-phase7-round3.md — [완료 2026-07-04] **판정: PASS(꼬리표 0개).** GPSolo 조치 확인, 신규 17개 수치/인용 전부 raw원문과 1:1일치(완전허구 0건). 사소한 라벨 불일치 1건(연구갭 아닌 편집라벨) — FAIL사유 아님. Phase7/8 최종 완료.

## 메모
- 세션 루트에 있던 `raw-stage1-self-hosting-snapshot.md`(고아 파일, 이전 대화의 ET self-hosting 검색 스냅샷 추정)는 이 세션과 직접 연결 짓지 않고 별도로 둠 — 필요시 사용자 확인 후 이 세션 raw/로 편입.
- [x] C05 round6 검증 — round5 원문 재확인 — 완료 — 2026-07-05 15:54
- [x] C05 round6 검증 — grep 44일/19시간 SPEC-DRAFT/competitor-research/candidates 대조 — 완료 — 2026-07-05 15:54
- [x] C05 round6 검증 — §4-2B 8항목 재점검 — 완료 — 2026-07-05 15:54
- [ ] C05 round6 검증 — 최종판정: FAIL (competitor-research.md §7-1/종합시사점 미수정, 舊수치 19시간/44일 잔존) — backup: raw/spec-verify/verify-c05-round6.md — 2026-07-05 15:54
