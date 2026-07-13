# Candidates — 샷건 후보 아이디어 (SSOT)

이 파일이 후보 목록·재료 추적표의 유일 출처(SSOT)다. progress.md에는 진행상태만 남기고 후보 내용을 중복 서술하지 않는다.

## 재료 추적표 (규칙 5-5)

| 이 단계에서 수집한 재료 | 개수 | 다음 단계에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| ET Trends DB Pass A 행 (20카테고리, 회피용 정찰) | ~620 | N | 설계상 회피용(크라우디드 확인)이라 후보 소스 아님 — 의도된 N |
| ET Trends DB Pass B 행 (20카테고리) | ~604 | Y | C35(Construction SaaS) 등 후보로 반영 |
| ET Meta Trends 카드(칩 추출 완료 42개: Trending6/Tech6·7/Wellness6/AI15·15/B2B4·5/Food&Bev5) | 42 | Y | C33·C34·C36 등 후보로 반영 |
| ET Meta Trends 카드명만 확보(Beauty13/DTC11/AllMetaTrends221) | 245 | N | 시간제약, 개별 딥다이브 미실행 — gaps.md 등록됨 |
| ET 접근실패 (Solar Integration, Expertise-as-a-Service) | 2 | N | 페이지 자체 404/폴백, gaps.md 등록 |
| Edge-LLM-Quant 클러스터 | 6 | Y | C01~C05 (C04는 약함 태그 유지) |
| RAG 클러스터 | 8 | Y | C11~C18 |
| LLM-Agents 클러스터 | 7 | Y | C19~C23 (체크포인터 벤더자기홍보 1건 제외) |
| Android 클러스터 | 6 | Y | C06~C10 (AICore저장공간 이슈는 스킬적합도 낮아 후보목록서 생략, 사유 명시) |
| Air-gapped/규제산업 클러스터 | 5 | Y | C28~C32 |
| Marketplace(VS Code 확장) 클러스터 | 10 | Y | C24~C27, M5/M7/M9/M10은 스킬적합도 낮아 후보 생략(사유: 범용 UX/과금이슈, 니치스킬과 무관) |
| Marketplace Chrome Web Store | 0 | N | WebFetch/browsermcp 둘 다 실패, 사용자 조치 대기 (gaps.md) |
| Marketplace Twinny 리뷰 | 11(저별점2) | N | 최소 10개 기준 미달 |
| LLM-Agents r/AI_Agents 채널 | 0 | N | WebSearch 8회 0건, browsermcp 재조사 필요 (gaps.md) |

## 스킬적합성 사전 게이트 (규칙 6-3 공통다운스트림 0번)

무작위 3개 추출(인덱스 8/20/33): **C08**(양자화 프리셋 검증 도구), **C20**(에이전트 정책기반 예산통제 프록시), **C33**(Enterprise Knowledge Graph).
- C08: 양자화 스킬이 구체적으로 필요 → 스킬특화
- C20: 범용 API 게이트웨이/프록시 엔지니어링 → **범용(아무나 가능)**
- C33: 범용 그래프DB/데이터 엔지니어링 → **범용(아무나 가능)**

3개 중 2개가 "범용" → 경고 트리거. 다만 이는 표본이 우연히 ET-기원(Entry A, 원래 산업 무관 일반 스윕) 후보를 2개 뽑은 결과다. **전체 36개 후보를 직접 전수 분류**한 결과: 스킬특화 28개 / 범용 8개(C20, C21, C25, C26, C31, C32, C33, C35) — 범용 비중 22%로 과반이 아님. 따라서 (a) 재소싱으로 돌아가지 않고, (b)를 택함: 범용 8개는 "샷건 목록에 남기되 우선순위 하향"으로 명시하고 아래 표에 `[범용]` 태그를 달아 최종 사용자 보고 시 있는 그대로 전달한다.

## Method D 카브아웃 추적 (규칙 6-3 공통다운스트림 2번)

**Phase 3 Method D 킬게이트 전체 완료 (2026-07-04, 7개 도메인버킷 서브에이전트, WebSearch만 사용).** 아래는 킬된 후보의 카브아웃 각도 전체 목록 — 전부 미검증(N) 상태이며 방치 금지 원칙에 따라 여기 등록한다.

