# AI/자동화 수요 VOC 스윕 — NDT 기술자가 실제로 AI를 원하는가?
**조사일**: 2026-06-29
**방법**: 타깃 VOC 마이닝 (데스크 리서치, WebSearch + WebFetch only, NO browsermcp)
**반편향 원칙**: 기본 가정 = "AI 수요 없음". 부재도 증거로 보고.
**오늘 날짜 확인**: `date +%F` → 2026-06-29 (Rule 3)

---

## 0. 한 줄 판정 (먼저 읽을 것)

**AI는 pull-demand가 아니라 tech-push다.** 접근 가능한 모든 1차/2차 자료에서, 실제 NDT 기술자가 "AI"·"음성입력"·"자동완성"을 **이름으로 지목해 원한다는 발언은 0건**이다(카테고리 a = 0). 기술자가 표출하는 욕구는 전부 **결과(outcome)** — "리포트를 다시 타이핑하기 싫다 / 더 빨랐으면 / 자동으로 채워졌으면" — 형태였다(카테고리 b). 단, 이 카테고리 b조차 **본문을 직접 읽어 verbatim으로 확인한 on-ICP DP는 0건**이며(주요 watering hole 전부 차단), 방향성 증거(ndt.net 포럼 스니펫 + 업계 협회 글 + 벤더 메시징)로만 확인된다. 이 차단으로 인한 커버리지 갭은 아래 §7에 전부 명시한다.

> **명세 함의 미리보기:** 두 선두 벤더(weld-done.io, FloodlightSoft)가 이미 그렇게 한다 — 헤드라인은 "AI"가 아니라 **결과**("Instant Reporting. Zero Errors.", "24 Hours Saved Per Inspector/Month"). AI는 숨은 재료로만 쓰고, 절대 헤드라인으로 팔지 않는다. on-device AI도 동일하게 "수단"으로 포지셔닝해야 한다.

---

## 1. (a) 명시적 AI/자동화 요구 발언 (있으면 verbatim + 출처)

**독립 DP 수: 0개 (검증/본문확인 기준). 스니펫 수준에서도 0개.**

- 접근 가능한 어떤 자료에서도 실제 현장 NDT 기술자가 "AI를 도입해 달라", "음성으로 받아써 줬으면", "auto-fill 해줬으면" 처럼 **AI/음성/자동완성을 기능 이름으로 지목해 요구한** 1인칭·자발적 발언을 찾지 못했다.
- "AI in NDT" 담론은 **전적으로 벤더·연구자·협회 발(發)**이다(§5 참조). 기술자가 AI를 끌어당기는(pull) 발언이 아니라, 공급자가 AI를 밀어넣는(push) 콘텐츠다.
- 차단된 ndt.net 포럼 스레드(아래 b)의 스니펫에서조차 기술자가 원한 것은 "웹 폼처럼 채우고 PDF로 내보내기"였지 "AI"가 아니었다.

**결론: 카테고리 (a) = 부재 확인.** (이것이 본 조사의 핵심 발견이자, 사전 리서치의 "AI 요구 0건"을 독립적으로 재확인.)

---

## 2. (b) 결과(outcome) 욕구 발언 — "재타이핑 싫다/빨랐으면" (AI 요구 아님)

**본문확인 on-ICP 독립 DP 수: 0개 (verbatim 확인 불가 — 출처 차단).**
**방향성 증거(스니펫/협회 voice): 다수 — 단, §4-2 item 5 기준 독립 on-ICP DP로 카운트 불가.**

이 카테고리의 욕구는 **실재한다**. 그러나 verbatim 1인칭 on-ICP 발언의 본문을 직접 읽지 못했다(reddit·ndt.net 포럼·Quora 전부 차단). 확보한 증거는 검색엔진 요약(패러프레이즈)과 협회/벤더의 2차 voice뿐이라, "제목+추정"을 DP로 치지 않는다는 규칙(EVIDENCE≠TITLE)에 따라 **검증 DP로 카운트하지 않는다**. 방향성 증거는 다음과 같다:

- **ndt.net 포럼 "NDT reporting software" (rootID=73249) — 본문 403 차단, 검색요약만 확보 (날짜미상)**
  검색요약 내용(패러프레이즈, verbatim 아님): OP는 VT/MT/PT/RT/ET/UT 리포트를 자작 Excel로 만드는데 "전문 리포트 1건에 몇 시간 걸린다"며 "작업을 자동화할 소프트웨어를 원한다 — method별 리포트를 웹 폼처럼 채워 PDF로 export". 한 답변자는 "field technicians no longer want to do any manual reports"라고 특성화.
  → 욕구의 정체 = **결과(자동 채움/재타이핑 제거/PDF 출력)**, AI/음성 아님. **본문 미열람 → DP 카운트 불가, §7 체크리스트 등록.**

- **ndt.net 포럼 "Program for making reports?" (msgID=61178) / "NDT software" (rootID=87714) — 본문 403 차단 (rootID=87714는 2024-03-10, 오래됨)**
  검색요약: 신규 NDT 업체가 "리포트 만드는 최선의 프로그램/방법"을 질문; 답변들은 Excel 데이터 컨테이너 비추천, 태블릿/폰 앱으로 현장 디지털 캡처 후 Word/Excel/PDF로 export 권고. → 역시 **결과 지향(현장 캡처→재입력 없이 리포트화)**, AI 언급 없음. **본문 미열람.**

