# Progress Log — 샷건 페인포인트 소싱 (엣지 LLM 서빙/양자화)

세션 시작: 2026-07-03
목적: 엣지 디바이스 LLM 서빙 + 양자화/파인튜닝 스킬을 가진 1인 인디해커를 위한 샷건 전략 페인포인트 소싱.
채널: GitHub 이슈(llama.cpp/ollama/mlc-llm/executorch), r/LocalLLaMA(browsermcp), Hacker News(Algolia API).

## 진행상황

- [x] llama.cpp GitHub 이슈/디스커션 — 완료 — backup: raw/edge-llm-quant/github/2026-07-03-llamacpp-metal-regression.md — 2026-07-03
- [x] ollama GitHub 이슈/디스커션 — 완료 — backup: raw/edge-llm-quant/github/2026-07-03-ollama-hardware-detection.md — 2026-07-03
- [x] mlc-llm GitHub 이슈/디스커션 — 완료(제한적, 본문 다수 미열람) — backup: raw/edge-llm-quant/github/2026-07-03-mlc-executorch-conversion-pipeline.md — 2026-07-03
- [x] executorch GitHub 이슈/디스커션 — 완료(1건 심층) — backup: 같은 파일 — 2026-07-03
- [x] r/LocalLLaMA — 완료(browsermcp로 전환, WebSearch/WebFetch 직접접근 차단됨) — backup: raw/edge-llm-quant/reddit/*.md — 2026-07-03
- [x] Hacker News (Algolia API) — 완료(경량, 스토리 목록 확보. 개별 스레드 본문 심층은 시간 제약으로 생략) — 2026-07-03

## 접근 실패 체크리스트 (규칙 1)

- [x] https://www.reddit.com (WebFetch 직접 접근) — r/LocalLLaMA 검색 — "Claude Code is unable to fetch from www.reddit.com/old.reddit.com" — 2026-07-03 → **재조사 완료(규칙2)**: browsermcp로 전환해 실제 방문·검색·게시물 열람 성공 (raw/edge-llm-quant/reddit/*.md 참조)
- [ ] mlc-llm 이슈 #1738(weight conversion error), #1873(compile llama model 문제), #2643(LLaVA 변환 문의), #3252(model libs 패키징 에러) — 변환 파이프라인 마찰 심층 확인 — WebSearch로 제목만 확인, 본문 미열람(시간 제약) — 2026-07-03 — **미완료, 재조사 필요시 browsermcp/WebFetch로 각 URL 개별 열람 권장**
- [ ] ollama #10885(gibberish) 댓글 섹션 — WebFetch 결과 "댓글 로드 실패" — 타 사용자 확인 여부 미확인 — 2026-07-03 — **미완료**
- [ ] llama.cpp #21655, #23752 댓글 섹션 — WebFetch 결과 "댓글 없음"으로 표시되었으나 GitHub 특성상 실제로는 로드 실패 가능성 있음 — 확인 필요 — 2026-07-03 — **미완료**
- [ ] Hacker News 개별 스레드(예: "How Is LLaMa.cpp Possible?", "LLM quantization severely damages model quality" PR 토론) 본문 코멘트 심층 읽기 — 목록만 확보, 개별 코멘트 본문 미열람(시간 제약) — 2026-07-03 — **미완료**

## 재료 추적표 (규칙 5-5)

| 이 단계에서 수집한 재료 | 개수 | 최종 응답에 실제로 반영했나? | 안 됐다면 사유 |
|---|---|---|---|
| GitHub 이슈 심층 확인(본문+인용 확보) | 7건 (ollama 3, llama.cpp 2, executorch 1, mlc-llm 1[관계자 발언 참고용]) | Y | |
| GitHub 이슈 제목만 확인(본문 미열람) | 4건 (mlc-llm #1738/#1873/#2643/#3252) | N | 독립DP로 카운트 안 함, 체크리스트에 미해결로 등재 |
| Reddit r/LocalLLaMA 게시물 심층 확인(본문+댓글) | 2건 (서드파티 양자화 신뢰, GGUF 신아키텍처 지원지연) | Y | |
| Reddit 검색 결과 목록(제목+투표수만) | ~15건 | N (직접 근거로 미사용) | 대부분 벤치마크/신모델 공지 게시물로 "미해결 불만" 클러스터와 무관 판단, 제목만으로 등록하지 않음(규칙4 §4-2 "증거≠존재확인") |
| HN Algolia 스토리 목록 | 20건 | N (직접 근거로 미사용) | 개별 코멘트 본문 미열람, 원문 인용 확보 못해 클러스터 근거로 채택 보류 — 접근실패 체크리스트에 등재 |
| HN 코멘트 검색(ollama GPU 관련) | 5건 스니펫 | Y (보조 근거로 일부 인용) | GPU 지원 관련 클러스터 보강 근거로 사용 |

## 최종 상태
2026-07-03 기준 1차 조사 패스 완료. 위 미완료 체크리스트 항목은 심층 재조사가 필요하나, 이미 확보된 데이터만으로도 최종 응답의 페인포인트 클러스터 구성에 충분한 근거(클러스터당 독립 소스 2개 이상)를 확보함.