| ID | 킬된 각도 | 검토된 다른 각도(카브아웃) | 상태 |
|---|---|---|---|
| C01 | 서드파티 추론API 양자화 검증(OpenRouter 겹침) | self-reported 아닌 독립 검증(실서빙 출력↔참조모델 비교) | **재검증 완료(2026-07-04) — PASS.** 펀딩$10M+ 경쟁사 없음, 전부 학술연구(DiFR/arXiv 등) 단계. 빅테크 로드맵 겹침도 없음. 갭: 학술 관심도 자체가 임박 상용화 반대신호일 수 있어 Stage2서 재확인. raw: `raw/carveout-edge-android/C01.md` |
| C06 | AICore가용성체크+폴백(Google ML Kit 겹침) | Android+iOS 크로스플랫폼 통합 폴백 SDK | **재검증 완료(2026-07-04) — KILL.** Nexa AI(Series A $16.5M)가 Android+iOS 네이티브 SDK로 기기가용성감지+자동폴백 이미 상용제공, Qualcomm 공식 파트너 유통. raw: `raw/carveout-edge-android/C06.md` |
| C07 | GPU/NPU폴백 래퍼(Nexa AI+LiteRT 겹침) | 버티컬 전용 turnkey 래퍼 | **재검증 완료(2026-07-04) — KILL.** Nexa AI가 Financial/Healthcare/Government/Legal/Manufacturing/Defense 등 버티컬을 이미 명시적 GTM으로 마케팅 + Edge Impulse(turnkey 버티컬 솔루션)가 2025 Qualcomm에 인수돼 빅테크 진입 확정. raw: `raw/carveout-edge-android/C07.md` |
| C10 | 온디바이스↔클라우드 라우팅(Perplexity 겹침) | 서드파티 개발자용 임베더블 SDK | **재검증 완료(2026-07-04) — KILL.** 경고대로 Cactus(YC S25, Oxford Seed Fund·Google DeepMind 엔젤 투자, GitHub 4.2k+★)가 정확히 동일 포지션(복잡도기반 온디바이스↔클라우드 라우팅, 크로스플랫폼 임베더블SDK)을 이미 선점. 단 Cactus의 정확한 펀딩$10M+ 총액은 미확인(갭). Nexa AI는 이 각도엔 해당없음(하드웨어 폴백만, 클라우드라우팅 없음 확인) — C06/C07 쪽 경쟁사임이 재확인. raw: `raw/carveout-edge-android/C10.md` |
| C19 | 핸드오프 미들웨어(Mem0/Letta 겹침) | 핸드오프 실패 포렌식/재현(replay) 감사도구 | **재검증 완료(2026-07-04) — KILL.** AgentOps($24M, 이미 확인된 펀딩경쟁사)가 "session replay + time-travel debugging"을 핵심상품으로 이미 제공(핸드오프 포렌식/재현 그 자체). LangSmith/Arize Phoenix도 handoff 가시성+replay 공식지원. raw: `raw/carveout-llm-agents/C19.md` |
| C20 | 예산통제 프록시(Portkey 겹침) | 수직산업 재무시스템 연동 예산승인 워크플로우 | **재검증 완료(2026-07-04) — KILL.** Basis(AI회계, $100M SeriesB 2026-02, 밸류$1.15B)가 QuickBooks/Xero/NetSuite/SAP연동+human-in-the-loop 승인워크플로우 이미 핵심상품화(Top25 회계법인 30% 고객). BILL(상장사)도 지출승인 가드레일 상품화. raw: `raw/carveout-llm-agents/C20.md` |
| C21 | 체크포인터 검증(LangGraph코어 흡수) | 크로스프레임워크 체크포인터 마이그레이션 검증 | **재검증 완료(2026-07-04) — KILL(로드맵 겹침).** AutoGen이 maintenance mode 전환, Microsoft Agent Framework(MAF) 1.0(2026-04)이 AutoGen+SemanticKernel 통합+공식 체크포인트/상태 마이그레이션 툴 제공. Google A2A(150+기관)도 크로스프레임워크 상호운용 표준화 주도. raw: `raw/carveout-llm-agents/C21.md` |
| C22 | 무한루프 가드레일(Galileo $68M 겹침) | 의미론적 루프탐지, 멀티에이전트 교차루프(A→B→A) 탐지 | **재검증 완료(2026-07-04) — KILL(로드맵겹침+커머디티화).** "ping-pong"(교차에이전트 순환) 탐지 OSS로 이미 무료 구현 존재(openclaw 등). Galileo가 이미 "semantic similarity" 방향 가드레일 지표 확장 중(자사 블로그 확인). 학계 논문도 이미 이 문제 다루는 중. raw: `raw/carveout-llm-agents/C22.md` |
| C23 | 관측성SDK(LangSmith/ArizeAI/AgentOps 겹침) | 규제산업 컴플라이언스 감사로그, 에어갭/온디바이스 로컬 트레이싱 | Y(전체) — "규제산업 감사로그" 서브각도는 법무결합(C17+C29+C34) 검증 시 함께 다룸(§1, PASS). raw/carveout-legal-combo-etorigin/method-d-findings.md §1. **"에어갭/온디바이스 로컬 트레이싱" 서브각도 재검증 완료(2026-07-04) — KILL**: LangSmith 자신이 이미 self-hosted/BYOC(Kubernetes 자체호스팅+OCSF감사로그+EU AI Act 대응 EU리전)로 "클라우드SaaS 아님" 니치 공식 커버, Bifrost/TrueFoundry 게이트웨이도 규제산업/에어갭 배포 전용 상품 이미 존재. raw: `raw/carveout-llm-agents/C23.md` |
| C24 | 로컬LLM연결유틸(MS Copilot+Ollama 흡수) | 공식 Ollama 확장 대상 진단·워치독 유틸 | N — 검증보류 |
| C25 | 채팅프리징 방지(Cline 자체점유) | 벤더비종속 범용 확장호스트 헬스모니터 | N — [범용] 우선순위 낮음 |
| C26 | 멀티프로바이더 어댑터(Copilot BYOK 흡수) | completion 전용 멀티프로바이더 라우팅 틈새 | N — [범용] 우선순위 낮음 |
| C27 | 로컬모델 컨텍스트품질(Tabnine/Codeium 겹침) | **에어갭/규제산업 특화 로컬 컨텍스트 도구** | **KILL 확인(2026-07-04)** — C24+C27+C28 결합("에어갭 전용 코드어시스턴트") Method D 재실행 결과 Tabnine($102M)이 "the only air-gapped AI software development platform for mission-critical engineering"로 정확히 이 결합을 이미 상품화. raw: `raw/carveout-airgap-coding-assistant/methodd-findings.md` |
| C28 | 에어갭 egress감시 SaaS(CalypsoAI/F5·PaloAlto 흡수) | 1회성 zero-egress 컴플라이언스 인증/감사 서비스 | N — 미검증(결합아이디어 킬과 별개로 이 좁은 각도 자체는 여전히 미검증) — 단 결합형("자체 코드어시스턴트+egress검증 통합")은 KILL. raw 동일 파일 참조 |
| C30 | 국방/연방 에어갭 엔클레이브 전체(Ask Sage/Vannevar/Palantir 장악) | 주/지방정부·SMB 방산하청 | 닫힘 — C31과 동일각도로 흡수판단, 별도 유지 안 함 |
| C31 | 저비용 에어갭 배포(AirgapAI/Intel파트너 겹침) | 수직시장 turnkey 패키지 | N — 미검증, AirgapAI 2800+워크플로우와 겹침위험 높음 |
| C33 | Enterprise KG(Neo4j+MS+Google+Palantir 3파전) | SMB 대상 경량 셀프호스팅 KG | **재검증 완료(2026-07-04) — PASS.** Memgraph($14.2M 누적, 전부 Seed단계, Series A 이상 없음)만 근접 경쟁사이며 SMB 경량 셀프호스팅 특화 상품 아님(범용 그래프DB). 펀딩$10M+ SMB전용 KG 경쟁사 없음. raw/carveout-legal-combo-etorigin/method-d-findings.md §2 |
| C34 | AI법률리서치(Harvey $11B/Legora $5.6B 겹침) | 소형로펌·솔로변호사 대상 저가도구, 협소 실무분야 | Y — 법무결합(C17+C29+C34) 2026-07-04 재검증, **PASS(갭 있음)**. §1 참조 — Alexi($15M)·LEGALFLY(€15M+)는 온프레미스지만 중~대형펌 주력, 감사로그+소형펌+온프레미스 3요소 결합 펀딩$10M+ 경쟁사 없음. 단 Alexi가 "solo~enterprise 전체" 주장하는 소스 존재(갭/리스크로 기록) |
| C35 | Construction SaaS(BuildOps $1B/TrunkTools 겹침) | 소규모 주거시공업체, 단일trade 전용 경량도구 | **재검증 완료(2026-07-04) — KILL.** Probook(총 $40M, $34M SeriesA a16z리드+$6M seed Sequoia리드, 2026-06-23)이 "AI OS for home service businesses(HVAC/plumbing/electrical)"로 정확히 이 카브아웃을 정조준. raw/carveout-legal-combo-etorigin/method-d-findings.md §3 |
| C36 | Federated Learning(Flower/Owkin $1B+NVIDIA·Meta 협업) | 비-모바일·비-의료 프라이버시버티컬(금융사기탐지·국방·제조IoT) | **재검증 완료(2026-07-04) — 부분KILL/부분PASS.** 금융사기탐지 서브버티컬: **KILL** — Duality Technologies(총 $63M, SeriesB $30M LG Tech Ventures리드) 정확히 이 각도(은행 프라이버시보존 연합학습, Scotiabank 파일럿) 상품화. 국방/제조IoT 서브버티컬: **PASS** — FL을 정확히 겨냥한 펀딩$10M+ 경쟁사 없음(C3 IoT/Uptake는 클라우드중앙집중형이지 FL아님, Shield AI/Smack Technologies는 FL특화 아님). raw/carveout-legal-combo-etorigin/method-d-findings.md §4 |