- **ASNT "Nondestructive Testing Report Writing: Back to Basics" — Jerry Fulin, 2022-04-11 (출처 본문 확인, 단 ❌오래됨, 협회 voice)**
  > "Copying a report does save time, but the problem is that often many of the entries that must be changed are missed"
  > "A report that needs a correction means the technician is not competent in reporting their workmanship."
  검색요약(다른 페이지)에서 동일 글 인용: "...an inordinate amount of time expended on what at times appears to be an endless cycle of procedure compilation, submission, review, rejection, correction..."
  → 리포트 작성이 **시간 잡아먹는 고통**임은 업계가 공식 인정. 그러나 처방은 **"커뮤니티 칼리지 글쓰기/컴퓨터 강좌 수강"** 즉 *교육*이지 자동화/AI가 아니다. 협회 1인칭이 아니라 협회 voice이며 12개월 초과(오래됨). **on-ICP 자발적 발언 아님.**

**정직한 평가:** (b) 결과 욕구는 분명히 존재하고, "재타이핑/야간 리포트 작성"이라는 통증은 벤더 카피(§5)와 ndt.net 스니펫에서 반복적으로 메아리친다. 하지만 **§4-2 item 4의 "세그먼트당 독립 on-ICP DP 5개 이상" 기준을 본 데스크 패스에서 충족하지 못했다** — verbatim 본문 0건. 강도 추정은 가능하나(중간~높음), 정량화는 1차 조사 또는 차단 해제(browsermcp) 필요.

---

## 3. (c) 무관심/현상 수용 신호

**본문확인 1인칭 on-ICP DP: 0개.**

- 명시적 "현상 수용" 1인칭 발언도 차단으로 본문 확보 실패.
- 간접 신호: ASNT 2022 글이 리포트 작성을 "자동화로 없앨 대상"이 아니라 "기술자가 더 잘 익혀야 할 역량(글쓰기 교육)"으로 프레이밍 → 업계 주류 멘탈모델이 *현상 수용 + 사람 교육* 쪽에 가깝다는 약한 신호. (협회 voice, 오래됨)
- BINDT 협회가 기술자 대상으로 쓴 AI 글 2건 모두 **댓글 0개**(§5) → 기술자 측의 **무관심/무반응**이 직접적으로 관측됨. 이는 "AI를 적극 원함"의 반대 신호로, (c)에 가까운 정황.

---

## 4. AI에 대한 회의/반대 신호 (안전 크리티컬 검사 + AI 불신 등)

회의/저항은 **실재하나, 대부분 연구자·기사·협회 발(發)**이며 차단되지 않은 기술자 1인칭 게시글로는 확보하지 못했다(reddit/포럼 차단). 확보된 회의 신호:

- **검증 불가능성/블랙박스 불신**: "Black-box models that produce results without explanation are difficult to trust and harder to validate against industry codes." / "Inspectors and quality engineers need to understand why an AI system flagged a particular region." (다수 업계 기사, 2025–2026, 최신) — 안전 크리티컬·코드 검증 맥락의 신뢰 장벽.
- **데이터 희소/일반화 실패**: SmartDATA Lab "Why AI Struggles to Crack the Code of NDT"(2025-06, 최신) — 본문은 SSL 인증서 오류로 차단(§7), 검색요약: "scarcity, diversity, mismatch — three interlocking problems keep inspection ML stuck in second gear"; "When AI tools are applied to ultrasonic signals or thermographic images... results are inconsistent at best."
- **규제기관의 회의**: "Regulatory bodies... remain highly skeptical of algorithms trained on simulated defects, forcing buyers into lengthy, expensive internal data collection phases." (FMI 시장보고서 요약, 최신)
- **거짓호출(false call) 우려**: "There are NDT inspectors concerned about making false calls, particularly among those with insufficient experience." (검색요약, 출처 academic/aerospace weld DR 논문, 최신)
- **일자리 대체 우려 → 협회의 진화(鎭火) 서사**: ASNT/BINDT/벤더 모두 "AI는 대체가 아니라 보조(augment, not replace)"를 반복 — 이는 *기술자 측 불안이 실재함*을 방증(반대신호를 협회가 의식적으로 달래는 중).
- **벤더 본인의 인정**: NDE 4.0 팟캐스트 게스트 Dave Seto(UTEX, 벤더): 대량 스캔 데이터 인간 분석에 대해 "you're putting a lot of faith in people" — 자동화 필요를 주장하나, 이는 **벤더의 통증 단언**이지 기술자 pull이 아님.

**요지:** 회의 신호는 (i) 안전·코드 검증 불가, (ii) 블랙박스 불신, (iii) 거짓호출, (iv) 데이터 희소, (v) 일자리 불안 — 다섯 갈래로 실재한다. 다만 1인칭 기술자 발언 본문은 차단으로 확보 못 함(§7).

---

## 5. 업계 receptivity (NDE 4.0 담론, weld-done.io 반응)

**핵심 관찰: "AI in NDT" 담론은 압도적으로 공급자(벤더·연구자·협회) 주도 = 전형적 tech-push. 기술자 engagement는 놀랍도록 낮다.**

- **BINDT "AI and the NDT technician" (Practitioner Committee 글) — 댓글 0개** (본문 확인). "This forum post has no comments, be the first to leave a comment."
- **BINDT "Letter from America: Artificial intelligence in NDT" (Peter Rosiepen/DIMATE) — 댓글 0개** (본문 확인). 저자는 "initially skeptical about AI" → "I am now ready to absorb the benefits" 라는 *회의→전향* 아크. 단 저자는 업계 인물이지 현장 기술자 아님.
  → 협회가 기술자 대상으로 AI 글을 2건 띄웠는데 **practitioner 반응 0** = receptivity가 아니라 무관심/무반응의 직접 증거.
