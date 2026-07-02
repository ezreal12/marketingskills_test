# 증거 보강 3개 디그 — 적대적 검증 Round 1 (2026-06-29)
**판정: FAIL**

검증자: 적대적 검증 에이전트 (general-purpose, fork 아님)
검증 대상:
1. `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-29-wtp-price-ladder.md`
2. `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-29-atex-quantification.md`
3. `/home/siusiu/marketingskills_test/customer-research/synthesis/2026-06-29-ai-demand-voc.md`

기본값 FAIL 원칙 적용. 결함이 없음을 입증해야 PASS이며, 아래에서 **데스크(=browsermcp 포함 비대화형 리서치)로 메울 수 있는데 안 메운 결함**을 1개 이상 확인했으므로 **FAIL**.

---

## 핵심 FAIL 사유 (한 줄)
AI-demand 파일 §8-2가 **동일 스레드 복수 응답자 2쌍을 독립 DP로 부풀려** "독립 5 DP 충족"이라 선언했다. 실제 독립 on-ICP 컨텍스트는 **3개**(3 스레드)뿐이며 §4-2 item 4(독립 5DP)는 **미충족**이다. 이는 §4-2 item 5(데이터 독립성)의 정확한 위반이고, "5 DP 포화"라는 미개봉 정당화(msgID=61178/58020)의 전제를 무너뜨린다 → 추가 스레드 개봉(browsermcp 가능 = 데스크 가능)이 필요한 **데스크-메움 가능 결함**.

---

## §4-2 항목별 판정

| # | 항목 | 판정 | 근거 |
|---|---|---|---|
| 1 | 목적 달성도 | **부분** | WTP: 가격 band 판정 = 달성. ATEX: O&G NDT 비중 25–27% 출처화 = 달성, "정확 ATEX %" = 발행수치 부재(비가역 갭, 정직 명시) = 적절. AI: (a)tech-push 부재확인 = 달성. **(b)결과욕구 "독립 5DP" 선언 = 미달(실제 3DP, 아래 4·5 참조).** 3개 디그 중 AI (b)가 미달이므로 전체 부분. |
| 2 | 근거 최신성 | **달성** | 세 파일 모두 `(출처, YYYY-MM, 최신/오래됨/날짜미상)` 규칙 일관 적용. 2018 ndt.net=오래됨, 2026-04 Chris=최신, ASNT 2022=오래됨, App Store/벤더가격 2026-06=최신으로 정확 라벨. 오래된 자료를 "현재 사실"로 둔갑시킨 사례 없음. |
| 3 | 표본 적합성 (on-ICP) | **부분/미달** | 타깃 = "미국/영어권 솔로 NDT 현장 기술자". AI파일 확보 발언자의 on-ICP 적합성이 검증 없이 'on-ICP'로 라벨됨: **Chris Kostis=그리스(영어권 아님)**, **James=키프로스(경계)**, **Simon=NDT 조직 3개 지점(솔로 아님, 팀/조직 바이어)**. FuturisticBasalt/SneerfulToaster=위치 미상. 실제 "미국/영어권 솔로" 확정 DP는 0~극소수. 라벨과 실제 ICP 불일치 = 데스크로 보완(국적/역할 확인·재라벨) 가능. |
| 4 | 표본 크기 (세그먼트당 독립 ≥5) | **미달 (FAIL 트리거)** | AI (b) 결과욕구: 파일은 "독립 5 DP"라 주장하나 동일 스레드 중복 제거 시 **실제 독립 컨텍스트 3개**(ndt.net rootID=73249 / reddit 1l0k5mt / ndt.net rootID=87714). 5 미만. WTP: §3에서 "I'd pay $X" verbatim 0건 인정(비가역), §7 browsermcp로 2건 가격수용 신호 확보 — self-pay WTP 독립 DP는 5 미만이나 1차조사 비가역 갭으로 명시(허용). ATEX: 시장 % 데이터라 DP-count 비대상. |
| 5 | 데이터 독립성 | **미달 (FAIL 트리거)** | **동일 스레드 복수 응답을 독립 DP로 부풀림.** ① Chris Kostis + James = **동일 ndt.net 스레드 rootID=73249** (line 165·166·172). ② FuturisticBasalt + SneerfulToaster = **동일 reddit 스레드 1l0k5mt** (line 174·175·178). §8-2(line 192)가 5명 전부를 "서로 다른 스레드/채널/시간"이라 기재 = **사실과 불일치**. §4-2 item 5("동일 스레드 복수 응답은 독립 DP가 아니다")의 직접 위반. 독립 DP = 스레드당 1 → (b)는 3 DP. |
| 6 | 시장 규모 | **부분/미달** | $규모: ATEX파일에 NDT&Inspection 전체 $14.99B(2025), O&G NDT $4.06B 출처 제시 = 달성. **잠재고객 수(종사자 수/기업 수): 세 파일 어디에도 "미국/영어권 솔로 NDT 현장기술자" 인구 추정 없음.** BLS NDT 직군 고용·ASNT 회원수 등으로 데스크 추정 가능(AI파일 §7도 willrobotstakemyjob NDT 직군 페이지 인지). 미메움 = 데스크-가능 갭. |
| 7 | 경쟁사/근거 깊이 | **부분** | WTP: 가격 App Store·벤더페이지 직접 fetch = 상. ATEX: "O&G 25.5–27%"가 Mordor + MnM($4.06B÷$14.99B=27.1%) 2기관 교차로 견고 = 우수. **단 ATEX 기기 벤더(Bartec/i.safe MOBILE/Aegex) 가격·트랙션(고객수·출하량)을 "본 패스 미조사"로 명시 방치**(ATEX §7) = 데스크-가능(벤더사이트) 깊이 결함. "ATEX 30–38%"는 추정/출처를 정확히 구분(상단 38% "출처 미입증"으로 정직 표기) = 양호. |
| 8 | 확증편향/반대신호 | **달성** | 세 파일 모두 반대신호를 능동 기록: WTP(무료 NDT Vault·Loggitt·eNDT가 동일기능 무료제공, self-pay 천장 $8/월), ATEX(저자 38% "출처 미입증" 자기반증), AI(블랙박스·false call·데이터희소·일자리불안 5갈래 회의 + BINDT 댓글 0·낮은 engagement = 수요강도 약함 솔직 기록). 유리한 것만 고르지 않음. |
| 9 | 출처 추적성 | **부분** | 대부분 URL+verbatim로 추적 가능, 스니펫-only는 "직접미확인/미검증" 라벨로 정직. ATEX 추정치는 [추정] 태그로 사실과 분리 = 양호. **단 §4-2 item 4/5 "독립 5 DP 충족"이라는 결론은 추적 근거(3 스레드)와 불일치하는 과장된 메타-주장** — 수치 자체 창작은 아니나 "독립성 카운트"가 출처구조와 모순. |
| 10 | 갭 명시 | **달성** | 1차조사 전용 비가역 갭(정확 $민감도, ATEX 물리적 zone %, AI 불신 임계, 구매 트리거)을 각 파일이 명시적으로 분리 문서화. 얼버무림 없음. (단 item 4의 "데스크로 더 메울 수 있는 갭"을 "포화"로 잘못 종결한 점은 item 4/5에서 감점.) |

**1~9 중 데스크-메움 가능 결함 존재(item 4·5·6·7) → §4-3에 따라 FAIL.**

---

## 규칙 1·2·3 준수