**PASS(킬 안 됨, Stage2 진입 대상) 요약**: C02·C03·C04·C05(엣지양자화) / C08·C09(안드로이드) / C13(RAG) / C29·C32(에어갭). 총 9개.
**KILL 대상**: C01·C06·C07·C10 / C11·C12·C14·C15·C16·C17·C18(RAG 7개) / C19·C20·C21·C22·C23(에이전트 전원) / C24·C25·C26·C27(마켓플레이스 전원) / C28·C30·C31(에어갭 일부) / C33·C34·C35·C36(ET기원 전원). 단 킬은 "이 각도"만이며 카브아웃은 위 표에 미검증(N)으로 보존.

## 후보 목록 (Phase 2 산출물 — 36개, 아래에서 Phase 3 Method D 킬게이트 진행 예정)

형식: `ID — 이름 — [스킬태그][강도][범용/크라우디드 플래그] — 페인포인트 요약 — 근거`

### 엣지 LLM 서빙 / 양자화·파인튜닝

**Method D 결과(2026-07-04, raw: `raw/methodd-edge-quant/`, progress: `progress-methodd-edge-quant.md`) — 1 KILL / 4 PASS:**
- **C01** — 서드파티 LLM 추론 API 양자화 검증기 — [엣지LLM/양자화][강함] — 벤더가 광고한 모델을 몰래 저품질 양자화(FP4 등)로 바꿔치기하는지 역산·감시 — r/LocalLLaMA(2025-10, 792표) — **Method D: KILL** — OpenRouter(누적$173M, 밸류$1.3B) `provider.quantizations` 필드로 이미 내장. 카브아웃: 위 표 참조.
- **C02** — 하드웨어별 VRAM/양자화 레벨 자동 프로파일링+추천 도구 — [양자화][강함] **Method D: PASS**(경쟁사/로드맵 겹침 없음, 무료 SEO성 계산기뿐) — ollama#13677(2026-01)/#14674(2026-03)
- **C03** — llama.cpp Metal/백엔드 회귀 자동 벤치마크·알림 — [엣지서빙][강함] **Method D: PASS**(경쟁사/겹침 없음) — llama.cpp#21655/#23752(2026-04~05)
- **C04** — 모바일 양자화 실가속 검증 벤치마크 — [양자화][약함, 단일DP·오래됨] **Method D: PASS**(MLPerf는 비영리표준단체, 펀딩경쟁사 아님) — executorch#13502(2025-08)
- **C05** — 신규 모델 아키텍처 day-1 GGUF 변환/양자화 자동화 — [양자화][중간] **Method D: PASS(갭 있음)**(Unsloth/Ollama 펀딩$10M 미달 확인되나 Ollama 최신액 재확인 필요) — r/LocalLLaMA(2025-09, 442표)