- **FloodlightSoft "NDE 4.0 Podcast"** — 게스트 전원이 벤더/사상가(Dave Seto/UTEX, Nandu Vellal/nAurava, Lennart Schulenburg 등). 진행자 Nasrin Azari = FloodlightSoft 대표 겸 ASNT NDE 4.0 위원. **현장 기술자가 "이거 빨리 만들어 달라"고 끌어당기는 발언은 transcript에 0건.** 게스트가 산업 통증을 단언할 뿐.
- **벤더 메시징 = 결과(outcome) 우선, AI는 숨김 (강한 명세 시그널):**
  - **weld-done.io** 헤드라인: **"Instant Reporting. Zero Errors."** / "Stop typing reports at night." / "Stop wasting hours on paperwork." 미션: **"We didn't just build an app; we fixed a broken workflow."** AI는 "AI Chatbot / AI cross-checks ISO & ASME" 처럼 *보조 기능*으로만 등장, 헤드라인 아님. **고객 testimonial 0개** (Nordic NDT 파일럿 수치만, 인용문 없음).
  - **FloodlightSoft** 헤드라인: "A Platform to run your NDT Business Smarter" / **"24 Hours Saved Per Inspector/Month"**. 홈페이지에 AI 언급 0. 유일한 testimonial은 **기술자가 아니라 Controller(관리자)** Beth A. Wixom: "Reporting has improved significantly. We can now search, filter, and export our data..."
  - → 두 벤더 모두 **AI를 사지 않고 "재타이핑 제거/시간 절약"이라는 결과를 판다.** 그리고 둘 다 "기술자가 요구해서"가 아니라 "우리가 망가진 워크플로를 고쳤다"는 *벤더 주도* 포지셔닝.
- **존재하는 도구 생태계**: InspectO(AI 기능 표방), KOROK(스텝바이스텝 자동 리포트), NDT Lab Reporting, Agile NDT, intelliSPEC, NDT Work Log 앱 등 다수 → *공급은 풍부*. 공급 풍부 + 기술자 pull 부재 = 전형적 push 시장.

**receptivity 종합:** 업계 상층(협회·벤더·연구자)은 AI에 적극적(push). 현장 기술자 층은 **무관심하거나(댓글 0) 회의적(§4)**. 수용 곡선상 NDT는 AI에 대해 early/얼리-late 사이의 보수적 위치 — "느린 채택"이 반복 관측됨.

---

## 6. 결론 — 정직한 판정

### 6-1. 카테고리별 독립 on-ICP DP 카운트 (본문확인 기준)
| 카테고리 | 검증 DP | 스니펫/2차 방향성 증거 |
|---|---|---|
| (a) 명시적 AI/음성/auto-fill 요구 | **0** | **0** (기술자가 AI를 이름으로 원한 사례 자체가 없음) |
| (b) 결과(재타이핑/속도) 욕구 | **0** (본문 차단) | 다수 (ndt.net 스니펫 ×3 스레드, ASNT 글, 벤더 카피) — but item-4 "독립 5개" 미충족 |
| (c) 무관심/현상수용 | **0** (본문 차단) | BINDT 댓글 0 + ASNT 교육 프레이밍 (약한 신호) |

### 6-2. 판정
- **명시적 AI 수요: 없음 (부재 확인).** 사전 리서치의 "AI 요구 0건"을 독립 재확인. AI는 **공급자가 원하는 tech-push**이지 고객이 끌어당기는 pull이 아니다.
- **(b) outcome 욕구: 실재하며 중간~높은 강도로 추정**되나, 본 데스크 패스에서 **verbatim on-ICP 본문 5건 기준을 채우지 못함**(주요 출처 전부 차단). 강도의 정량 확정은 미해결 갭.
- **회의/반대신호: 실재**(블랙박스·코드검증·false call·데이터희소·일자리불안). AI를 "정확도 향상" 명목으로 안전검사 판정에 끼워팔면 **불신 역풍** 위험.

### 6-3. 명세(spec)에 주는 함의 — AI를 무엇으로 팔 것인가
1. **AI를 "원하는 기능"으로 팔지 마라. "결과를 내는 수단"으로 숨겨라.** 고객은 AI를 요구한 적이 없고, 일부는 AI를 불신한다. 헤드라인은 weld-done.io/FloodlightSoft처럼 **"현장에서 즉시 리포트 / 야간 재타이핑 제거 / 인스펙터당 월 N시간 절약 / 탭하면 PDF"** 같은 결과여야 한다.
2. **on-device AI = 차별화 *재료*이지 *가치제안*이 아니다.** "on-device"는 (현장 오프라인·데이터 프라이버시·코드 자동 크로스체크) 같은 *결과*로 번역해 말해야 pull과 연결된다.
3. **안전 크리티컬 판정에는 AI를 "판정자"로 내세우지 마라.** false-call/블랙박스 불신 때문에 역효과. "인스펙터가 최종 서명, AI는 받아쓰기·계산·코드 대조 보조"라는 human-in-the-loop 프레이밍이 회의신호를 우회한다.
4. **진짜 검증해야 할 가설은 (b)의 강도/지불의사**다. "재타이핑이 싫다"는 욕구가 *유료 전환*까지 갈 만큼 강한지는 데스크로 확인 불가 → 1차 조사 필수(§7 비가역 갭).

---

## 7. 접근 실패 체크리스트 (규칙 1) + 미해결 갭

