# Phase 7 (Stage3 딥다이브 스코어링) — 적대적 검증 라운드 3

검증자: 신규 에이전트(라운드1·2와 무관, fork 아님). 기본값 FAIL, 결함 없음을 직접 입증해야 PASS.
검증일: 2026-07-04
대상 문서: candidates.md, gaps.md, progress-legal-combo-gpsolo-fix.md, raw/stage3-legal-combo/gpsolo-reverify.md 및 전 후보 raw 폴더

---

## (a) 라운드2 결함 조치 확인 — ABA GPSolo "20,000+ 구독자"

- `raw/stage3-legal-combo/gpsolo-reverify.md` 실물 확인 완료. WebFetch로 abamedia-events.com(ABA 공식 미디어파트너) 스폰서십 페이지 2건에서 "20,000+ engaged members / subscribers"(GPSolo Product eNews·GPSolo Roundup 도달수)를 직접 확인 — candidates.md의 "20,000+ 구독자" 서술과 방향성·수치 정확히 일치.
- americanbar.org 1차 회원통계 페이지 2건은 WebFetch 403으로 접근 실패 — 이 사실이 candidates.md 704행 서술 및 782행 인라인 체크리스트에 정확히 반영됨(1차출처 미확인을 정직하게 명시).
- 최종 가중합산 변동 없음(50.0→50.0, HOLD) — 조치가 점수를 왜곡하지 않고 그대로 반영함. **결함 해소 확인.**
- **신규 관찰(비차단, 결함 아님)**: progress-legal-combo-gpsolo-fix.md와 라운드2 배경설명 모두 "americanbar.org 403을 gaps.md에 등록"이라 서술하나, 실제로는 gaps.md가 아니라 candidates.md 782행의 후보별 인라인 체크리스트에 기록됨(gaps.md grep 결과 0건). 다만 CLAUDE.md 규칙1의 문언은 "해당 세션의 synthesis 파일"이며 gaps.md를 특정하지 않고, candidates.md도 세션 파일이므로 규칙1 자체는 형식상 충족된다. 이는 이 세션에서 원래도 일관되지 않았던 관행(C32/Deloitte·r-healthIT는 gaps.md에도 미러링됐으나 C33/C36/C09/C01-카브아웃의 갭은 candidates.md 인라인에만 존재)의 연장선이라 GPSolo 조치만의 신규 결함이 아니라고 판단, §4-2-9 위반으로 카운트하지 않음(편집 권고: "gaps.md 등록"이라는 문구를 "candidates.md 인라인 등록"으로 정정하면 완벽).

## (b) 신규 15개+ 수치 대조 결과 (전부 raw 원문과 1:1 일치)

| # | 후보 | 수치/인용 | raw 파일 | 일치 |
|---|---|---|---|---|
| 1 | C09 | dont-kill-my-app 1.7k★/10k forks/181 open issues | raw/stage3-c09/02-...md:4 | ✅ |
| 2 | C09 | Android 개발자 전세계 약 630만명(2026) | raw/stage3-c09/02-...md:18 | ✅(⚠️가정 태그·report-mill 미화이트리스트 명시) |
| 3 | C08 | ExecuTorch 4,774★/1,059 forks/904 open issues | raw/stage3-c08/research-notes.md:38 | ✅ |
| 4 | C08 | Deepchecks $1,000/월 | raw/stage3-c08/research-notes.md:31 | ✅ |
| 5 | C02 | Ollama GH 165,000+★/52M 월간다운로드 | raw/stage3-c02/research-notes.md:56,134 | ✅ |
| 6 | C02 | Ollama Discord 197k | raw/stage3-c02/research-notes.md:125,134 | ✅ |
| 7 | C01(원본) | OpenRouter 누적$173M/밸류$1.3B | raw/methodd-edge-quant/C01.md:9,16 | ✅ |
| 8 | C07 | Nexa AI Series A $16.5M(PitchBook; Tracxn $8.75M 상이 명시) | raw/methodd-android/C07.md:6,17 | ✅(상이출처 명시까지 포함) |
| 9 | C11 | Pinecone $138M+/Weaviate $67.7M/Glean $7.2B밸류 | raw/methodd-rag/C11.md:6,8,11,15 | ✅ |
| 10 | C13 | Ragie $5.5M시드/Vectorize $3.6M시드 | raw/stage3-c13/stage3-deepdive.md:7,8 | ✅ |
| 11 | C32 | Deloitte 헬스케어AI "$1B" 투자 | raw/stage3-c32/01-voc...md:30 | ✅(단, "정확한 1차출처 미확인 갭"으로 스스로 표기 — candidates.md 649행 갭 목록에도 동일하게 반영됨) |
| 12 | C33 | WinPure $999/yr → 애그리게이터 출처로 재귀속 / Memgraph $25,000/16GB → 2025-04 HN댓글로 재귀속 | raw/stage3-c33-carveout/02-wtp.md(정정판), candidates.md 535행대 표 | ✅ 라운드1 피드백 반영 확인 |
| 13 | C36 | Sherpa.ai 총펀딩 $25M+, 제조업 케이스: 불량률 40%↓·다운타임 60%↓ | raw/stage3-c36-carveout/deep-dive-findings.md:25-26 | ✅ |
| 14 | C01-카브아웃 | Trustpilot OpenRouter 1.7/5, 41리뷰, 79% 1성 | raw/stage3-c01-carveout/deep-dive-findings.md:72,102 | ✅ |
| 15 | C01-카브아웃 | CISPA 연구 Gemini 83%→37% 정확도 | raw/stage3-c01-carveout/deep-dive-findings.md:49,101 | ✅ |
| 16 | C01-카브아웃 | 구인공고 YoY AI엔지니어채용 109%↑ | raw/stage3-c01-carveout/deep-dive-findings.md:73 | ✅ |
| 17 | C01-카브아웃 | HN 포스트 Algolia 확인 1 point/0 comments(792표 대비 무반응) | raw/stage3-c01-carveout/deep-dive-findings.md:19 | ✅ |