### 안드로이드 × 엣지 AI 교차

**Method D 결과(2026-07-04, raw: `raw/methodd-android/`, progress: `progress-methodd-android.md`) — 3 KILL / 2 PASS:**
- **C06** — 안드로이드 AICore/Gemini Nano 가용성 체크+로컬 GGUF 자동폴백 SDK — [안드로이드/엣지AI][강함] — "지원기기인데 실제로 안 켜짐" — Google AI포럼(2025-02)/google-ai-edge#554(2026-04) — **Method D: KILL** — Google ML Kit GenAI/Prompt API가 이미 1st-party 폴백 추상화 제공. 카브아웃: 위 표 참조.
- **C07** — GPU/NPU 우선시도→CPU 안전폴백 런타임 래퍼 — [엣지서빙][강함, 독립출처4] — MediaPipe#5305/#5363, executorch#16972(2026-01), llama.cpp Discussion#14356 — **Method D: KILL** — Nexa AI(Series A $16.5M)+Google LiteRT(2025-12 자동폴백 내장)+Meta ExecuTorch 이중겹침. 카브아웃: 위 표 참조.
- **C08** — 안전한 양자화 프리셋 검증 도구(스케일값 사전검증) — [양자화][중간] **Method D: PASS**(Neural Magic/OctoML은 이미 인수돼 비활성, 세그먼트 상이 — Stage2서 재확인) — executorch#11355(2025-06)
- **C09** — 안드로이드 OEM 백그라운드킬 회피 + 체크포인트 재개형 추론 SDK — [안드로이드/엣지AI][중간] **Method D: PASS**(이 각도 특화 경쟁사 없음, OEM 커스텀 킬링은 Google이 구조적으로 못 막음) — XDA(경량인용)/PromptQuorum(2026-06)
- **C10** — 온디바이스↔클라우드 하이브리드 라우팅 로직 — [엣지AI][약함, 단일스레드] — HN(2025-08 추정) — **Method D: KILL** — Perplexity AI가 2026-06 Computex에서 동일제품 발표($18-20B 밸류) + Google/Apple OS레벨 내장. 카브아웃: 위 표 참조.

### RAG

**Method D 결과(2026-07-04, raw: `raw/methodd-rag/`, progress: `progress-methodd-rag.md`) — 7 KILL / 1 PASS(RAG 인프라 전반이 초대형자본으로 크라우디드):**
- **C11** — 버전/날짜 인식 하이브리드 검색(메타데이터 필터+BM25+dense) — [RAG][강함] — r/LangChain(72표)+HN(551점) — **Method D: KILL** — Pinecone($138M+)/Weaviate($67.7M)/Glean($7.2B밸류)가 코어기능으로 기본제공. 카브아웃(미검증): point-in-time 버전복원 검색(C13과 개념중복, C13에 흡수).
- **C12** — 의미기반/구조인식 청킹 재설계 툴 — [RAG][강함] — 동일 스레드+HN — **Method D: KILL** — Unstructured.io($65M)/LlamaIndex($27.5M+)가 코어제품으로 판매. 카브아웃(미검증): 버티컬 특화(법률/의료) 청킹.
- **C13** — 문서 staleness 자동감지+재인덱싱 파이프라인 — [RAG][중간] **Method D: PASS**(단독 상품화된 $10M+경쟁사 없음, Glean은 부분기능일 뿐) — r/LangChain(2026-06경)
- **C14** — 리트리벌 전용 평가 하네스(생성과 분리) — [RAG][중간] — r/LangChain+haystack#8754(2025-01) — **Method D: KILL** — Galileo($68M)/Arize($131M, Microsoft M12투자)가 이미 상용화. 카브아웃(미검증): 순수 IR지표(nDCG/MRR) 전용 하네스(BEIR/RAGAS와도 겹쳐 약함).
- **C15** — RAG 쿼리 복잡도 기반 비용최적화 라우터 — [RAG][강함] — r/LangChain(247표) — **Method D: KILL** — Martian($1.3B밸류 근접)+Portkey(2026-06 Palo Alto Networks 인수). 카브아웃(미검증): 리트리벌 신뢰도점수 기반 라우팅(방어력 약함).
- **C16** — RAG+그래프/구조화데이터 하이브리드 라우팅 — [RAG][중간] — r/LangChain+llama_index#14426(2024-06) — **Method D: KILL** — Neo4j가 GraphRAG를 전략핵심으로 직접추진+Databricks 레퍼런스아키텍처화. 카브아웃(미검증): 벤더중립 멀티그래프DB 라우팅 미들웨어.
- **C17** — 에이전틱 RAG 감사/추적 로깅 레이어(규제산업향) — [RAG][강함, 교차도메인] — r/LangChain(2026-04경) — **Method D: KILL** — Galileo/Arthur AI($63M) 상품화 + Fiddler(2025-01 Apple인수)/Credo AI(AuditBoard인수). 카브아웃(미검증): 리트리벌 프로버넌스 전용 감사로그 — **C29(법무 온프레미스)·C34(AI법률리서치)와 결합 가능성 여전 높음**.
- **C18** — 리랭킹 파이프라인 설계·튜닝 — [RAG][중간] — r/LangChain+HN(jascha_eng) — **Method D: KILL** — Cohere($6.8B밸류)/Voyage AI($28M, Snowflake·Databricks투자)가 API화, LangChain/LlamaIndex가 이미 config로 지원. 카브아웃: C14와 개념중복, 별도 유지 안 함.