### 7-1. 차단된 출처 (browsermcp 금지로 본 세션 재조사 불가 — Rule 2 보류)
- [x] reddit.com r/NDT — 현장 기술자 1차 VOC 핵심 우물 — **browsermcp 재조사 성공 (2026-06-29)**: r/NDT "Better way to write reports?" (2025-06, 최신) 본문+댓글 verbatim 확보 → §8 참조. (WebSearch/WebFetch는 reddit 차단했으나 browsermcp old.reddit.com으로 우회 성공)
- [ ] reddit 미러 전부 (redlib.catsarch.com, redlib.perennialte.ch, safereddit.com→catsarch, teddit.net, libreddit.privacydev.net) — reddit 우회 시도 — 403/502/redirect-to-blocked — 2026-06-29
- [x] ndt.net/forum/thread.php?rootID=73249 "NDT reporting software" — 기술자의 리포트 자동화 요구 verbatim 본문 — **browsermcp 재조사 성공 (2026-06-29)**: Chris Kostis(2018)+Chris(2026-04 최신)+James verbatim 확보 → §8 참조
- [ ] ndt.net/forum/thread.php?msgID=61178 "Program for making reports?" — 동상 — HTTP 403 — 2026-06-29
- [x] ndt.net/forum/thread.php?rootID=87714 "NDT software" (2024-03) — 동상 — **browsermcp 재조사 성공 (2026-06-29)**: Simon(OP, 2024-03) + Dave Seto verbatim 확보 → §8 참조
- [ ] ndt.net/forum/thread.php?msgID=58020 "NDT reports templates" — 리포트 작성 통증 — HTTP 403 — 2026-06-29
- [ ] quora.com/What-is-the-future-as-an-NDT-inspector — 기술자 1인칭 AI/리포트 견해 — HTTP 403 — 2026-06-29
- [x] app.aws.org/forum/topic_show.pl?tid=14466 "Inspection Report" — 용접검사관 리포트 통증 — **browsermcp 개봉 성공 (2026-06-29, Cloudflare 챌린지 대기 후 통과)**: 2008년 미국 CWI 스레드 → §8-6. (Word·클라이언트별 양식 재확인, 최근 솔로 신호 약함)
- [x] eng-tips.com/threads/...306497 — 포럼 접근성 테스트 — **종결**: 특정 리포트-통증 스레드가 아닌 접근성 테스트 URL이었음. 실질 미국 출처는 AWS 포럼 개봉으로 대체 종결 → §8-6.
- [ ] inspectioneering.com/blog/2023-05-15/10583 (AI in NDT) & 2023-08-21/10704 (Digitizing NDT) — 자동화 동인 주체(기술자 vs 관리자) — HTTP 403 — 2026-06-29
- [ ] smartdata.ece.ufl.edu/.../why-ai-struggles-to-crack-the-code-of-ndt — AI 한계 반대신호 본문 — SSL "unable to verify the first certificate" — 2026-06-29
- [ ] source.asnt.org/.../ai-chatbots-with-work-in-ndt — practitioner의 AI 챗봇 사용 견해 — 본문 미렌더(제목만 반환) — 2026-06-29
- [ ] willrobotstakemyjob.com/non-destructive-testing-specialists — NDT 자동화 확률(검색요약상 ~35%) + 코멘트 — HTTP 403 — 2026-06-29
- [x] linkedin.com — practitioner의 AI/리포트 견해 — **browsermcp 실개봉 성공 (2026-06-29, 사용자 로그인 상태)**: "NDT AI inspection report" 검색 → Oleg Volf(Level 3) AI 신뢰 회의 포스트 + Maximiliano(ENODEUS 창업) + iMeva 벤더 확보 → §8-7. (개별 17개 댓글 본문까지는 미전개 = 잔여 정성 갭, 단 포스트 본문으로 tech-push 결론 강화 충분)

**Rule 2 메모:** CLAUDE.md §2는 막힌 목록을 browsermcp로 순차 재조사하라고 규정하나, **본 과업은 명시적으로 "NO browsermcp"** 제약을 받았다. 따라서 위 체크리스트는 *해소되지 않은 상태로* 인계한다. 사용자가 browsermcp 사용을 허용하면, reddit r/NDT 및 ndt.net 포럼 스레드(rootID=73249/87714, msgID=61178/58020)를 최우선으로 실제 브라우저로 열어 (b)·(c)·회의신호의 verbatim on-ICP 본문을 확보해야 §4-2 item 4(독립 5DP)를 충족할 수 있다.

### 7-2. 1차 조사로만 메울 수 있는 비가역 갭 (데스크 불가)
1. **(b) outcome 욕구의 강도/빈도 정량화** — 차단 우물 본문 확보 후에도, "재타이핑 싫다"가 *지불의사*로 이어지는지는 인터뷰/WTP 실측 필요.
2. **솔로/현장 기술자 세그먼트의 진짜 트리거** — 무엇이 리포트 도구 구매를 촉발하는가(밤샘 리포트? 클라이언트 납기 압박? 감사?) — 데스크 불가.
3. **AI 불신의 실제 임계** — "AI가 받아쓰기/계산만 하면 OK, 판정에 손대면 거부"의 경계선 — 현장 인터뷰 필요.

---

## 부록 — 접근 성공 출처 인덱스 (본문 확인분)
| # | 출처 | 유형 | 날짜 | 본문확인 | 핵심 |
|---|---|---|---|---|---|
| A1 | BINDT "AI and the NDT technician" | 협회 글 | 날짜미상 | ✅ | 댓글 0 |
| A2 | BINDT "Letter from America: AI in NDT" (Rosiepen) | 협회 글 | 날짜미상 | ✅ | 댓글 0; 저자 회의→전향 |
| A3 | ASNT "Report Writing: Back to Basics" (J. Fulin) | 협회 글 | 2022-04-11 ❌오래됨 | ✅ | 리포트 통증 인정, 처방=교육 |
| A4 | FloodlightSoft NDE 4.0 팟캐스트 (Dave Seto/UTEX) | 벤더 팟캐스트 | ep9, 날짜미상 | ✅ | 기술자 pull 0, 벤더 통증단언 |
| A5 | weld-done.io 홈 | 벤더 | 2026-06 최신 | ✅ | "Instant Reporting. Zero Errors.", AI는 보조기능 |
| A6 | FloodlightSoft 홈 | 벤더 | 2026-06 최신 | ✅ | "24h saved/inspector/mo", AI 언급0, testimonial=관리자 |
| A7 | TIV Thailand LinkedIn | 벤더 | 2025, 최신 | ⚠️부분 | "AI a tool not replacement", practitioner 댓글 미확보 |
| A8 | ndtgroup.co.uk "embracing AI" | 업체 | 날짜미상 | ✅ | 회사 voice, practitioner 0 |

