# Phase 7 적대적 검증 — Round 2

검증자: 신규 general-purpose 에이전트(fork 아님, 라운드1 수행자와 무관). 기본값 FAIL, 결함 없음을 직접 입증해야 PASS.
대상: `progress-phase7-fix.md`/`raw/phase7-fix/*`가 라운드1 결함 2건을 수정했다고 주장한 것 + Stage2/3 딥다이브 12개 후보 전체를 처음부터 재검증.
일자: 2026-07-04.

## 판정: **FAIL**

---

## 1. 결함1(C02 점수표 미기재) 수정 확인 — 해소됨(문제없음)

- `raw/phase7-fix/c02-score-reconstruction.md`의 6개 차원 표(WTP=3/유통=8/경쟁공백=4/1인개발적합성=3/타이밍=5.8/페인빈도=4, ⚠️재구성 태그 정확히 부착)가 `candidates.md` 116~133행의 표와 **완전히 일치**(가중합 45.8, 감점−20, 최종 25.8/100, REJECT 밴드 유지 서술까지 동일).
- 요약표(315행)에도 "25.8/100(6개 차원 개별점수 재구성판 — 원래 39.0에서 규칙4 결함시정으로 하향)"으로 정확히 반영됨.
- ⚠️재구성 태그가 정직하게 남아있고, "기존 숫자에 맞추기 위해 조정하지 않았다"는 자기고백까지 문서화됨. **결함1 해소 확인.**

## 2. 결함2(C33-카브아웃 라운드2 허위보고) 수정 확인 — 해소됨(문제없음)

- `raw/phase7-fix/c33-carveout-round2-live-repricing.md`에 winpure.com/memgraph.com/neo4j.com 3개 사이트의 실제 WebFetch 결과(인용문 포함: "WinPure pricing depends on your data volume...", "Pricing scales with memory capacity...", AuraDB Professional $65/GB/month 등)가 실물로 존재 — 가짜 인용 아님, 실제 재조회 흔적 확인.
- `candidates.md` 582행(C33-카브아웃 라운드2 섹션)이 "실제 실행 완료"로 갱신되어 raw 파일과 정합.
- `progress.md` 39행/63행도 이 정정을 반영해 SSOT 불일치가 해소됨. **결함2 해소 확인.**
- (참고: candidates.md 자체가 "규칙4 §4-1의 '신규 general-purpose 에이전트' 요건은 다음 Phase 8 라운드2 전체 재검증에서 별도로 충족될 것"이라고 정직하게 명시해뒀고, 본 라운드2가 정확히 그 신규 에이전트 실행에 해당함 — 절차상 문제 없음.)

## 3. 신규 raw 재대조 (라운드1과 겹치지 않는 10개 신규 샘플)