### LLM 에이전트

**🚨 Method D 킬게이트 결과 (2026-07-04 실행, WebSearch, raw: `raw/methodd-llm-agents/C19~C23.md`, progress: `progress-methodd-llm-agents.md`) — 5개 전원 KILL.** 아래 각 항목의 "미크라우디드"(C19) 등 최초 소싱 시 태그는 **Method D 실행 전 판단이며, 실제 펀딩 확인 결과와 배치되므로 이 시점부터 무효로 취급**한다(사실은 progress-methodd-llm-agents.md와 raw 파일이 SSOT).

- **C19** — 멀티에이전트 핸드오프 컨텍스트유실 방지 미들웨어 — ~~[LLM에이전트][강함, 독립출처2, 프레임워크2개, 미크라우디드]~~ → **Method D: KILL** — 핸드오프 시 컨텍스트/라우팅 오작동 — langgraph#6064/autogen#7036(둘다 2025-09) — **정정: Mem0($24M Series A 2025-10, AWS Agent SDK 공식 채택)·Letta($10M 시드) 등 $10M+ 펀딩 경쟁사 존재 + LangGraph/CrewAI 코어 프레임워크 내장기능과 로드맵 겹침 → 미크라우디드 아님.** 카브아웃 재검증(2026-07-04) — **KILL**: 핸드오프 실패 포렌식/재현 감사도구 — AgentOps($24M) session replay+time-travel debugging이 이미 핵심상품. raw: `raw/carveout-llm-agents/C19.md`
- **C20** — [범용] 에이전트 정책기반 예산/지출 통제 프록시 — [약함, 동일스레드 1DP] — 스텝수 제한만 있고 정책기반 예산통제 없음 — HN(47301395) — **Method D: KILL** — Portkey(누적 $18M, Series A $15M 2026-02) 정책기반 예산가드레일 핵심상품화. 카브아웃 재검증(2026-07-04) — **KILL**: 수직산업 재무시스템 연동 예산승인 워크플로우 — Basis($100M SeriesB, $1.15B밸류)가 QuickBooks/NetSuite/SAP연동+승인워크플로우 이미 상품화. raw: `raw/carveout-llm-agents/C20.md`
- **C21** — [범용] 에이전트 dev/prod 체크포인터 패리티 검증도구 — [약함, 단일출처] — dev모드에서 체크포인터 설정 무시됨 — langgraph#5790(2025-08) — **Method D: KILL(로드맵 겹침)** — 독립 펀딩경쟁사는 없으나 LangGraph 코어에 `langgraph.checkpoint.conformance` 무료 내장, 이슈 #5790도 LangChain이 직접 대응 중. 카브아웃 재검증(2026-07-04) — **KILL(로드맵겹침)**: 크로스프레임워크 체크포인터 마이그레이션 검증 — AutoGen maintenance mode 전환+Microsoft Agent Framework 1.0(2026-04)이 공식 마이그레이션 툴 제공. raw: `raw/carveout-llm-agents/C21.md`
- **C22** — 에이전트 무한루프 방지 가드레일 — [LLM에이전트][강하나 **크라우디드**, 경쟁 10+개] — 같은 툴콜 반복으로 토큰낭비 — langgraph#6731/crewai#330/autogen#108 + VSCode Marketplace M2 — **Method D: KILL(펀딩액 확정)** — Galileo AI(누적 $68M, Series B $45M 2024-10) "Agent Control" 가드레일 제품 상품화 + OpenAI Agents SDK 코어 guardrail/circuit breaker 내장. 카브아웃 재검증(2026-07-04) — **KILL(로드맵겹침+커머디티화)**: 의미론적 루프탐지·교차에이전트(A→B→A) 탐지 — ping-pong탐지 OSS로 이미 무료구현, Galileo가 semantic similarity 방향으로 이미 로드맵 확장 중. raw: `raw/carveout-llm-agents/C22.md`
- **C23** — 에이전트 관측성/트레이싱 SDK — [LLM에이전트][강하나 **크라우디드**, LangSmith/Langfuse/AgentOps 선점] — 멀티에이전트 실행 추적 불가 — crewai#5817(2026-05)/autogen#2423 — **Method D: KILL(펀딩액 확정, 5개 후보 중 최고 크라우디드)** — LangSmith(LangChain 누적 $260M, $1.25B 밸류)·Arize AI($70M Series C, Microsoft M12·Datadog 투자)·Galileo AI($68M)·AgentOps($24M, Google Ventures·Workday Ventures) 다중 확인. 카브아웃(규제산업 감사로그): 법무결합(C17+C29+C34) 검증에서 PASS(§1, raw/carveout-legal-combo-etorigin/method-d-findings.md). 카브아웃(에어갭/온디바이스 로컬 트레이싱) 재검증(2026-07-04) — **KILL**: LangSmith 자신이 self-hosted/BYOC+EU리전으로 이미 공식 커버, Bifrost/TrueFoundry도 규제산업 전용 게이트웨이 이미 존재. raw: `raw/carveout-llm-agents/C23.md`