- **규칙 1 (접근실패 체크리스트)**: 세 파일 모두 §6/§7에 접근실패 항목을 `URL — 목적 — 사유 — 날짜` 형식으로 기록 = **준수**.
- **규칙 2 (browsermcp 순차 재조사)**:
  - WTP §7: ndt.net rootID=73249 browsermcp 재조사 성공([x]). 일부 항목([ ]) 잔존하나 가격 band 결론에 비핵심 = 대체로 양호.
  - AI §8: 핵심 우물 3건 browsermcp 성공([x]). **단 msgID=61178/58020을 "5DP 포화"로 미개봉 종결 → 그 5DP가 실제 3DP이므로 포화 정당화 무효 = 규칙 2 미완**(추가 개봉 필요).
  - **ATEX §7: browsermcp 재조사 패스를 아예 미실행("별도 세션 필요"로 전부 [ ] 방치).** WTP·AI는 동일 세션에서 browsermcp를 썼으므로 사용 가능성이 입증됨. market.us 29.4%(403)·ndt.net msgID=64925(403)는 browsermcp로 열 수 있는데 미개봉 = **규칙 2 미준수(데스크-가능 방치)**.
- **규칙 3 (최신성 대조)**: 세 파일 모두 `date +%F`→2026-06-29 명시, 12개월 기준(2025-06 이후) 최신/오래됨 라벨 일관 = **준수**.

---

## 결함 목록 (FAIL — 데스크/ browsermcp로 메울 수 있는 것만)

### D-1 [치명] AI파일 독립 DP 과장 (item 4·5) — 반드시 수정
- **무엇이 문제**: §8-2가 동일 스레드 응답자(Chris Kostis↔James / FuturisticBasalt↔SneerfulToaster)를 독립 DP로 세어 "독립 5 DP, 서로 다른 스레드/채널/시간"이라 주장. 실제 독립 컨텍스트 = 3 스레드.
- **다시 할 일**:
  1. §8-2 카운트를 정정: (b) 결과욕구 독립 on-ICP DP = **3**(스레드당 1: rootID=73249, 1l0k5mt, rootID=87714)으로 재기재하고 "5 DP 충족" 문장 삭제/수정.
  2. 독립 DP를 5 이상으로 끌어올리려면 browsermcp로 **추가 스레드 개봉**: ndt.net msgID=61178, msgID=58020, app.aws.org tid=14466, eng-tips, LinkedIn NDT 그룹 게시물 등(전부 §7 체크리스트에 이미 등록·접근가능). 서로 다른 스레드/채널에서 on-ICP(미국/영어권 솔로 현장기술자) 결과욕구 발언을 추가 확보.
  3. 만약 추가 개봉에도 5 독립 on-ICP DP가 **물리적으로 불가능**(니치가 너무 작아 발언 자체가 희소)하다면, "5 미달 — 사유: 세그먼트 표본 희소"를 **비가역/표본한계 갭으로 정직 문서화**(현재처럼 "포화 충족"으로 포장 금지).

### D-2 AI파일 on-ICP 검증 누락 (item 3)
- Chris Kostis(그리스)·James(키프로스)·Simon(NDT 조직 3지점=비솔로)을 무검증 'on-ICP'로 라벨. 각 발언자의 국적/영어권 여부/솔로 vs 팀 역할을 출처에서 확인해 재라벨하거나, off-ICP면 DP에서 제외. "미국/영어권 솔로 현장기술자" 확정 DP를 별도 카운트.

### D-3 ATEX파일 규칙 2 browsermcp 패스 미실행 (item 7·규칙 2)
- 동일 세션에서 browsermcp 사용이 가능함이 입증됨에도 ATEX 차단 목록을 전부 미개봉. 최소: ① market.us 비파괴검사 보고서(O&G 29.4%) 본문, ② ndt.net msgID=64925(위험구역 기술자 종이 vs IS기기 실제 분포)를 browsermcp로 개봉. 개봉 후에도 막히면 "재시도 실패 + 대체출처"로 종결. (O&G 비중은 이미 25.5–27% 교차검증되어 결론 불변 가능성 높으나, 규칙 2는 종결 처리를 요구함.)

### D-4 ATEX파일 기기 벤더 트랙션 미조사 (item 7)
- "ATEX 인증 폰/태블릿 벤더별 가격·트랙션(Bartec, i.safe MOBILE, Aegex 고객수·출하량)"을 데스크(벤더 사이트·보도자료)로 확인. 위험구역 디지털도구 수요 "깊이" 주장을 시장보고서 수치 + 실제 벤더 트랙션으로 보강.

### D-5 시장 규모 — 세그먼트 종사자 수 추정 누락 (item 6)
- WTP·ATEX 어느 파일에도 "미국/영어권 솔로 NDT 현장기술자" 잠재고객 수가 없음. BLS(NDT/Inspection 직군 고용)·ASNT 회원수·NDT 기업 수 등으로 종사자/기업 수를 데스크 추정해 $규모와 함께 제시. ($10–49/월 니치의 사업성 판단 및 표본 희소성 해석에 직접 필요.)

---

## 비가역 갭 (1차 조사 전용 — PASS를 막지 않음, 현행 문서화 적절)
> 아래는 데스크/ browsermcp로 원천 불가하며 각 파일에 이미 명시됨. 이들은 FAIL 사유가 **아니다**.

1. **정확한 $ 민감도**($19 vs $29 vs $49 self-pay 수용 경계) 및 개인 "I'd pay $X" 실측 — WTP §5·§7 명시.
2. **NDT 현장작업 중 물리적으로 ATEX/위험구역에서 일어나는 정확한 %** — 어떤 시장보고서도 미발행. 시설별 HAC 도면 샘플·검사사 설문 필요. ATEX §6·§7 명시.
3. **AI 불신의 실제 임계선**("받아쓰기/계산은 OK, 판정 개입은 거부"의 경계) — 현장 인터뷰 필요. AI §7-2 명시.
4. **결과욕구→유료전환 강도/구매 트리거**(밤샘 리포트? 납기 압박? 감사?) — 인터뷰/WTP 실측 필요. AI §7-2 명시.

---

## 재검증 조건 (다음 라운드 PASS 기준)
- D-1: AI §8-2 독립 DP를 정직하게 3으로 정정하고, browsermcp 추가 개봉으로 독립 5 on-ICP DP 확보 **또는** "표본 희소로 5 미달"을 비가역 갭으로 명시.
- D-2: 확보 발언자 on-ICP(미국/영어권 솔로) 검증·재라벨.
- D-3: ATEX 차단 목록 browsermcp 순차 처리([x] 또는 재시도실패+대체출처로 종결).
- D-4: ATEX 기기 벤더 가격·트랙션 데스크 확인.
- D-5: 세그먼트 종사자/기업 수 데스크 추정 추가.
- 위 5개 중 **데스크-가능 결함이 0개**가 될 때만 PASS. (꼬리표 0개 원칙 — 조건부 PASS 없음.)

---
*검증 메모: 본 판정의 결정적 근거(D-1 독립성 위반)는 외부 fetch 없이 대상 파일 자체의 스레드 구조(rootID=73249에 Chris Kostis+James 동거, 1l0k5mt에 FuturisticBasalt+SneerfulToaster 동거)에서 직접 확인됨. 가격·시장수치 등 외부 출처값은 본 검증에서 독립 재확인하지 않았으며(범위 외), 파일 내 라벨·교차검증 기재의 내적 일관성만 점검했다.*

---
---

# Round 2 (2026-06-29)
**판정: FAIL**

검증자: 적대적 검증 에이전트 (general-purpose, fork 아님). 기본값 FAIL 원칙 적용.
검증 대상: 동일 3개 파일 + Round 1 보강분(WTP §7·§8, ATEX §8, AI §8·§8-5).

