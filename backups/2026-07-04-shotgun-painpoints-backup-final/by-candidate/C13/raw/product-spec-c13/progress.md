# Progress log — C13 제품 명세 작성 (2026-07-05)

- [x] 1단계: candidates.md C13 섹션(라인 236~101 부근) 재독 — 완료 — 2026-07-05 (신규 웹서치 없이 기존 라인 재확인)
- [x] 1단계: raw/stage3-c13/stage3-deepdive.md 재독 — 완료 — 2026-07-05
- [x] 1단계: raw/methodd-rag/C13.md 재독 — 완료 — 2026-07-05
- [x] 1단계: raw/rag/reddit/2026-07-03-nobody-tells-you-rag-production-babysitting.md 원문 재추출 — 완료 — 2026-07-05
  - 발견: 스레드에 "정확히 이런 기능을 원한다"는 명시적 기능요청 문장은 없음. OP·댓글은 문제 서술("stale indexes... users get confidently wrong answers until someone notices", "The stale index problem is even worse because it's silent. Nobody gets an error.")에 그침. 이는 3단계 §7(근거 vs 가정)에 정직하게 반영함 — "자동감지+부분재인덱싱+신뢰도경고"라는 3대 기능은 페인 서술로부터의 **추론(⚠️가정)**이지 사용자가 직접 요청한 문장이 아님.
- [x] 2단계: Ragie 가격표 조사(WebFetch https://www.ragie.ai/pricing) — 완료 — backup: 본 파일 하단 raw 인용 + competitor-research.md
- [x] 2단계: Ragie 동기화 메커니즘 조사(WebSearch, docs.ragie.ai 개별 페이지는 404) — 완료(부분) — "automatic sync" 확인, 청크단위 partial reindex 여부는 공개문서에서 명시적으로 확인 못함 → 미확인으로 표기
- [x] 2단계: Vectorize.io 재조사 — **중대 발견: Vectorize.io가 2026-07-04(stage3 조사 시점) 이후 "Hindsight Agent Memory" 제품으로 피벗함.** RAG 프레시니스 포지셔닝 완전히 사라짐, 토큰과금(Retain $15/1M, Recall $0.75/1M 등)으로 전환. 이 사실은 SPEC-DRAFT.md 및 competitor-research.md에 명시 — 기존 stage3 raw의 "Vectorize가 실시간 프레시니스를 헤드라인 기능으로 판다"는 서술은 **더 이상 유효하지 않음(날짜 경과로 실효)**.
- [x] 2단계: CocoIndex 재조사(cocoindex.io 홈+blogs+enterprise) — 완료 — 서브초(sub-second) 프레시니스, 델타 기반 증분처리, 오픈소스 무료+엔터프라이즈 별도(비공개 가격, 세일즈 컨설팅 전용)
- [x] 2단계: Glean 재조사(WebSearch, 개별 perspectives 페이지 fetch) — 완료(부분) — "freshness를 랭킹 시그널로 사용"은 확인되나 자동 재인덱싱 메커니즘(전체/부분, 실시간/배치) 세부는 공개문서에 미기재 확인 — 미확인으로 표기. G2 리뷰 "deprecated 콘텐츠 플래그를 원한다"는 stage3 원 raw의 인용을 재확인(3rd party 기사에서도 유사 서술 확인: "wanted an easier way to flag deprecated or outdated content directly from search results")
- [x] 3단계: SPEC-DRAFT.md 8개 섹션 작성 — 완료 — 2026-07-05

## 미열람/실패 체크리스트 (규칙 1)
- [ ] https://docs.ragie.ai/docs/connect-a-data-source — Ragie의 partial reindex 청크단위 메커니즘 확인 목적 — HTTP 404 — 2026-07-05
- [ ] https://docs.ragie.ai/docs/overview-1 — 동일 목적 — HTTP 404 — 2026-07-05
- [ ] https://docs.vectorize.io/core-concepts/vectorize-architecture — (피벗 이전 아키텍처 확인 목적이었으나 이미 무의미해짐) — HTTP 404 — 2026-07-05
- [ ] Glean 공식 문서(비-perspectives 블로그, 제품 문서 페이지) — freshness scoring 정확한 재인덱싱 메커니즘 — 검색결과에 제품문서 직링크 없음, perspectives 블로그만 노출 — 2026-07-05

이 체크리스트는 규칙 2(browsermcp 재조사) 대상이나, 본 태스크 지시가 "WebSearch/WebFetch 사용"으로 한정되어 있어 이번 세션에서는 재조사를 수행하지 않음 — 사용자가 후속 승인 시 처리.