| # | 후보 | 대조한 사실 | candidates.md 서술 | raw 원문 | 판정 |
|---|---|---|---|---|---|
| 1 | C08 | PyTorch Numeric Suite(SQNR)/ExecuTorch ETDump·ETRecord, Deepchecks $1,000/월 | 리스크게이트 §5D·WTP 근거 | `raw/stage3-c08/research-notes.md` 24-25/31행 | 일치 |
| 2 | C09 | dont-kill-my-app 1.7k★/10k forks/181 open issues | WTP·유통 항목 | `raw/stage3-c09/02-competitors-platform-risk-tam.md` 4/25행 | 일치 |
| 3 | C13 | r/LangChain 87k명, LiveVectorLake(arXiv:2601.05270, 2026-01) | 유통·경쟁공백 항목 | `raw/stage3-c13/stage3-deepdive.md` 34/68/80/100행 | 일치 |
| 4 | C32 | AHA Fast Facts 미국 병원 6,093개, AirgapAI $697/user 1회성·"78x more accurate than RAG" | 바텀업TAM·경쟁공백 항목 | `raw/stage3-c32/02-wtp-tam-risk.md` 10행, `01-voc-independent-sources.md` 51행 | 일치 |
| 5 | C36-카브아웃 | Sherpa.ai 총펀딩 $25M+, 제조업 불량률 40%↓(연€500만) | 경쟁공백 재검증 | `raw/stage3-c36-carveout/deep-dive-findings.md` §3 | 일치 |
| 6 | C01-카브아웃 | MRS≈3.2/10(too-early), OpenRouter Auto Exacto 자체흡수 파샬힛 | 타이밍/리스크게이트 | `raw/stage3-c01-carveout/deep-dive-findings.md` | 일치(요약표 322행과도 일치) |
| 7 | C04 | Geekbench AI Pro $99, 독립DP 2개(§4-2-4 미달 정직 기록) | WTP·페인빈도 항목 | `raw/stage3-c04-c05/research-notes.md` | 일치 |
| 8 | C05 | Ollama 누적펀딩 $500K~$625K, Fireworks AI $327M+(day-zero 마케팅) | 경쟁공백·Method D 재검토 | `raw/stage3-c04-c05/research-notes.md` 42/47-50행 | 일치 |
| 9 | 법무결합 | Lean Command("Sovereign Deployment", 창업자 Jason Lease, SDVOSB, Crunchbase 미노출) | 경쟁공백 §신규발견 | `raw/stage3-legal-combo/findings.md` 20-23/47행 | 일치 |
| 10 | 법무결합 | G2 SMB세그먼트(MyCase 98%/Eve Legal 97%/Everlaw 64%), 법조고용 10년내최고 124만/변호사70%주간AI사용 | 유통·수요크로스체크 | `raw/stage3-legal-combo/findings.md` 41/42행 | 일치 |

9개 사실은 raw와 정확히 일치. **그러나 10개째 대조 과정에서 별도의 새 결함을 발견함(아래 §4).**

## 4. 🚨 신규 발견 결함 — 법무결합 §4(유통) "ABA GPSolo 20,000+ 구독자" 출처 미확인 (§4-2-9 위반)

`candidates.md` 704행: "ABA GPSolo(Solo Small Firm General Practice Division) 뉴스레터 **20,000+ 구독자**(마케팅자료 기준, 공식회원수 비공개 — ABA 전체회원에 복함, 독립 유료커뮤니티 성격 약함)."

- 이 후보의 유일한 raw 백업 파일 `raw/stage3-legal-combo/findings.md`(총 49행, 전체 정독함)를 "GPSolo", "20,000", "bar association", "newsletter", "division" 등 모든 관련 키워드로 검색했으나 **이 수치·출처에 대한 언급이 단 한 줄도 없음.**
- 세션 내 다른 관련 raw 디렉터리(`raw/carveout-legal-combo-etorigin/method-d-findings.md` 포함)와 세션 전체 `raw/`도 재검색했으나 "GPSolo"라는 문자열 자체가 이 파일 하나에도 등장하지 않음 — 세션 전체에서 이 주장의 원본 근거가 어디에도 존재하지 않는다.
- `progress-stage3-legal-combo.md`의 로그(11번째 항목)는 "유통(ABA GPSolo, 주협회, G2 SMB세그먼트, PLG자가확산 평가) — 완료"라고 적어, **완료됐다고 자체 보고했으나 실제 raw 산출물은 남기지 않은 항목**임이 확인된다.
- 이는 규칙4 §4-2-9(출처 추적성) 위반이자, 규칙5(raw 백업 의무)의 실질적 미이행 사례다 — 이번 임무 지시문이 특별히 경고한 "허위/미확인 보고 패턴이 다른 후보에도 있는지 의심하라"는 우려가 실제로 적중한 사례.
- 이 항목은 유통(§4) 점수 5/10의 여러 근거 중 하나(다른 근거: ABA GPSolo 외 G2 SMB세그먼트·주 변호사협회 파편화·Lawyerist 등은 raw에 없거나 위 §3에서 확인된 별도 근거로 지지됨)로, 이 한 줄이 빠져도 점수 자체(5/10)가 크게 바뀔 근거는 약해 보이나, **§4-2-9는 "결과가 안 바뀌면 봐준다"는 예외를 허용하지 않는다** — 출처 없는 구체 수치(20,000+)가 candidates.md에 인용부호처럼 박제되어 있다는 사실 자체가 결함이다.