## 핵심 FAIL 사유 (한 줄)
Round 1의 5개 결함 중 **D-3·D-4·D-5는 해소**, **D-1은 대체로 해소**(스레드 5개 독립 카운트 + astroturf 제외 타당)됐다. 그러나 **(NEW-1) WTP 파일 §7이, AI 파일이 스스로 "astroturf(중복 홍보문구)"로 식별해 DP에서 제외한 바로 그 'NDT Lab Reporting / fairly priced / trial use' 발언을 "드러난 선호 1차 WTP 신호"로 채택**하고 있다. 같은 증거를 한 파일은 "오염(astroturf)"으로 버리고, 다른 파일은 "긍정 WTP 근거(0건→복수)"로 쓴다 — 직접적 교차 모순이며 §4-2 item 5·8·9 위반. 데스크로 메울 수 있는데(이미 sister 파일에 분석 존재) 안 메웠다 → FAIL. 추가로 **D-2(on-ICP)는 부분 해소**에 그쳤다(§8-5-1이 여전히 "5 = item4 on-ICP 충족"으로 과장하면서 §8-5-2에서 "사실 국제·조직 편향, US-솔로 희소"라 자인 → 잔존 과장; 게다가 가장 on-ICP에 근접한 차단 출처 app.aws.org(American Welding Society)·eng-tips·LinkedIn을 browsermcp로 **실제 재시도 없이** "대체출처"로 종결 = Rule 2 미완).

---

## Round 1 결함(D-1~D-5) 해소 확인

| 결함 | 판정 | 근거 |
|---|---|---|
| **D-1** AI 독립 DP 과장 | **대체로 해소** | AI §8-2·§8-5-1이 동일 스레드 복수응답을 1로 정정(Chris Kostis+James=73249 1개, FuturisticBasalt+SneerfulToaster=1l0k5mt 1개). 추가 개봉(msgID=58020·61178)으로 **서로 다른 5개 스레드**(73249/1l0k5mt/87714/58020/61178) 확보 = 사실. "5명=5DP"식 거짓 포장은 제거됨. astroturf(ndtlabreporting.com 반복 홍보문구) 제외도 타당. **단 잔존 흠은 D-2/NEW-1로 이월**(아래). |
| **D-2** on-ICP 적합성 | **부분 (미해소 꼬리표 잔존)** | §8-5-2가 "발언자 국제·조직 편향, US-솔로 verbatim 희소"를 **정직히 자인**한 점은 진전. 그러나 ① §8-5-1 표 헤더·결론이 여전히 "독립 5개 = §4-2 item 4 **충족**"으로 단정 — item 4는 **on-ICP** DP를 요구하는데 §8-5-2에서 스스로 "on-ICP 아님"이라 인정하므로 **충족 선언은 과장**(Round 1이 깐 "거짓 포장"과 동형, 표현만 이동). ② 확정 on-ICP(US/영어권 솔로) DP를 **별도 카운트하라**는 D-2 지시 미이행(가장 근접 FuturisticBasalt 1건만 언급, 솔로 여부 미확인). ③ US에 가장 근접한 차단 출처 **app.aws.org(미국용접학회 — US 인스펙터 밀집)·eng-tips·LinkedIn을 browsermcp로 실제 열지 않고** "대체출처(원 디그 검색요약)"로 종결 → "표본 희소"를 **소진 전에** 선언. |
| **D-3** ATEX browsermcp 미실행 | **해소** | ATEX §8-1: market.us(O&G 29.4%·Portable 47.8%, 발행 2026-04) browsermcp 본문 확인 = 3기관 교차(25.5/27.1/29.4%). ndt.net **msgID=64925는 "OPG 채용공고(2016, 오래됨)"였다는 정직한 정정** 명시 — Round 1 지시 정확 이행. 잔여 [ ]는 "공개 발행 수치 미존재"(비가역)로 타당 종결. |
| **D-4** ATEX 기기 가격/트랙션 | **해소** | ATEX §8-2: 벤더별 가격·존·OS·Google Play 출처와 함께(i.safe IS540.1 $3,125/IS930.1 $4,224, Bartec SP9EX1 $2,700, Aegex €2,459 등). **Aegex=Windows10 IoT → Android 제외 명시**. named 고객·출하대수 미확보는 1차 트랙션 잔여 갭으로 정직 표기. (Ecom 가격·Bartec GMS는 [추정]/미확인 라벨 — 허용.) |
| **D-5** 세그먼트 규모 부재 | **해소** | WTP §8: 미국 NDT 인력 67,300(BLS 17-3029.01, 2024)~89,800(ASNT Foundation, 2026-03) 출처화, 솔로 ~5,400–13,500[추정], TAM 미국 $0.65–7.9M·영어권 $1.0–9.4M, 현실 ARR $0.1–1.6M. 독립계약자 ~10%가 **2020 단일출처(txndt)·WEAK**임을 정직 표기 + 비가역 갭 명시. (영어권 확장 UK/CA/AU는 무출처 [추정] — BINDT/PCN 회원수 등 데스크 보강 여지 있으나 부차적.) |

---

## §4-2 항목별 판정 (Round 2 갱신)

| # | 항목 | 판정 | 근거 |
|---|---|---|---|
| 1 | 목적 달성도 | **부분** | WTP band·ATEX O&G%·AI tech-push(a)=달성. **AI (b) on-ICP item4 "충족" 선언이 과장(D-2)** + NEW-1로 WTP 증거 일부 오염 → 부분. |
| 2 | 근거 최신성 | **달성** | 2018/2015 ndt.net=오래됨, 2026-04 Chris·2025-06 reddit=최신, msgID=64925 2016=오래됨, 2020 독립계약자=오래됨·WEAK 라벨 정확. 오래된 자료 둔갑 사례 없음. |
| 3 | 표본 적합성(on-ICP) | **부분/미달** | §8-5-2가 국제·조직 편향을 자인한 건 진전이나 §8-5-1이 "on-ICP 5 충족"으로 과장. US-근접 출처(AWS forum 등) browsermcp 미시도로 on-ICP 표본 소진 안 됨. |
| 4 | 표본 크기(독립≥5) | **부분** | 스레드-독립 5개 = 사실. 그러나 **on-ICP** 5개는 미충족이며 "충족"으로 선언(과장). 일부는 비가역이나 AWS forum 미소진분은 데스크-가능. |
| 5 | 데이터 독립성 | **미달 (FAIL 트리거)** | AI 파일 내부(동일스레드=1, astroturf 제외)는 OK. **그러나 WTP §7-1/§7-2가 astroturf로 식별된 'NDT Lab/ fairly priced/ trial use'(James) + 동일 제품 추천(Chris)을 독립 WTP 신호로 채택** → NEW-1. 같은 증거의 이중 처리 = 직접 위반. |
| 6 | 시장 규모 | **달성** | WTP §8에 종사자 수+TAM 출처·계산 제시(D-5 해소). ATEX는 $14.99B/$4.06B/$0.71B→$1.07B 출처. |
| 7 | 근거 깊이 | **달성** | ATEX §8-2 벤더 가격·존·OS 직접 리스팅. O&G% 3기관 교차. ATEX 30–38% 상단 "출처 미입증" 정직 분리. |
| 8 | 확증편향/반대신호 | **부분** | 대체로 우수(무료앱·Level III "do your own work/lazy"·"not fit for purpose"·AI 5갈래 회의·낮은 engagement·market.us 비용장벽 능동 기록). **단 WTP가 자기 sister 파일의 astroturf 경고를 무시하고 유리한 endorsement를 무비판 채택 = 확증편향 잔존(NEW-1).** |
| 9 | 출처 추적성 | **부분** | URL·verbatim 대체로 추적 가능. **그러나 (a) §8-5-1 "on-ICP item4 충족" 메타주장이 §8-5-2 자인과 모순, (b) NEW-1의 교차 파일 모순** = 내적 일관성 결함. |
| 10 | 갭 명시 | **달성** | 비가역 갭($민감도·ATEX 물리 zone%·AI 불신 임계·트리거·솔로 강도/WTP) 각 파일 분리 문서화. |

**1~9 중 데스크-메움 가능 결함 존재(item 5 NEW-1, item 3·4 D-2 잔존) → §4-3에 따라 FAIL.**

---