**규칙 5-5 상태**: LLM-Agents 클러스터(C19~C23) 카브아웃 5개 재검증 완료(2026-07-04, progress: `progress-carveout-llm-agents.md`) — 전원 KILL(단 C23의 "규제산업 감사로그" 서브각도만 법무결합 트랙에서 PASS로 별도 생존, §1 참조). 이 클러스터는 원본+카브아웃 각도 전부 처리 완료로 닫힘.

### 개발자 도구(마켓플레이스) × 로컬 LLM

**Method D 결과(2026-07-04, raw: `raw/methodd-marketplace/`, progress: `progress-methodd-marketplace.md`) — 4/4 전원 KILL:**
- **C24** — 로컬LLM(Ollama/LM Studio) 연결 안정화 유틸/레이어 — [엣지LLM/양자화][매우강함, 독립DP 12+] — Continue/RooCode/CodeGPT/Cody 리뷰(2025-04~2026-07) — **Method D: KILL** — Cline($32M)+Cursor($60B 인수설) 초대형자본 통합 + **GitHub Copilot이 2026-03 Ollama 네이티브통합 정식출시**(VS Code 공식문서가 빌트인 프로바이더 deprecated 명시). 카브아웃: 위 표 참조.
- **C25** — [범용] 에이전트 채팅 프리징 방지/안정성 레이어 — [중간] — VSCode리뷰(2026-04~06) — **Method D: KILL** — Cline($32M)이 이 문제를 자기제품 내부에서 자체 대응 중. 카브아웃: 위 표 참조.
- **C26** — [범용] 멀티프로바이더 어댑터(벤더락인 해소) — [중간] — Cline 리뷰(2026-05~06) — **Method D: KILL** — OpenRouter($40M,$500M밸류)/LiteLLM(47만+다운로드) + **Copilot BYOK 2026GA**(Azure/Anthropic/Gemini/OpenAI/로컬 네이티브전환). 카브아웃: 위 표 참조.
- **C27** — 로컬모델 autocomplete 컨텍스트 품질 개선 — [RAG/엣지LLM][중간] — Codeium/Windsurf 리뷰 — **Method D: KILL** — Tabnine($102M)/Codeium(팀 Google DeepMind $2.4B 인수)/Supermaven(Cursor 인수). 카브아웃(미검증, **중요**): 에어갭/규제산업 특화 로컬 컨텍스트 도구 — **C28 트랙과 통합검토 필요**.

### 에어갭/규제산업
- **C28** — "진짜 제로 아웃바운드" 에어갭 배포 검증기/egress 감시도구 — [엣지서빙/온프레미스][강함, 독립출처2+벤더참고] — "에어갭"이라면서 텔레메트리로 몰래 통신 — ollama#11632(2025-08)/#696
- **C29** — 법무업계향 온프레미스 LLM 배포(변호사-의뢰인 특권 보호) — [엣지서빙][강함, 법원판례2+다수 로펌 client alert 교차확인, 규칙4-2-4 예외 적용] — 클라우드AI 사용 시 특권상실 판례 — **정정(2026-07-04 재검증, raw: `raw/air-gapped/legal-privilege-court-cases-reverify.md`)**: ①*US v. Heppner*, No.25-cr-00503(JSR), SDNY, Judge Rakoff, 구두판결 2026-02-10/서면의견 2026-02-17 — 인용 정확, 15개+ 로펌 교차확인. ②영국 판례는 원래 인용된 사건명·날짜가 부정확했음 — **정정된 정확한 인용: *R (Munir) v Secretary of State for the Home Department (AI hallucinations; supervision; Hamid) [2026] UKUT 81 (IAC)*, 판결확정 2025-11-17**("Hamid"는 당사자명이 아니라 Upper Tribunal 변호사감독관할 표기, "2026-04"는 판결일이 아니라 로펌 client alert 확산 시점이었음). 법리 취지("공개AI에 기밀문서 업로드 시 특권상실")는 원문 인용까지 재확인되어 C29 논지 자체는 유효 — **C17(RAG 감사로깅)과 결합 가능**
- **C30** — 정부/국방 에어갭 엔클레이브 파인튜닝 서비스 — [엣지서빙/양자화][강함(1차증거)이나 ⚠️인력수요≠제품수요 주의] — RFI+실채용공고 2건에 에어갭 요건 명시 — SAM.gov RFI(2026-01)/ClearanceJobs
- **C31** — [범용/약함] 저비용·단기간 에어갭 배포 대안 — [약함, 벤더편향 단일출처] — 대형벤더 배포 6~18개월/$5M+ — iternal.ai(단독, 미검증)
- **C32** — [범용/약함] 헬스케어 인하우스 온프레미스 LLM 전환 지원 — [약함, 벤더편향] — SaaS→인하우스 전환 흐름 — healthcare.digital/ibl.ai(벤더)