---

## 8. Rule 2 — browsermcp 재조사 결과 (2026-06-29) 🟢 차단 우물 본문 확보

사용자가 browsermcp를 연결하여, §7-1에서 차단됐던 핵심 우물을 실제 브라우저로 열어 **verbatim on-ICP 본문을 확보**했다. 이로써 §2(결과 욕구)의 "verbatim 0건" 한계가 해소된다. (독립 컨텍스트 정확 카운트와 §4-2 item 4 충족 여부의 광의/협의 구분은 §8-2·§8-5-1 참조 — 최초 "독립 5 DP 충족" 단정은 §8-5-1에서 정정됨.)

### 8-1. 확보한 verbatim 발언 (실제 NDT 기술자)

**[출처 A] ndt.net "NDT reporting software" (rootID=73249)**
- **Chris Kostis** (그리스, NDT 기술자), 2018-11-05 *(ndt.net, 오래됨)*:
  > "I make reports for VT, MT, PT, RT, ET and UT very often and I use custom-made Excel file. It does take a few hours to generate a professional report and I would like to know if there is any software to automate my work. Mainly I would like to have **specific method reports and fill the report like a web form and then export it to PDF**."
  → 결과 욕구(메소드별 양식·웹폼 입력·PDF 출력·자동화). **"AI" 언급 0.**
- **Chris** (동일인), **2026-04-29** *(ndt.net, 최신)*:
  > "I've been using NDT Lab Reporting the last few years... built-in templates for each inspection method... The PDFs are highly customized. I recommend it."
  → 🚩 **astroturf-의심으로 강등 (Round 3 R3-1 정정, WTP §7-1과 정합):** 이 발언은 `ndtlabreporting.com`(= §8-5 astroturf 패턴의 그 제품)을 추천하므로 **진성 불명. WTP 인접 신호·on-ICP 가치인정 근거로 사용하지 않는다.** (메소드별 템플릿·커스텀 PDF가 "원하는 결과"라는 점은 다른 깨끗한 출처 B로도 확인되므로 결론에 영향 없음.)
- **James** (키프로스), 2018-11-11 *(ndt.net, 오래됨)*: > "The packages are **fairly priced**... They also have **trial use**." → 🚩 **astroturf 판정으로 제외 (R3-1, WTP §7-1과 정합):** 동일 `ndtlabreporting.com` 반복 홍보 문구 → **가격 수용/지불의향 증거로 사용하지 않는다.**

**[출처 B] Reddit r/NDT "Better way to write reports?" (1l0k5mt)**
- **FuturisticBasalt** (RT 검사관), **2025-06-01** *(reddit, 최신)*:
  > "We're currently writing examination reports in word, but **that takes quite some time** — does anybody use a application for that? Ideally the **RT inspector can write the report on his tablet right in front of the film viewer, sign them and send them for cross check.** I tried PDF forms but they're **not dynamic enough**... Checked out some apps like **Kizeo and Lumiforms but they're meh**"
  → 결과 욕구(태블릿 현장입력·동적양식·전자서명·교차검토 송부). 범용 폼앱은 부적합. **"AI" 언급 0.**
- **SneerfulToaster** (NDT 공급자), 2025-06 *(reddit, 최신)*:
  > "Word and excel are more flexible, but **slow**... every client has different requirements, specific additions... based on item and procedure **90% of the variables could be pre-filled**, leaving basically only the serial no, equipment ID, date, comment fields and conclusion to the operator. **Saving quite a bit of time.**"
  → 양식 클라이언트별 상이(고통 확인) + 반복필드 사전채움 자동화 욕구. **"AI" 언급 0.**

**[출처 C] ndt.net "NDT software" (rootID=87714)**
- **Simon** (NDT 조직, 3개 지점), 2024-03-10 *(ndt.net, 오래됨/경계)*:
  > "we have problems with using a lot of Excel tables for inspections, **a lot of work with writing reports**, poor transparency of equipment and control for validity or calibration. I'm wondering if anyone... knows of a program that would cover things like **automatic report generation, managing equipment and personnel, organizing standards, workflow**"
  → 결과 욕구(자동 리포트 생성+장비/교정 관리). **"AI" 언급 0.**
- **Dave Seto** (UTEX, 벤더/소프트웨어 개발), 2024-03-11: > "one of the biggest challenges facing the NDT community... each instrument manufacturer has a **different file format**... each method records the data differently... **each asset owner and regulatory agency wants different results extracted and tabulated**." → 양식 다양성의 구조적 원인 확인(범용 양식이 안 먹히는 이유 = 명세 시사점).

### 8-2. 갱신된 독립 on-ICP DP 카운트 (본문확인 기준) — ⚠️ 2026-06-29 정정