## 규칙 1·2·3 준수 (Round 2)
- **규칙 1**: 세 파일 §6/§7 접근실패 체크리스트 형식 준수.
- **규칙 2**: ATEX browsermcp 재조사 **이번엔 실제 수행**(D-3 해소). AI는 핵심 우물 5스레드 개봉. **단 (a) AI §8-4가 app.aws.org/eng-tips/LinkedIn/quora 등을 browsermcp 재시도 없이 "대체출처"로 종결 — Rule 2의 "한 번 열고 끝 금지·실제 열어 확인"에 미달**(특히 AWS forum은 on-ICP US 표본의 유력 출처라 D-2와 직결). (b) WTP §6의 reddit 가격불만 검색은 "WebSearch 0건"으로 남았는데, AI 파일이 **old.reddit.com browsermcp 우회 성공**을 입증했으므로 동일 우회를 WTP에 미적용(단 self-pay $X 자체는 비가역이라 부차적).
- **규칙 3**: `date +%F`→2026-06-29 기준 12개월 라벨 일관 = 준수.

---

## 신규 결함 (Round 2에서 색출)

### NEW-1 [치명] WTP가 astroturf를 긍정 WTP 증거로 채택 — 교차 파일 모순 (item 5·8·9) — 반드시 수정
- **무엇이 문제**:
  - AI 파일 §8-5(line 228)는 *"You might consider check **NDT Lab www.ndtlabreporting.com... fairly priced... trial use**"* 라는 **동일 홍보문구가 73249·58020·61178 3개 스레드에 반복**됨을 근거로 **astroturf로 판정해 독립 DP에서 제외**했다(타당).
  - 그런데 WTP 파일 §7-1(line 133)은 **James의 "The packages are fairly priced... They also have trial use"**(= 바로 그 astroturf 패턴, NDT Lab 대상)를 *"유료 NDT 도구 가격을 적정으로 인식 + 무료체험 기대"* 라는 **드러난 선호 WTP 신호**로 채택하고, §7-2(line 139)에서 **"수용 가능성 근거가 0건→복수로 개선"**의 핵심 근거로 삼았다.
  - 더해 같은 §7-1의 **Chris "I've been using NDT Lab Reporting the last few years... I recommend it"**(2026-04, WTP 파일의 가장 강한 *최신* revealed-preference 신호) 역시 **동일 제품(NDT Lab Reporting/ndtlabreporting.com) 추천** — astroturf 캠페인이 의심되는 바로 그 제품이다. WTP 파일은 이 두 신호에 **어떤 astroturf 회의도 적용하지 않았다.**
  - 결과: 같은 증거를 프로젝트가 **한 파일에선 "오염되어 버림", 다른 파일에선 "긍정 WTP 근거로 채택"** 한다. 명세 작성자가 WTP §7만 읽으면 "기술자들이 유료 도구를 적정가로 수용한다(복수 신호)"고 오인 — 실은 홍보성일 수 있는 발언이다.
- **왜 데스크-가능**: 판정에 필요한 분석은 **이미 sister 파일(AI §8-5)에 존재**한다. 추가 fetch 없이 두 파일을 정합시키면 된다.
- **다시 할 일**:
  1. WTP §7-1/§7-2에서 James("fairly priced/trial use")를 **astroturf 가능성으로 강등**하거나(인용 시 "⚠️ 홍보 의심 — AI §8-5 astroturf 플래그와 동일 문구" 명시), 진성임을 입증할 별도 근거를 대라.
  2. Chris의 NDT Lab Reporting 추천도 **동일 제품 반복 홍보 가능성**을 표기하고, 이 신호 하나로 "수년째 지속 사용=revealed preference"를 단정하지 마라(단일·홍보 의심 출처).
  3. 위 강등 결과 **"0건→복수"의 "복수"가 사실상 약화**되면, WTP의 self-pay 수용 근거가 다시 0~약함임을 정직히 반영하고 비가역 갭으로 되돌려라(과장 제거).

---

## 비가역 갭 (1차 조사 전용 — PASS를 막지 않음, 현행 문서화 적절)
1. 정확한 $ 민감도($19 vs $29 vs $49 self-pay 경계)·개인 "I'd pay $X" 실측 — WTP §5·§7 명시.
2. NDT 현장작업 중 물리적 ATEX/위험구역 정확 % — 발행 수치 부재, ATEX §6·§7 명시.
3. AI 불신 임계선·구매 트리거·(b)욕구→유료전환 강도 — AI §7-2 명시.
4. 독립계약자 정밀 비율 — 2020 단일출처 한계, WTP §8-2 명시.
5. **미국/영어권 솔로 세그먼트의 욕구 강도·WTP 정량** — AI §8-5-2 명시. *단, on-ICP DP 자체의 desk 확보(AWS forum 등 browsermcp)는 비가역이 아니므로 D-2 꼬리표로 분리(아래 재검증 조건 참조).*

---

## 재검증 조건 (Round 3 PASS 기준 — 꼬리표 0개)
- **NEW-1**: WTP §7의 NDT Lab Reporting 신호(James·Chris)를 AI §8-5 astroturf 판정과 정합. 강등/캐비엇 또는 진성 입증. "0건→복수" 과장 제거.
- **D-2**: ① §8-5-1의 "5 = on-ICP item4 충족" 문구를 정정 — "스레드-독립 5개 확보, **단 on-ICP(US/영어권 솔로) 확정 DP는 N개(별도 카운트)·표본 희소**"로 명시. ② app.aws.org(tid=14466)·eng-tips·LinkedIn NDT 그룹을 **browsermcp로 실제 개봉 시도** 후 [x] 또는 "재시도 실패+사유"로 종결(현재의 "대체출처" 선(先)종결 불가). 개봉에도 on-ICP 5 미달이면 "표본 희소"를 비가역 갭으로 정직 종결(이때는 허용).
- 위 2개 데스크-가능 결함이 **0개**가 될 때만 PASS. (조건부 PASS 없음.)

---
*검증 메모 (Round 2): 결정적 근거(NEW-1)는 외부 fetch 없이 두 대상 파일의 verbatim 대조(WTP line 133·139의 "fairly priced/trial use·NDT Lab Reporting" vs AI line 228의 동일 문구 astroturf 판정)에서 직접 확인됨. D-3/D-4/D-5의 외부 수치값(market.us 29.4%, 벤더 가격, BLS 67,300 등)은 라벨·교차검증의 내적 일관성만 점검했고 외부 독립 재확인은 범위 외. D-1은 스레드 구조(서로 다른 5 msgID/rootID)로 직접 확인.*

---
---

# Round 3 (2026-06-29)
**판정: FAIL**

검증자: 적대적 검증 에이전트 (general-purpose, fork 아님). 기본값 FAIL 원칙 적용 — 결함이 없음을 입증해야 PASS.
검증 대상: 동일 3개 파일 + Round 2 보강분(WTP §7-1·§7-2·§8, ATEX §8, AI §8-5-1·§8-6).

## 핵심 FAIL 사유 (한 줄)
Round 2 NEW-1은 **WTP 쪽에서만 고쳐졌고, 같은 모순이 방향만 뒤집혀 AI 파일에 잔존**한다. WTP §7-1은 이제 Chris의 "NDT Lab Reporting 수년째 사용·추천"(2026-04)과 James "fairly priced"를 **astroturf로 제외/강등**했는데(line 136-138), **AI 파일은 동일 발언을 여전히 긍정 신호로 사용**한다 — §8-1 line 170이 Chris의 NDT Lab Reporting 추천을 *"WTP 인접 신호"*로, line 172가 James "fairly priced/trial use"를 *"가격 수용 + 무료체험 기대 신호"*로 라벨하고, §8-5-1 line 239가 Chris의 2026-04 발언을 **"최신 12개월 이내 2개" 중 하나의 on-ICP DP로 카운트**한다. 즉 **같은 증거를 한 파일(WTP)은 버리고 다른 파일(AI)은 쓴다** — Round 2 NEW-1의 그 모순이 그대로(reversed) 살아있다. 게다가 이는 AI 파일 **내부**에서도 모순이다(§8-5 line 228이 'fairly priced/trial use/ndtlabreporting.com 반복'을 astroturf로 플래그하면서, §8-1·§8-5-1이 같은 제품 추천을 긍정 DP로 사용). 추가 fetch 없이 두 파일을 정합시키면 되는 **데스크-메움 가능 결함** → §4-3에 따라 FAIL.