이는 데스크 리서치로 충분히 메울 수 있는 결함이다(원 출처를 실제로 WebSearch/WebFetch로 재확인하거나, 확인 불가 시 수치를 삭제하고 "출처 미상, 갭으로 기록"으로 정정하면 된다) — §4-3 기준상 자동으로 FAIL 사유가 된다.

## 5. §4-2-9/§4-2-5/§4-2-8/§4-2-11/규칙5/규칙5-5 재판단

- **§4-2-9(출처추적성)**: 위 §4에서 결함 발견 — **FAIL 사유**.
- **§4-2-5(데이터독립성)**: C04(독립DP 2개, 미달 정직 기록), C33-카브아웃(독립DP 1개, 정직 기록), C09(집계지표 vs 개별원문 구분 명시) 등 전반적으로 동일스레드/집계지표를 독립DP로 착각한 사례 없음. 벤더 자기홍보 배제(C33-카브아웃 HN 계정)도 확인됨. 문제 없음.
- **§4-2-8(확증편향, HOLD 3개)**: C03(메인테이너 개인 벤치마크 리스크 축소 없음)·C01-카브아웃(MRS 3.2 too-early 확정, 자체흡수 위험 명시)·법무결합(50.0 정확 경계, Lean Command 신규 경쟁사로 하향 조정 투명) — 낙관 편향 흔적 없음, 오히려 보수적. 라운드1 판단과 동일하게 재확인됨.
- **§4-2-11(절차준수)**: progress.md 332행에 Method D 실행순서 위반 범위가 7개 클러스터 전체였음을 투명 기록 — 이미 지난 일로 소급 불가하나 은폐 없음. 문제 없음(라운드1과 동일).
- **규칙5 게이트(raw백업+progress)**: 12개 후보 전부 raw 디렉터리 존재. 단, §4에서 지적한 대로 법무결합의 GPSolo 주장은 "raw 백업이 있다고 표기됐으나 실제 그 특정 사실에 대한 백업이 없는" 사례 — 규칙5 게이트 관점에서도 부분 결함.
- **규칙5-5(재료추적표)**: phase7-fix 재료추적표(C02 재구성/C33 라이브재조회)는 Y로 정확히 기록됨. 각 Stage3 섹션 하단 재료추적표도 대부분 존재. GPSolo 관련 재료는애초 표에 등재조차 안 돼 있어 "누락된 재료가 표에 안 뜬" 유형은 아니고, "실행 안 한 조사를 완료로 기재"에 더 가까움(§4-2-9와 동일 결함의 다른 표현).

## 6. 종합

라운드1이 지적한 결함1·2는 실제로 성실하게 해소됐다(자기변호 없이 점수 하향까지 반영). 그러나 이번 라운드2가 지시받은 대로 "다른 후보에도 허위/미확인 보고가 더 있는지" 새로 표본을 넓혀 재대조한 결과, **법무결합 후보의 "ABA GPSolo 20,000+ 구독자" 수치가 raw 어디에도 근거가 없는 채로 candidates.md와 progress 로그에 "확인/완료"로 박제돼 있는 새로운 §4-2-9 위반을 발견**했다. 이는 메울 수 있는 결함(재조사 또는 수치 삭제로 즉시 해소 가능)이므로 §4-3 기준상 조건부 없이 **FAIL**이다.

## 발견된 결함 목록 (라운드2)

1. **[신규, 메울 수 있음]** 법무결합(C17+C29+C34) §4 유통 항목의 "ABA GPSolo 20,000+ 구독자" 수치가 `raw/stage3-legal-combo/findings.md`(전체 49행 정독) 및 세션 전체 raw 어디에도 근거가 없음 — §4-2-9 위반. → 원 출처를 실제 WebSearch/WebFetch로 재확인해 raw에 인용문·URL을 백업하거나, 확인 불가 시 candidates.md에서 이 수치를 삭제하고 "출처 미상/갭"으로 정정할 것.

## 최종 판정: **FAIL**

메울 수 있는 결함(위 1건)이 존재하므로 조건부 없이 FAIL. 다음 라운드 진입 전 이 결함을 해소하고 재검증할 것. (결함1·2는 이미 해소 확인됨 — 재작업 불필요.)