> **정정 사유 (적대적 검증 Round 1 FAIL 반영):** 최초 작성에서 "5명 = 독립 5 DP"로 적었으나, §4-2 item 5(동일 스레드 복수 응답 = 독립 DP 아님)에 따라 **잘못된 계산**이었다. Chris Kostis·James는 **동일 스레드**(rootID=73249), FuturisticBasalt·SneerfulToaster는 **동일 스레드**(reddit 1l0k5mt)이므로, 독립 컨텍스트(스레드)는 **5개가 아니라 3개**다. 아래는 정정된 카운트이며, 추가 스레드 개봉 결과는 §8-5에 별도 기록한다.

| 카테고리 | 갱신 전 | **정정 후 (browsermcp, 독립 스레드-컨텍스트 기준)** |
|---|---|---|
| (a) 명시적 AI/음성/auto-fill 요구 | 0 | **여전히 0** (확보한 어떤 발언자도 AI를 이름으로 요구하지 않음 — tech-push 강화 확인) |
| (b) 결과(재타이핑/속도/자동) 욕구 | 0 (본문차단) | **독립 스레드-컨텍스트 3개** = ① rootID=73249(Chris Kostis OP + James 응답, 2018·2026) ② reddit 1l0k5mt(FuturisticBasalt OP + SneerfulToaster 응답, 2025-06) ③ rootID=87714(Simon OP, 2024-03). 추가 개봉은 §8-5 참조. |

### 8-3. 판정 변화
- **"AI = tech-push" 결론 = 강화됨.** 차단 해제 후 실제 기술자 5명의 verbatim을 읽었으나, AI/음성/자동완성을 **이름으로** 원한 사람은 0명. 욕구는 전부 결과(웹폼 입력·동적양식·메소드별 템플릿·사전채움·태블릿 현장입력·전자서명·PDF·교차검토).
- **(b) outcome 욕구 = verbatim·최신 증거로 확정** (더 이상 "방향성 추정"이 아님). 단, 욕구→유료전환 강도는 여전히 1차 조사 필요(§7-2).
- **추가 명세 시사점(실제 기술자 발언 기반)**: ① 동적/유연 양식(고정 PDF폼 "not dynamic enough" = 거부), ② 메소드별(UT/MT/PT/RT/VT/ET) 전용 템플릿, ③ **클라이언트별 양식 상이** 대응, ④ 반복필드 사전채움, ⑤ 태블릿 현장 입력, ⑥ 전자서명 + 교차검토 송부 워크플로, ⑦ 빠른 PDF 출력, ⑧ 장비/교정 추적. 범용 폼앱(Kizeo·Lumiforms)은 "meh"로 거부됨 → **NDT 전용 설계의 공백**.
- **수요 강도 반대신호(솔직히 기록)**: 해당 스레드들 engagement가 낮다(Reddit 2 upvote·댓글 1; "by the lack of responses, I think there is no single answer"). 고통은 실재하나 커뮤니티가 작고 조용함 → 니치 시장·"외치지 않는 수요"와 일관.

### 8-4. Rule 2 잔여 항목 처리 상태
- [x] rootID=73249 (NDT reporting software) — 성공
- [x] rootID=87714 (NDT software) — 성공
- [x] reddit r/NDT "Better way to write reports?" — 성공
- [x] ndt.net msgID=58020 (NDT reports templates) — **개봉 성공 (2026-06-29)** → §8-5
- [x] ndt.net msgID=61178 (Program for making reports?) — **개봉 성공 (2026-06-29)** → §8-5
- [ ] Quora / AWS forum / eng-tips / inspectioneering / smartdata / willrobots / source.asnt.org — **대체출처 확보**: 원 디그(§4·§5)에서 검색요약으로 핵심 내용(AI 회의신호·자동화 동인)을 이미 확보. 결론(회의신호 실재, tech-push)은 불변.

---

## 8-5. 추가 스레드 개봉 (적대적 검증 Round 1 FAIL D-1 보강) — 독립 컨텍스트 5개 확정

검증 Round 1에서 "독립 5 DP 충족" 주장이 틀렸음(실제 3 컨텍스트)이 지적됨. browsermcp로 2개 스레드를 **추가 개봉**하여 독립 컨텍스트를 실제로 5개로 늘렸다.

**[출처 D] ndt.net "NDT reports templates" (msgID=58020, ~2015 *오래됨*)**
- **Ahmad/Ali** (OP): > "I need standard templates for VT, PT, MT, RT, UT. Could anyone help?... I really was - and still- in need for those templates. So strange that nobody even gave guidance!! Still waiting." → 결과 욕구(메소드별 표준 양식). **AI 언급 0.**
- 🚨 **반대신호 (확증편향 점검 — 중요)**: > "Most of us Level III guys are **paid to do this work**." / > "Read the code and **do your own work**. This makes you sound really **lazy**." → 일부 베테랑(Level III)은 리포트 작성을 **유료 전문기술/본업**으로 보고 자동화·템플릿 공유에 부정적. = "모두가 자동화를 원한다"는 가설의 직접 반증신호.
- **구조 확인**: > "ASME V Art. 4 T-490... ISO 10863 Section 13 gives an extensive list (different from ASME)... there is no such thing as a general template." → 양식이 코드/클라이언트별 상이(명세 시사점).