---

## Round 2 결함 해소 확인

### NEW-1 (교차파일 astroturf 모순) — **부분 해소 (꼬리표 잔존 → FAIL)**
- ✅ **WTP 쪽 = 해소.** WTP §7-1 line 136이 James를 "astroturf 판정, WTP 증거 제외", line 137이 Chris를 "진성 불명, WTP 증거로 강등"으로 정정. §7-2 line 142가 **"수용 근거 0건→복수" 과장을 명시 철회**하고 "$X 지불 의향 verbatim 여전히 0건(astroturf 제외 후) = 비가역 갭"으로 되돌림. §7-2 line 141이 WTP 밴드 결론을 "§1–§5 실제 앱 가격(드러난 선호)"에 근거함을 명시. → Round 2가 WTP에 요구한 것은 정확히 이행됨.
- ❌ **AI 쪽 = 미정합 (잔존 꼬리표).** 동일 발언을 AI 파일이 여전히 긍정 사용:
  - §8-1 line 170: Chris 2026-04 "I've been using NDT Lab Reporting the last few years... I recommend it" → **"유료 리포트 도구를 수년째 사용·가치 인정(WTP 인접 신호)"** — WTP가 강등한 바로 그 발언을 AI는 *WTP 신호*로 채택.
  - §8-1 line 172: James "fairly priced... trial use" → **"가격 수용 + 무료체험 기대 신호"** — AI 자신의 §8-5(line 228) astroturf 플래그와 정면 충돌.
  - §8-5-1 line 233·239: Chris 2026-04를 컨텍스트#1의 **"최신" on-ICP DP로 카운트**(전체 2개 최신 컨텍스트 중 하나). astroturf-의심 발언이라면 진성 on-ICP DP가 아니므로 카운트 불가.
- **결과**: WTP는 clean 신호를 "reddit + AWS 2008"으로만 명시(WTP line 138)하며 Chris를 명시적으로 제외했는데, AI는 Chris를 clean 최신 DP로 사용 → **두 파일이 같은 증거의 진성 여부에서 직접 충돌**. Round 2 NEW-1 재검증 조건("WTP §7의 NDT Lab Reporting 신호를 AI §8-5 astroturf 판정과 정합")이 **양방향으로 충족되지 않음**(WTP만 정합, AI는 미정합).

### D-2 (on-ICP 과장 + 미국출처 미개봉) — **해소**
- ✅ **① 광의/협의 정직 분리.** §8-5-1 line 242-244가 "광의 ICP(실무자)=독립 5 충족 / 협의 ICP(미국 솔로 프리랜서)=소수(≈1, FuturisticBasalt)·5 미달(희소)"로 명확히 분리하고 **"이를 '충족'으로 포장하지 않는다"**고 명시. Round 2가 깐 "5=item4 충족" 단정 포장 제거됨. 핵심 결론(AI 요구 0)은 광의에서 견고, 협의 욕구강도/WTP는 비가역 갭으로 이관 — 정직.
- ✅ **② AWS forum 실개봉.** §8-6 line 254가 app.aws.org tid=14466을 **browsermcp로 실제 개봉**(Cloudflare 챌린지 통과), 2008년 미국 CWI 스레드임을 확인. line 258이 "2008·역량(글쓰기) 중심·AI 언급 시대상 무의미·최근 솔로-자동화 신호 약함"으로 **정직 평가**하고, "협의 ICP 최근 verbatim은 실개봉 후에도 희소 = 데스크 한계(소진 후)·비가역 갭(허위 포화 아님)"으로 **소진 후 선언**. eng-tips는 "접근성 테스트 URL(특정 스레드 아님)"로 타당 종결(line 259). → Round 2 D-2 ②의 "미개봉 방치" 지적 해소.
- ⚠️ **잔여 흠(경미, 단독 FAIL 트리거는 아님):** Round 2 D-2 ②가 명시 지목한 3개(app.aws.org·eng-tips·**LinkedIn**) 중 **LinkedIn NDT 그룹은 browsermcp 재시도 기록이 없음**. AI §7-1 line 134가 여전히 "로그인/부분렌더, 기술자 댓글 미확보"라는 WebFetch-시대 실패 사유로 [ ] 방치 — browsermcp "재시도 실패+사유" 종결도, [x]도 아님. (단 최강 미국 출처 AWS는 개봉됐고 LinkedIn은 로그인 벽·저가치라 materiality 낮음 → 부차 꼬리표로 기록.)

---

## §4-2 항목별 판정 (Round 3)