**Method D 킬게이트 결과 (C28-C32, 2026-07-04, WebSearch만, 상세근거는 raw/methodd-air-gapped/C2X.md 참조, 진행상황은 progress-methodd-air-gapped.md 참조):**
- C28 → **KILL** (이 각도: 에어갭 egress 모니터링 SaaS) — CalypsoAI($40M+, F5 $180M 인수 2025-09)/HiddenLayer($50M SeriesA)/Protect AI(Palo Alto Networks 인수) — 카브아웃(1회성 zero-egress 컴플라이언스 인증 서비스) 플래그, 미검증(N)
- C29 → **PASS** (이 각도: 법무 온프레미스 배포) — Harvey($11B)/Legora($5.6B) 모두 클라우드 SaaS, 온프레미스 특화 경쟁사·빅테크 로드맵 겹침 미확인. 갭: Harvey/Legora가 향후 온프레미스 확장할 로드맵 리스크 존재
- C30 → **KILL** (국방/연방 전체) — Ask Sage($17M)/Vannevar Labs($75M, DIU $99M계약)/Scale AI(Thunderforge)/Palantir + DIU 조달채널 장악 — 카브아웃(주/지방정부·SMB방산)은 C31로 흡수, 별도 유지 안 함
- C31 → **KILL** — AirgapAI(Iternal Technologies)가 동일 포지셔닝 이미 존재, Intel 공식 파트너 게재(builders.intel.com)+Dell/AWS 파트너 = 빅테크 로드맵 겹침 — 카브아웃(수직 turnkey 패키지) 겹침위험 높아 N처리
- C32 → **PASS** — Hathr AI(클라우드, 펀딩미확인)/John Snow Labs(온프레미스 역량 있으나 무펀딩 부트스트랩)/Microsoft·AWS·Google 전부 클라우드 로드맵 — 갭: John Snow Labs는 펀딩 기준은 피하나 기능적 대체재로서 반증신호 남김

### ET 기원 (Entry A) — 산업 무관 일반 스윕

**Method D 결과(2026-07-04, raw: `raw/methodd-et-origin/`, progress: `progress-methodd-et-origin.md`) — 4/4 전원 KILL:**
- **C33** — [범용] Enterprise Knowledge Graph — [약함] — ET MetaTrends B2B — **Method D: KILL** — Neo4j($325M Series F,$2B+밸류)+Microsoft Fabric IQ Ontology/Google/Palantir Foundry 3파전(2026). 카브아웃: 위 표 참조.
- **C34** — Ai 법률리서치/AI Attorneys — [LLM에이전트/RAG][중간] — ET MetaTrends AI섹션 — **Method D: KILL** — Harvey AI($1B누적,$11B밸류)+Legora($816M누적,$5.55B밸류) "Billion-Dollar Legal AI Arms Race". 카브아웃(미검증, **중요**): 소형로펌·솔로변호사향 협소분야 저가도구 — **C29(법무 온프레미스 특권보호)와 강한 결합 가능성**.
- **C35** — [범용] Construction SaaS — [중간] — ET PassB(Business/Productivity/Industry/SupplyChain) — **Method D: KILL** — BuildOps($127M,$1B유니콘)+Trunk Tools($40M+). 카브아웃: 위 표 참조.
- **C36** — Federated Learning / Edge AI 툴체인 — [엣지AI][중간] — ET MetaTrends AI섹션 — **Method D: KILL** — Flower Labs($20M)+Owkin($354M+,$1B유니콘) + **NVIDIA FLARE+Meta ExecuTorch 공동 모바일FL 추진**(2025-04). 카브아웃: 위 표 참조.

**제외(스킬적합도 낮아 후보 목록에서 생략, 근거 있음)**: Android AICore 저장공간 급증(Google 시스템 앱 이슈, 인디해커가 풀 수 없음), Marketplace M5(강제계정/다크패턴 과금 — 일반 UX, 니치스킬 무관), M7(로그인 깨짐 — 일반), M9(문서 최신화 — 일반), M10(가격정책 변경 반발 — 오래된 일회성 이벤트). Chrome Web Store 재조사에서 발견된 Thunderbit 다크패턴과금(5건 독립확인)도 동일 사유로 후보 미등록(스킬도메인 무관) — gaps.md/raw 참조용으로만 보존.

---

## 🏁 최종 생존 후보 (Phase 4 완료, 2026-07-04) — 원본 36개 + 카브아웃 재검증 종합

Method D(Phase 3) + 카브아웃 재검증(Phase 4, 트랙1)을 모두 거쳐 최종적으로 살아남은 후보 **13개**. "샷건" 목적상 이 13개가 실제 다음 단계(Stage 2 Mid-dive → 실제 실행) 대상이다.