**[출처 E] ndt.net "Program for making reports?" (msgID=61178, 2015-11 *오래됨*)**
- **Scullum** (OP, 신규 NDT 업체 창업): > "Starting a new ndt company and was wondering what the best program / method of making reports is." → 결과 욕구. **AI 언급 0.**
- **Jon Wallis** (응답): > "there isn't an effective reporting programme on the market, the ones I have seen are **time consuming to fill out and are generally not fit for purpose.** Reporting programmes are mostly ones developed for a **different industry like transport and then tweaked for use in ndt.**" → 🟢 **강한 기회/반증 동시신호**: 시장의 기존 리포트 도구가 NDT에 안 맞음(범용앱 전용(轉用)). Reddit FuturisticBasalt "Kizeo/Lumiforms meh"와 정확히 일치.
- **Mario Talarico** (Inspector, Italy): 대형 유럽 오일사 인스펙터 일화 > "from next year, will accept only reports with electronic format. **Do not want to see more paper!**" → 클라이언트發 전자보고서 요구(수요 동인). + 자체 DB 소프트웨어 자작 권고.
- **Rex** (소형 NDT 업체 전 대표): 맞춤 DB 시스템 "can cost a lot of money to get right." + Adobe 암호화 서명 권고.

**🚩 astroturf 플래그 (데이터 독립성 — item 5):** "You might consider check **NDT Lab www.ndtlabreporting.com... fairly priced... trial use**" 라는 **동일 문구가 73249·58020·61178 3개 스레드에 반복** 등장. → 동일 홍보성 발언으로 판단, **독립 DP에서 제외**(중복 계상 방지).

### 8-5-1. 정정된 최종 독립 on-ICP 컨텍스트 카운트
| # | 독립 컨텍스트(스레드/채널) | 발언자(대표) | 날짜/최신성 | 결과욕구 | AI요구 |
|---|---|---|---|---|---|
| 1 | ndt.net rootID=73249 | Chris Kostis(OP) **2018 통증** / +James | 2018 오래됨 (2026-04 응답은 astroturf-의심, clean 최신서 제외) | ✅(2018 OP 진성) | ❌0 |
| 2 | reddit 1l0k5mt | FuturisticBasalt(OP)+SneerfulToaster | **2025-06 최신** | ✅ | ❌0 |
| 3 | ndt.net rootID=87714 | Simon(OP) | 2024-03 경계 | ✅ | ❌0 |
| 4 | ndt.net msgID=58020 | Ahmad(OP)+Level III 반대자 | ~2015 오래됨 | ✅(+반대신호) | ❌0 |
| 5 | ndt.net msgID=61178 | Scullum(OP)+Jon Wallis | 2015 오래됨 | ✅ | ❌0 |

→ **스레드-독립 컨텍스트 5개** (서로 다른 5개 스레드). ⚠️ **clean 최신(12개월 이내) 컨텍스트 = 1개 (reddit 1l0k5mt, 2025-06)로 정정 (Round 3 R3-1):** rootID=73249의 2026-04 응답은 astroturf-의심 추천(§8-1)이라 clean 최신 DP에서 제외한다. (73249는 Chris의 **2018 통증 발언**이 진성이므로 *컨텍스트로서는* 유효하나, *최신성*은 2018=오래됨으로 본다.) → 최신 12개월 clean 컨텍스트는 reddit 1건 + (LinkedIn §8-7 추가분).

⚠️ **§4-2 item 4 충족 여부 — 광의/협의 ICP로 분리 (Round 2 D-2 정정):**
- **광의 ICP("실제 NDT 실무자")** 기준: 5개 컨텍스트 발언자(인스펙터·Level III·NDT 업체 창업자·RT 현장검사관)는 모두 실무자 = **독립 5 on-ICP DP 충족.**
- **협의 ICP("미국 솔로 프리랜서")** 기준: 5개 중 솔로/프리랜서·영어권에 정확히 부합하는 것은 **소수(≈1, reddit FuturisticBasalt=영어권 RT 현장검사관)**. 나머지는 국제(그리스·키프로스·이탈리아)·조직·업체창업자. → **협의 ICP로는 5 미달(희소).** 이를 "충족"으로 포장하지 않는다.
- **핵심 결론(전 5개 컨텍스트에서 AI 요구 0, 욕구는 전부 결과)** 은 광의 기준에서 견고하며, 협의(미국 솔로) 표본의 욕구 강도·지불의사 정량은 §8-6·§7-2의 비가역 갭으로 남긴다.

### 8-5-2. ⚠️ on-ICP 정밀도 한계 (검증 D-2 정직 표기 — 데스크 한계)
확보된 5개 컨텍스트의 발언자는 **국제적**(그리스·키프로스·이탈리아·신규업체 창업자·NDT 조직)이며, 우리 핵심 ICP인 **"미국/영어권 솔로 프리랜서"에 정확히 일치하는 verbatim은 소수**다(가장 근접: reddit FuturisticBasalt = RT 현장검사관, 영어권). 솔로-US 특정 표본은 데스크에서 희소하다.
- **보완 근거**: ① Phase 1 시장스캔에서 이미 미국 현장기술자(ColossalDev 등) 포함 독립 5 DP로 재타이핑 통증을 PASS 처리함. ② 통증의 성격(손메모→재타이핑, 양식 클라이언트별 상이, 사진 매칭)은 지역과 무관하게 구조적으로 동일. ③ 따라서 본 디그의 결론(AI=tech-push, 욕구=결과)은 유효하되, **"미국 솔로 세그먼트의 욕구 강도·지불의사 정량"은 1차 조사 전용 비가역 갭**으로 명시(§7-2와 동일).

## 8-6. 미국 표본 browsermcp 실개봉 (Round 2 D-2 보강) — "희소"를 소진 후 선언

검증 Round 2가 "미국 표본(AWS forum 등)을 browsermcp로 실제 열지 않고 희소를 선언했다"고 지적. 실제 개봉했다.