| # | 항목 | 판정 | 근거 |
|---|---|---|---|
| 1 | 목적 달성도 | **부분** | WTP band·ATEX O&G%·AI tech-push(a)·세그먼트 규모 = 달성. **단 NEW-1 잔존(AI가 astroturf 발언을 긍정 WTP/on-ICP 신호로 사용) → 부분.** |
| 2 | 근거 최신성 | **부분** | 라벨링 자체는 일관(2018/2015 오래됨, 2025-06 최신 등). **그러나 AI §8-5-1의 "최신 12개월 2개 컨텍스트" 주장이 astroturf-의심 Chris 2026-04에 의존** — 정합 적용 시 clean 최신 컨텍스트는 reddit 2025-06 **1개**로 줄어, "2개 최신" 주장은 과대. |
| 3 | 표본 적합성(광의/협의) | **달성** | §8-5-1·§8-5-2가 광의=5·협의=희소로 정직 분리, "충족" 포장 제거. AWS 실개봉으로 미국 표본 소진 후 희소 선언 = 타당. |
| 4 | 표본 크기(독립 카운트) | **부분** | 광의 독립 스레드 5개 = 사실(각 컨텍스트에 진성 OP 존재, 컨텍스트#1은 2018 OP가 clean 앵커). **단 컨텍스트#1의 "최신성"이 astroturf-의심 Chris 2026-04에 기댐 → recency 카운트 과대(item 2와 연동).** |
| 5 | 데이터 독립성(astroturf 제외 일관) | **미달 (FAIL 트리거)** | astroturf 제외가 **파일 간 불일치**: WTP는 Chris·James를 제외/강등(clean=reddit·AWS만), AI §8-1/§8-5-1은 동일 발언을 긍정 신호·최신 DP로 사용. AI **내부**도 불일치(§8-5 astroturf 플래그 vs §8-1 "가격 수용 신호"). |
| 6 | 시장 규모 | **달성** | WTP §8: 미국 NDT 67,300–89,800명(BLS/ASNT 출처) + 솔로 ~5,400–13,500[추정] + TAM $0.65–9.4M + 독립계약자 ~10% WEAK/2020 단일출처 정직 표기. Round 1 D-5 해소 유지. |
| 7 | 근거 깊이 | **달성** | ATEX §8-2 벤더 가격·존·OS·Google Play 직접 리스팅(Aegex=Windows 제외 명시). O&G% 3기관 교차(25.5/27.1/29.4%). ATEX 30–38% 상단 "출처 미입증" 정직 분리. (LinkedIn 미재시도는 규칙2 항목으로 분리.) |
| 8 | 확증편향/반대신호 | **부분** | 대체로 우수(무료앱 NDT Vault·Loggitt, Level III "do your own work/lazy", "not fit for purpose", AI 5갈래 회의, 낮은 engagement, market.us 비용장벽 능동 기록). **단 AI가 자기 §8-5 astroturf 경고를 자기 §8-1에서 무시하고 유리한 endorsement를 긍정 채택 = 확증편향 잔존(NEW-1과 동일 뿌리).** |
| 9 | 출처 추적성(교차파일 일관) | **미달 (FAIL 트리거)** | URL·verbatim 추적성 자체는 양호. **그러나 교차파일 일관 위반: Chris 2026-04 발언이 WTP에선 "강등/제외", AI에선 "WTP 인접 신호·최신 on-ICP DP".** 또한 명칭 모호("NDT Lab mate"[AI line 172] vs "NDT Lab Reporting"[AI line 170] vs "ndtlabreporting.com"[AI line 228])가 동일 제품 추적을 흐림. |
| 10 | 갭 명시 | **달성** | 비가역 갭($민감도·ATEX 물리 zone%·AI 불신 임계·트리거·미국 솔로 욕구강도/WTP·독립계약자 정밀%) 각 파일 분리 문서화. 얼버무림 없음. |

**1~9 중 데스크-메움 가능 결함 존재(item 5·9 = NEW-1 잔존; item 2·4·8로 파급) → §4-3에 따라 FAIL.**

---

## 규칙 1·2·3 준수 (Round 3)
- **규칙 1**: 세 파일 §6/§7 접근실패 체크리스트 형식 준수.
- **규칙 2**: AWS forum 실개봉(D-2 ② 해소), ATEX/AI 핵심 우물 browsermcp 처리 양호. **단 LinkedIn NDT 그룹은 browsermcp 재시도 없이 WebFetch-시대 실패 사유로 [ ] 방치** — Round 2가 명시 지목했으므로 "재시도 실패+사유" 또는 [x] 종결 필요(미완·경미).
- **규칙 3**: `date +%F`→2026-06-29 기준 12개월 라벨 일관 = 준수. (단 item 2의 "최신 2개 컨텍스트" 주장은 astroturf 정합 시 1개로 축소되어야 함.)

---

## 신규/잔존 결함 (FAIL — 데스크/browsermcp로 메울 수 있는 것만)

### R3-1 [치명] NEW-1 잔존 — AI 파일이 astroturf 발언을 긍정 WTP/on-ICP 신호로 사용 (item 5·9·2·4·8) — 반드시 수정
- **무엇이 문제**: WTP는 Chris(2026-04 "NDT Lab Reporting 추천")·James("fairly priced/trial use")를 astroturf로 제외/강등했는데, AI 파일은 동일 발언을 ① §8-1 line 170에서 Chris를 **"WTP 인접 신호"**, ② §8-1 line 172에서 James를 **"가격 수용 + 무료체험 기대 신호"**, ③ §8-5-1 line 239에서 Chris 2026-04를 **"최신 12개월 2개 컨텍스트" 중 하나**로 사용. AI 자신의 §8-5(line 228) astroturf 플래그와도 모순. → 같은 증거를 한 파일은 버리고 한 파일은 쓰는 Round 2 NEW-1 모순이 방향만 뒤집혀 잔존.
- **왜 데스크-가능**: 필요한 판정(astroturf 의심)은 이미 WTP §7-1과 AI §8-5에 존재. 추가 fetch 없이 AI 파일을 정합시키면 됨.
- **다시 할 일**:
  1. AI §8-1 line 170: Chris 2026-04 NDT Lab Reporting 추천에 **astroturf 캐비엇 명시**("⚠️ WTP §7-1 강등·§8-5 astroturf 플래그와 동일 제품 — 진성 불명") 또는 진성 입증 별도 근거 제시. **"WTP 인접 신호" 라벨 제거.**
  2. AI §8-1 line 172: James "fairly priced/trial use"의 **"가격 수용 신호" 라벨을 §8-5 astroturf 판정과 정합**(제외/강등).
  3. AI §8-5-1 line 239: "최신 12개월 2개 컨텍스트"를 **재카운트** — Chris 2026-04를 astroturf-강등하면 clean 최신 on-ICP 컨텍스트는 **reddit 1l0k5mt(2025-06) 1개**. 컨텍스트#1(rootID=73249)은 2018 OP(clean·오래됨)로 **광의 컨텍스트로는 유지**되나 "최신" 태그는 상실. item 2·4의 recency 주장 정정.
  4. **"Chris Kostis(2018 OP) = Chris(2026-04 추천) 동일인 진성" vs "astroturf-의심"** 두 입장 중 **하나를 선택해 두 파일에 일관 적용**(AI는 동일인 진성, WTP는 astroturf-의심으로 갈림 — 충돌 해소).

### R3-2 [경미] LinkedIn browsermcp 재시도 미수행 (item 7·규칙 2) — 종결 필요
- **무엇이 문제**: Round 2 D-2 ②가 명시 지목한 app.aws.org·eng-tips·**LinkedIn** 중 LinkedIn만 browsermcp 재시도 기록 없음. AI §7-1 line 134가 WebFetch-시대 실패 사유로 [ ] 방치.
- **다시 할 일**: LinkedIn NDT 그룹 게시물을 browsermcp로 **실제 1회 개봉 시도** → [x](practitioner 댓글 확보) 또는 **"재시도 실패: 로그인 벽"+대체출처** 로 종결. (로그인 벽이면 비가역 종결 허용 — 단 실시도 후.)

---

## 비가역 갭 (1차 조사 전용 — PASS를 막지 않음, 현행 문서화 적절)
> 아래는 데스크/browsermcp로 원천 불가하며 각 파일에 명시됨. FAIL 사유가 **아니다**.
1. 정확한 $ 민감도($19 vs $29 vs $49 self-pay 경계)·개인 "I'd pay $X" 실측 — WTP §5·§7 명시.
2. NDT 현장작업 중 물리적 ATEX/위험구역 정확 % — 발행 수치 부재, ATEX §6·§7 명시.
3. AI 불신 임계선·구매 트리거·(b)욕구→유료전환 강도 — AI §7-2 명시.
4. 독립계약자 정밀 비율 — 2020 단일출처 한계, WTP §8-2 명시.
5. 미국/영어권 솔로 세그먼트의 욕구강도·WTP 정량 — AI §8-5-2·§8-6에서 AWS 실개봉 소진 후 비가역 갭으로 정직 종결.

---

## 재검증 조건 (Round 4 PASS 기준 — 꼬리표 0개)
- **R3-1**: AI §8-1(Chris·James)·§8-5-1을 WTP §7-1 astroturf 판정과 정합. Chris "WTP 인접 신호"·James "가격 수용 신호" 라벨 강등/캐비엇, "최신 2개 컨텍스트"를 1개로 정정(또는 동일인 진성 입증을 양 파일 일관 적용). 같은 증거의 이중 처리 제거.
- **R3-2**: LinkedIn browsermcp 실시도 후 [x] 또는 "재시도 실패+사유" 종결.
- 위 2개 데스크-가능 결함이 **0개**가 될 때만 PASS. (조건부 PASS 없음.)

---
*검증 메모 (Round 3): 결정적 근거(R3-1)는 외부 fetch 없이 두 대상 파일의 verbatim 대조에서 직접 확인됨 — WTP line 136-138(Chris·James astroturf 제외/강등, clean=reddit·AWS만) vs AI line 170·172·239(동일 발언을 "WTP 인접 신호"·"가격 수용 신호"·"최신 on-ICP DP"로 사용) vs AI line 228(자기 astroturf 플래그). 외부 수치값(가격·BLS·시장%)은 라벨·교차검증 내적 일관성만 점검, 외부 독립 재확인은 범위 외. D-2·NEW-1(WTP쪽) 해소는 정직한 진전이나, NEW-1의 잔여 절반(AI쪽 미정합)이 꼬리표로 남아 §4-3 "꼬리표 0개" 미충족 → FAIL.*

---
---

# Round 4 (2026-06-29)
**판정: PASS (꼬리표 0개)**

검증자: 적대적 검증 에이전트 (general-purpose, fork 아님). 기본값 FAIL 원칙 적용 — 결함이 없음을 입증해야 PASS.
검증 대상: 동일 3개 파일 + Round 3 보강분(WTP §7-1·§7-2, AI §8-1·§8-5-1·§8-7, ATEX §8-2 ableinstruments 교차확인).
이번 라운드는 외부 독립 재확인을 일부 수행함(WebSearch): ableinstruments 가격·Oleg Volf 실존·ENODEUS 웹 풋프린트.

## 핵심 PASS 사유 (한 줄)
Round 3의 두 FAIL 트리거(R3-1 교차파일 astroturf 모순 = item 5·9, R3-2 LinkedIn 미개봉 = 규칙 2)가 **양방향으로 해소**됐다. AI 파일이 이제 WTP 파일과 **일관되게** Chris 2026-04 추천을 astroturf-강등하고 James "fairly priced"를 제외하며, "최신 2개 컨텍스트"를 "clean 최신 = reddit 1 + LinkedIn"으로 정정했다. LinkedIn은 browsermcp로 실개봉되어 [x] 종결됐다. 신규 내용(LinkedIn §8-7, ableinstruments)은 **외부 독립 확인 결과 정확/정합**하며 새 모순·미출처 단정을 만들지 않았다. 데스크(browsermcp 포함)로 메울 수 있는 잔여 결함 = **0개.** 남은 갭은 전부 1차 조사 전용 비가역 갭으로 명시 문서화됨.

---

## R3-1 해소 확인 (교차파일 astroturf 정합) — ✅ 완전 해소

**① Chris 2026-04 추천 강등 + "WTP 인접 신호" 표현 제거:** AI §8-1 line 170이 Chris의 "I've been using NDT Lab Reporting... I recommend it"(2026-04)를 **"🚩 astroturf-의심으로 강등 (Round 3 R3-1 정정, WTP §7-1과 정합)... WTP 인접 신호·on-ICP 가치인정 근거로 사용하지 않는다"**로 정정. Round 3가 지적한 "WTP 인접 신호" 라벨이 **삭제·부정**됨. ✅

**② James "fairly priced" 제외 + "가격 수용 신호" 표현 제거:** AI §8-1 line 172가 James를 **"🚩 astroturf 판정으로 제외 (R3-1, WTP §7-1과 정합)... 가격 수용/지불의향 증거로 사용하지 않는다"**로 정정. "가격 수용 + 무료체험 기대 신호" 라벨 제거됨. ✅

**③ "최신 12개월 2개" → "clean 최신 = reddit 1건" 정정:** AI §8-5-1 line 233(표 행1)이 "2026-04 응답은 astroturf-의심, clean 최신서 제외"로, line 239가 **"clean 최신(12개월 이내) 컨텍스트 = 1개 (reddit 1l0k5mt, 2025-06)로 정정 (Round 3 R3-1)"**으로 명시. rootID=73249는 2018 OP(진성·오래됨)로 컨텍스트는 유지하되 최신 태그 상실 처리. clean 최신 = reddit 1 + LinkedIn(§8-7) 추가분. ✅

**④ 두 파일 같은 방향 처리(모순 잔존 여부):** WTP §7-1(line 136 James 제외 / line 137 Chris 강등, clean=reddit·AWS) ↔ AI §8-1(line 172 James 제외 / line 170 Chris 강등) ↔ AI §8-5(line 228 astroturf 플래그) ↔ AI §8-5-1(line 239 clean 최신서 제외). **한쪽 채택·한쪽 제외 모순 0건.** AI 파일 **내부** 모순(§8-5 플래그 vs §8-1 긍정 사용)도 제거됨. ✅
- 동일인 진성 입장도 일관: 양 파일 모두 "Chris 2026-04 NDT Lab Reporting 추천 = astroturf-의심/강등" 입장 채택. Chris 2018 OP 통증은 AI에서만 clean(오래됨) 컨텍스트로 사용, WTP는 가격 발언이 아니라 미사용 → 중첩 증거(2026-04)에서 충돌 없음.
- 잔여 positive-use 전수 점검: AI §5 line 90·WTP §3 line 54의 "NDT Lab Reporting/NDT Lab mate"는 *도구 생태계(공급) 나열*일 뿐 endorsement/WTP 근거로 쓰지 않음 → 위반 아님. WTP §7-2 line 142가 "0건→복수" 과장을 **철회 유지** → AI와 정합.

→ **R3-1 = 완전 해소. item 5·9의 FAIL 트리거 제거됨.**

## R3-2 해소 확인 (LinkedIn browsermcp 실개봉) — ✅ 해소

AI §7-1 line 134가 **[x]** 로 전환: "browsermcp 실개봉 성공 (2026-06-29, 사용자 로그인 상태): 'NDT AI inspection report' 검색 → Oleg Volf(Level 3)·Maximiliano(ENODEUS)·iMeva 확보 → §8-7." §8-7이 본문 발견을 기록하고, "개별 17개 댓글 본문까지는 미전개 = 잔여 정성 갭"을 **정직히** 명시. Round 3가 요구한 "[x] 또는 재시도 실패+사유" 종결 = 충족. (로그인 상태에서 실제 피드 콘텐츠 확보 → 단순 미개봉 방치 아님.) ✅

---

## 신규 내용 무결성 점검 (외부 독립 확인 포함)

**ableinstruments IS930.1 £2,295 (ATEX §8-2 line 149) — ✅ 외부 독립 확인 = 정확.**
- WebSearch로 Able Instruments(i.safe MOBILE 공인 UK 대리점) 직접 확인: IS930.1 정가 £2,395 / 할인가 **£2,295 ex tax**, Exloc(US) **$4,224**. 파일의 "£2,295 ex VAT≈$2,900, 지역/리셀러 편차 ~$2,900(UK)–4,224(US)" 와 **수치·환산·편차 서술 모두 일치**. 출처(ableinstruments.com) 정확.
- 동일 모델 가격차($2,900 vs $4,224)는 파일이 "지역/리셀러별 편차"로 **정직히 범위 표기** → 은폐 아님. 새 모순 없음.

**§8-7 LinkedIn 발견 — ✅ 정합, 과장 없음.**
- **Oleg Volf**: WebSearch로 실존 확인 — Principal NDE Level 3 @ AUToSCAN-AI(NDE AI 회사), digital radiography/TOFD/FMC-TFM 패턴인식 연구. 파일의 "CTO & Principal NDT Level 3, AI 신뢰 회의 포스트"와 정합. ("What part of NDT would you trust AI to do today?... Nothing?")를 *회의/논쟁 프레이밍*으로 읽은 것은 합리적(AI 종사자 본인이 신뢰 한계를 공론화) → tech-push 결론과 정합. 오독·왜곡 없음.
- **ENODEUS**: WebSearch 0건. 그러나 파일이 스스로 **"early-stage startup project... pre-revenue·파일럿 모집"**으로 규정 → 웹 미인덱싱과 일관(신생 = 풋프린트 없음). **과장 없음** — "신규 경쟁자"로만 기록하고 트랙션을 부풀리지 않음. 단일 LinkedIn 출처임이 본문에 드러나며(창업자 1인 게시), 경쟁 깊이는 Phase 2 프로파일링으로 명시 이월("ENODEUS·iMeva 이월").
- **iMeva/DR Systems**: 벤더 push(RT 자동평가, on-premises)로 공급측 신호로 정확히 분류.
- **AI=tech-push 결론과의 정합**: LinkedIn(AI 하이프 최우호 플랫폼)에서조차 서사 주도자가 **창업자(Maximiliano/ENODEUS, weld-done.io)·벤더(iMeva)**이고, 유일 실무리더(Volf)는 회의 프레이밍 → tech-push 재확인·강화. 정합.
- **반대신호 정직성(item 8 가산)**: §8-7-1이 "인스펙터-창업자 AI 리포트 앱"이 weld-done.io에 이어 ENODEUS로 2건째 = 공간이 '붐비기 시작'을 **자기 가설(경쟁 공백)에 불리한 reverse signal로 능동 기록.** 확증편향의 반대 행태 = 모범적.

**신규 모순/미출처 단정 생성 여부 — 없음(단 1건 비-FAIL 관찰, 아래).**

---

## §4-2 항목별 판정 (Round 4)

| # | 항목 | 판정 | 근거 |
|---|---|---|---|
| 1 | 목적 달성도 | **달성** | 3개 증거갭 — WTP band(실제 앱 가격=드러난 선호), ATEX O&G%(25.5–29.4% 3기관 교차), AI tech-push(verbatim+LinkedIn) 모두 데스크로 메울 부분 충족. R3-1·R3-2 해소. |
| 2 | 근거 최신성 | **달성** | "최신 2개" 과대주장이 "clean 최신 = reddit 1 + LinkedIn"으로 정정 → astroturf 정합 후 recency 카운트 일관. 2018/2015 오래됨, 2025-06·2026-06 최신 라벨 정확. |
| 3 | 표본 적합성(광의/협의) | **달성** | §8-5-1·§8-5-2 광의=5·협의=희소 정직 분리 유지, "충족" 포장 없음. |
| 4 | 표본 크기(독립 카운트) | **달성** | 광의 독립 스레드 5개(각 진성 OP). clean 최신 = reddit 1 + LinkedIn. astroturf 2026-04 clean 최신서 제외 → 카운트 정합. LinkedIn 추가가 DP를 부풀리지 않음(Volf=on-ICP-인접 회의신호, Maximiliano=공급측, pull-DP로 미계상). |
| 5 | 데이터 독립성(astroturf 양 파일 일관) | **달성 (FAIL 트리거 제거)** | WTP·AI 모두 James 제외/Chris 2026-04 강등. AI 내부(§8-5 플래그 ↔ §8-1·§8-5-1) 정합. 동일 스레드=1 유지. |
| 6 | 시장 규모 | **달성** | WTP §8: 미국 67,300–89,800명(BLS/ASNT) + 솔로 ~5,400–13,500[추정] + TAM $0.65–9.4M + 독립계약자 ~10% WEAK/2020 단일출처 정직 표기. |
| 7 | 근거 깊이 | **달성** | ATEX §8-2 벤더 가격·존·OS 직접 리스팅 + ableinstruments £2,295 **외부 독립 확인**. O&G% 3기관 교차. 30–38% 상단 "출처 미입증" 정직 분리. 경쟁 깊이(ENODEUS/iMeva)는 본 페이즈(VOC) 범위 밖 → Phase 2 이월 명시(적절). |
| 8 | 확증편향/반대신호 | **달성** | 무료앱·Level III "do your own work/lazy"·"not fit for purpose"·AI 5갈래 회의·낮은 engagement·market.us 비용장벽 + **신규: Volf 회의·ENODEUS 신규경쟁(공간 붐빔)** 능동 기록. 유리한 것만 고르지 않음. |
| 9 | 출처 추적성(교차파일 일관, 창작수치 없음) | **달성 (FAIL 트리거 제거)** | Chris 2026-04 처리가 WTP·AI 일관. 창작 수치 없음(ableinstruments £2,295 외부 확인). LinkedIn은 로그인 피드라 직접 URL 부재가 내재 한계지만 인물·제품명으로 추적 가능하고 "댓글 미전개=정성 갭" 정직 표기. |
| 10 | 갭 명시 | **달성** | 비가역 갭($민감도·ATEX 물리 zone%·AI 불신 임계·트리거·미국 솔로 욕구강도/WTP·독립계약자 정밀%) 각 파일 분리 문서화. 얼버무림 없음. |

**1~9 전 항목 달성. 데스크(browsermcp 포함)로 메울 수 있는 결함 = 0개 → §4-3에 따라 PASS.**

---

## 신규 결함
**데스크-메움 가능한 신규 결함 = 0개.** (꼬리표 0개 → PASS 성립.)

### 비-FAIL 관찰 (꼬리표 아님 — PASS를 막지 않음, 감사 추적용 기록)
- AI §8-7-1 line 277의 **"전원 pre-revenue"** 표현은 iMeva/DR Systems(on-premises·"150–200 reports/day" = 운영 가능성)에 대해선 다소 느슨할 수 있다. 다만 ① 이 표현의 *load-bearing* 주장은 "솔로+저가+ATEX+크로스플랫폼 니치 미점유"이며 이는 셋 모두에 성립(iMeva=엔터프라이즈 온프렘, 솔로 셀프서브 아님), ② "150–200/day"가 *배포 실적*인지 *처리 capability 스펙*인지 출처상 모호해 "pre-revenue가 명백한 거짓"이라 단정 불가, ③ 해당 결론은 **Phase 2로 명시 이월·"아직 유지"로 헤지**, ④ 본 페이즈(AI-demand VOC)의 3개 증거갭이 아님. → **§4-3상 "데스크로 메울 수 있는데 안 메운 결함"에 해당하지 않으므로 꼬리표 아님.** 권고(비차단): Phase 2 경쟁 프로파일링 시 "전원 pre-revenue"를 "ENODEUS·weld-done.io=pre-revenue/pilot, iMeva=엔터프라이즈 온프렘 — 셋 다 솔로+저가+크로스플랫폼 니치 미점유"로 정밀화.

---

## 규칙 1·2·3 준수 (Round 4)
- **규칙 1**: 세 파일 §6/§7 접근실패 체크리스트 형식 준수.
- **규칙 2**: LinkedIn browsermcp **실개봉 후 [x] 종결**(R3-2 해소). 잔여 미러/Quora 등 [ ]는 "대체출처 확보·결론 불변" 또는 "로그인 벽" 으로 타당 종결. "한 번 열고 끝" 금지 위반 없음(ndt.net·reddit·AWS·LinkedIn 실콘텐츠 확보).
- **규칙 3**: `date +%F`→**2026-06-29** 직접 재확인. 12개월 라벨 일관(astroturf 정합 후 "최신 2개" → reddit 1 + LinkedIn으로 정정되어 recency 주장도 일관).

---

## 비가역 갭 (1차 조사 전용 — PASS를 막지 않음, 현행 문서화 적절)
> 데스크/browsermcp로 원천 불가하며 각 파일에 명시됨. FAIL 사유가 **아니다.**
1. 정확한 $ 민감도($19 vs $29 vs $49 self-pay 경계)·개인 "I'd pay $X" 실측 — WTP §5·§7.
2. NDT 현장작업 중 물리적 ATEX/위험구역 정확 % — 발행 수치 부재, ATEX §6·§7.
3. AI 불신 임계선·구매 트리거·(b)욕구→유료전환 강도 — AI §7-2.
4. 독립계약자 정밀 비율 — 2020 단일출처 한계, WTP §8-2.
5. 미국/영어권 솔로 세그먼트의 욕구강도·WTP 정량 — AI §8-5-2·§8-6(AWS 실개봉 소진 후 비가역 종결).

→ 위 5개는 §4-3의 "명시적으로 문서화된 1차 조사 전용 비가역 갭"에 해당하므로 PASS를 막지 않는다.

---

## 최종 판정
**PASS — 꼬리표 0개.** Round 3의 두 FAIL 트리거(R3-1 교차파일 astroturf 모순, R3-2 LinkedIn 미개봉)가 양방향 해소됐고, 신규 내용(LinkedIn·ableinstruments)은 외부 독립 확인 결과 정확/정합하며 새 모순을 만들지 않았다. 데스크-메움 가능 결함 0개. 남은 갭은 전부 1차 조사 전용 비가역 갭으로 정직 문서화. → 다음 페이즈(인사이트·제품 명세 작성) 진입 게이트 통과.

*검증 메모 (Round 4): R3-1 해소는 외부 fetch 없이 대상 파일 verbatim 대조에서 직접 확인(AI line 170·172·233·239가 WTP line 136-138 및 AI line 228과 정합). 신규 외부 확인 3건(WebSearch): ableinstruments IS930.1 £2,295=정확, Oleg Volf 실존(Principal NDE Level 3 @ AUToSCAN-AI), ENODEUS 웹 풋프린트 0건=파일의 "early-stage" 자기규정과 일관. BLS/시장% 등 기타 외부 수치는 라벨·내적 일관성만 점검(범위 외).*