| # | 후보명 | 유래 | 근거강도 | 남은 갭/주의사항 |
|---|---|---|---|---|
| 1 | 하드웨어별 VRAM/양자화 레벨 자동 프로파일링+추천 도구 | C02 | 강함 | ET로 니치키워드 직접교차검증 불가(도구한계), 클러스터 프록시로만 부분확인 |
| 2 | llama.cpp Metal/백엔드 성능회귀 자동 벤치마크·알림 | C03 | 강함 | ET 교차검증 자체가 안 됨(미확인) — 조기탈락 근거로 쓰지 말 것 |
| 3 | 모바일 양자화 실가속 검증 벤치마크 | C04 | 약함(단일DP·오래됨) | 근거 보강 필요 |
| 4 | 신규 모델 아키텍처 day-1 GGUF 변환/양자화 자동화 | C05 | 중간 | Ollama 최신 펀딩액 미확인(browsermcp 재조사 대상으로 남음) |
| 5 | 안전한 양자화 프리셋 검증 도구(스케일값 사전검증) | C08 | 중간 | Neural Magic/OctoML 제품라인 흡수위험 Stage2서 재확인 |
| 6 | 안드로이드 OEM 백그라운드킬 회피+체크포인트 재개형 추론 SDK | C09 | 중간 | ET 교차검증 미확인, 실제 개발자고통 반복도 Stage2서 확인 필요 |
| 7 | 문서 staleness 자동감지+재인덱싱 파이프라인(RAG) | C13 | 중간 | ET 교차검증 미확인 |
| 8 | 서드파티 LLM API 독립 양자화 검증기(참조모델 비교) | C01-카브아웃 | 강함(단, 학술단계) | 학술관심=임박상용화 반대신호일 수 있음, Stage2서 재확인 |
| 9 | **[결합] 소형로펌·솔로변호사 전용 온프레미스 AI법률리서치+감사로그** | C17+C29+C34 | 강함 | Alexi가 "solo~enterprise 전체" 주장 소스 있어 실제 고객층 Stage2서 재확인 필요(중요) |
| 10 | SMB 대상 경량 셀프호스팅 지식그래프 | C33-카브아웃 | 중간 | 신규 발굴, 실제 VOC(독립DP) 아직 얇음 |
| 11 | 국방/제조업IoT 전용 온디바이스 연합학습(금융사기탐지 제외) | C36-카브아웃(좁힘) | 중간 | 서브버티컬로 좁혀졌으므로 실제 수요 재확인 필요 |
| 12 | 헬스케어 인하우스 온프레미스 LLM 전환지원 | C32 | 약함(벤더편향 출처) | 원 소싱 자체가 약함 태그, Stage2서 보강 필요 |

**킬 확정(최종, 재도전 없음)**: C01(원본각도)·C06·C07·C10·C11~C18(RAG 7개)·C19~C23(에이전트 전원+카브아웃 전원)·C24~C28·C30·C31·C33(원본각도)·C34(원본각도)·C35(원본+카브아웃)·C36(금융사기탐지 서브버티컬만).

**🚨 규칙4 적대적 검증 라운드1 결함 기록 (2026-07-04, verification-round1.md, 판정 FAIL)**:
1. **[치명적 — 조치완료 2026-07-04]** C29(법무 온프레미스) 핵심근거인 미/영 법원판례 2건의 raw 백업 파일이 raw/ 트리에서 실종 확인됨 — 출처 추적 불가 상태였음. 재조사 결과: 미국측(*US v. Heppner*)은 인용 완전 정확 재확인. **영국측은 원 인용의 사건명·날짜가 부정확했음이 드러나 정정함**(정확한 인용: *R (Munir) v SSHD [2026] UKUT 81 (IAC)*, 판결확정 2025-11-17 — 위 C29 항목에 정정 반영). 법리 취지 자체는 유효 재확인, raw 백업 재생성 완료(`raw/air-gapped/legal-privilege-court-cases-reverify.md`).
2. **[구조적, 재발방지로 처리, 라운드2에서 범위 정정됨]** Method D 킬게이트(규칙6-3)를 클러스터 상세정독보다 나중에 실행함(원래는 Method D를 가장 먼저 실행하고 통과한 것만 정독해야 함, §4-2-11 위반). **라운드2 재검증에서 위반 범위가 애초 기록(Marketplace/RAG만)보다 넓었음이 확인됨 — 실제로는 Edge-Quant·Android·LLM-Agents·Air-gapped를 포함한 전체 7개 클러스터에서 동일 패턴(소싱 정독 → Method D는 나중)이었다.** 이미 지난 일이라 소급수정 불가하나, 그 결과 다수 클러스터(Marketplace 4/4·RAG 7/8·LLM-Agents 5/5 등)가 사후 킬돼 시간이 낭비됐음을 투명하게 기록한다 — 이 결함이 최종 킬/PASS 판정 자체의 타당성을 훼손하지는 않는다(Method D는 실행 순서와 무관하게 그 자체로 독립적으로 유효한 검사). 향후 세션에서는 **모든 클러스터에 대해** Method D를 반드시 상세정독 전에 실행할 것.

**재료 추적표 추가행 (Phase 4)**:
| 이 단계에서 수집한 재료 | 개수 | 다음 단계에 실제로 넘겼나? | 사유 |
|---|---|---|---|
| 카브아웃 재검증(트랙1, 4개 버킷) | 20개 카브아웃+2개 결합아이디어 | Y | 위 표에 전부 반영, PASS 4개가 최종후보에 편입 |
| gaps.md browsermcp 재조사(CWS, r/AI_Agents) | 2건 | Y(부분) | 둘 다 성공했으나 CWS(Thunderbit)는 스킬무관으로 후보 미등록, r/AI_Agents는 벤더제외 후 신호 미달로 LLM-Agents 킬 판정 유지 |
| ET gaps 재확인(Solar Integration, Expertise-as-a-Service) | 2건 | N(종결) | 실제 카드클릭 재확인해도 ET 서버 자체 404 확정 — 대체출처 없이 종결 |
| ET Meta Trends Beauty/DTC 칩 개별확보 | 26개(13+13) | N(스킬도메인 무관) | 확보는 했으나 뷰티/DTC라 우리 후보 도메인과 무관, 참고용 raw만 보존 |
| ET 9개 PASS후보 교차검증 | 9개 | Y | 6개 부분확인, 3개(C03/C09/C13) ET 데이터커버리지 한계로 미확인 — 조기탈락 근거로 사용 금지, 최종후보 목록에 그대로 유지 |