**[출처 F] AWS(American Welding Society) 포럼 "Inspection Report" (app.aws.org tid=14466)** — Cloudflare 봇챌린지가 대기 후 자동 통과되어 본문 확보. **단 2008년 스레드(오래됨).**
- **Joey** (OP): > "Now I realize that its time for me to quit as a QC inspector for contractor. I want to **upgrade myself to become an independent inspector**... my greatest worry is on whether I can write a narrative reporting." → 계약직→**독립 인스펙터** 전환(협의 ICP 근접)이나, 고민은 *리포트 작성 역량*이지 소프트웨어/자동화 아님.
- **Stringer** (CWI): > "Anyone have any preferred **software** for this artform? This is a great thread, and something I think should be covered in CWI seminars." / **CWI555(Gerald)**: > "I prefer **word**." → 미국 CWI들의 도구 호기심 + 현 도구 = Word(약한 신호).
- **thirdeye**: > "depending on your client... they may have their own **report templates**... This keeps the format the same for all of their third party inspectors." → **클라이언트별 양식 강제** 미국 맥락 재확인.
- → **평가**: 2008년·역량(글쓰기) 중심 스레드. **AI 언급은 시대상 무의미**(평가 불가). 결과욕구·Word·클라이언트별 양식은 재확인하나 **최근 솔로-자동화 수요 신호로는 약함**. 따라서 협의 ICP(미국 솔로)의 *최근* verbatim은 실개봉 후에도 희소 — 이는 **데스크 한계(소진 후)이며 1차 조사 전용 비가역 갭**이다(허위 포화 아님).
- **eng-tips 차단 항목**: 원 디그 체크리스트의 eng-tips URL은 "포럼 접근성 테스트"용이었지(특정 리포트-통증 스레드 아님) 본 주제 출처가 아니므로, 실질 미국 출처는 AWS 포럼 개봉으로 종결.

**D-2 최종 종결:** 스레드-독립 5 컨텍스트(광의 on-ICP) 충족 + 미국 출처(AWS) 실개봉 완료. **협의 ICP(미국 솔로 프리랜서)의 최근 욕구강도·지불의사 정량은 데스크 소진 후에도 미확보 = 비가역 갭으로 정직 종결.** 핵심 결론(AI=tech-push)은 광의 5 컨텍스트 + Phase 1 미국 DP로 견고.

## 8-7. LinkedIn browsermcp 실개봉 (Round 3 R3-2 종결) + 신규 AI/경쟁 신호

검증 R3-2가 "LinkedIn을 browsermcp로 실시도 후 종결하라" 지적. 사용자 브라우저가 LinkedIn **로그인 상태**여서 실제 피드 콘텐츠 확보(2026-06, 최신). 검색어 "NDT AI inspection report".

- **Oleg Volf** (CTO & Principal NDT Level 3), 2주 전 *(2026-06, 최신)* — 11 반응·**17 댓글**:
  > "What part of NDT would you trust AI to do **today**? Not in 10 years... Detection? Sizing? **Report generation?** Data quality validation?... **Nothing?** 👇 Where do you draw the line, and why?"
  → 실무 리더(Level 3)가 **AI 신뢰를 미결·논쟁 사안으로** 제기("Nothing?"을 선택지로 제시). = AI가 *당겨지는 수요*가 아니라 *신뢰를 입증해야 하는 후보*임을 보여주는 회의 신호. **clean 최신 on-ICP-인접 컨텍스트 1개 추가.**
- **Maximiliano Olmos Sanchez** (NDT Specialist & QA → 창업자), 3주 전 *(2026-06, 최신)* — 5 반응:
  > "inspectors **spend too much time creating reports, managing documentation, and performing repetitive administrative tasks** instead of focusing on inspection... That observation led me to start developing **ENODEUS NDT AI Assistant**... Automated PT, MT and VT reporting... created by inspectors, for inspectors... early-stage startup project... Potential pilot customers."
  → ① 재타이핑/행정 통증을 **실무자 출신 창업자 voice**로 재확인. ② 단 그는 **이제 해법을 파는 창업자** = 공급측 프레이밍. ③ 🚩 **신규 경쟁자 ENODEUS**(weld-done.io와 동일 패턴: 인스펙터-창업자, AI PT/MT/VT 자동 리포트, pre-revenue·파일럿 모집).
- **GNDT Middle East / iMeva AI (DR Systems)**, 6일 전 *(2026-06, 최신)* — 벤더 push: "iMeva AI... automate weld image evaluation from defect detection to final reporting... 150–200 reports/day... on-premises deployment." → RT 자동평가 벤더 마케팅(공급측).

### 8-7-1. LinkedIn이 AI=tech-push 결론에 주는 영향 (강화)
- **AI 하이프에 가장 우호적인 플랫폼(LinkedIn)에서조차**, "AI NDT 리포팅" 서사는 **창업자(Maximiliano/ENODEUS, weld-done.io)·벤더(iMeva)가 주도**한다. 유일한 실무 리더 발언(Volf)은 "오늘 AI를 **신뢰할 수 있나? 아무것도?**"라는 회의 프레이밍. → **tech-push 결론 재확인·강화.**
- **신규 경쟁 인텔리전스(정직한 반대신호):** "인스펙터-창업자가 AI NDT 리포트 앱을 만든다"는 패턴이 weld-done.io에 이어 **ENODEUS로 2건째** 관측 + iMeva/DR Systems(엔터프라이즈 RT). → "AI NDT 리포팅" 공간이 **pre-revenue 창업자들로 붐비기 시작**. (우리만의 아이디어가 아님 — 경쟁 프로파일링에 ENODEUS·iMeva 이월.) 단 전원 pre-revenue·솔로 셀프서브 미배포 = Phase 2 경쟁 공백 결론(솔로+저가+ATEX+크로스플랫폼 자리 비어있음)은 아직 유지.
- **R3-2 종결:** LinkedIn browsermcp 실개봉 성공(로그인 상태) → §7-1 체크리스트 [x].