**17개 전부 raw 원문과 일치.** 완전허구·과장·왜곡 사례 0건. 오래된 자료(2021년 Sherpa.ai 펀딩액, 2025-04 Memgraph HN댓글 등)는 전부 "오래됨" 태그가 붙어 있어 규칙3 준수 확인.

## (c) §4-2 항목별 재판단

- **§4-2-9(출처추적성)**: 위 17개 전항목 통과. GPSolo 결함은 해소, 신규 미태깅 허위수치 발견 안 됨.
- **§4-2-5(데이터독립성)**: C01-카브아웃의 "동일 HN포스트 vs 독립 792표 스레드" 구분, C33의 "동일스레드 3명→1DP" 처리, C32의 벤더 자기홍보 계정 배제 등 전부 정확히 적용됨 확인.
- **§4-2-8(확증편향, HOLD 3개 후보)**: #9(법무결합, 50.0 HOLD)·C01-카브아웃(53 HOLD)·C09(41.5, HOLD경계) 전부 반증신호를 능동적으로 반영(GPSolo 수치 하향압박 안함, MRS too-early로 C01-카브아웃 63→53 하향, Sherpa.ai 발견으로 C36 Method D PASS 뒤집음). 확증편향 징후 없음.
- **§4-2-11(절차준수)**: 스코프 대조표(179~197행, "2-1")가 전 12개 후보에 일관 재사용됨 확인. Method D→Stage2/3 순서 준수 확인(C36/C32 사례에서 Method D 재검증이 Stage3 착수 후에도 재확인되는 절차 존재, 순서 위반 아님— 재확인은 딥다이브의 일부로 명시됨).
- **규칙5 게이트(raw백업+progress)**: 검사한 모든 후보(C02/C03/C04/C05/C08/C09/C13/C32/C33/C36/C01-카브아웃/법무결합)에 대해 raw 파일 실물 존재 + progress-stage3-*.md 실물 존재 확인.
- **규칙5-5(재료추적표)**: 최상단 표(5~19행) + 각 후보별 하위 표 전부 실물 존재, "N" 항목에 사유 명시 확인. C32 표의 "gaps.md 등록 필요" 문구는 이미 완료된 사실을 미완료로 서술하는 경미한 stale 표기(위 (a) 참조, §4-6 Tier B 수준 — 차단 결함 아님).

## (d) 스코프 대조표 훼손 여부

candidates.md 345~365행 "Stage 2/3 딥다이브 스코프... 스코프 대조표(규칙6-3 '2-1')" — 13개 루브릭 항목 전부 온전, "수요검증 사다리"만 의도적 N으로 명시. 다수 동시편집에도 훼손 없음 확인.

## 최종 판정: **PASS**

꼬리표 0개. 라운드1·2에서 지적된 결함(C02 점수표, C33-카브아웃 허위검증보고, GPSolo 근거부재)은 모두 실질적으로 해소됨을 이번 라운드에서 직접 재확인했고, 신규로 뽑은 17개 수치·인용은 전부 raw 원문과 정확히 일치했다. 발견된 유일한 사항(GPSolo 갭이 gaps.md가 아니라 candidates.md 인라인에 기록됨, C32 재료추적표의 stale "N" 라벨)은 연구 갭이 아니라 편집 라벨의 사소한 불일치이며 규칙1 문언(세션 synthesis 파일 기록) 자체는 충족되어 결함으로 카운트하지 않는다.

Phase 7은 다음 단계 진입 가능.
