# Stage3 딥다이브 — C13 (문서 staleness 자동감지+재인덱싱 파이프라인, RAG)

세션: 2026-07-03-shotgun-painpoints
작업일: 2026-07-04
도구: WebSearch/WebFetch만 (browsermcp/Playwright 미사용 — 지시에 따름)
백업: raw/stage3-c13/stage3-deepdive.md
진행상황(본 파일): progress-stage3-c13.md

## 로그
- [x] CLAUDE.md 전체 재확인 — 완료 — 2026-07-04
- [x] opportunity-evaluation.md 전체 Read — 완료 — 2026-07-04
- [x] candidates.md/gaps.md의 C13 기존 상태(Method D PASS, raw/methodd-rag/C13.md) 확인 — 완료 — 2026-07-04
- [x] WTP(경쟁사 유료플랜/가격/검색의도) 조사 — 완료 — backup: raw/stage3-c13/stage3-deepdive.md §1 — 2026-07-04
- [x] ODI 언더서비스 조사 — 완료 — §2 — 2026-07-04
- [x] 유통(r/LangChain 규모, PLG) 조사 — 완료 — §3 — 2026-07-04
- [x] 경쟁공백 재확인(Ragie/Vectorize/CocoIndex 펀딩+포지셔닝, LiveVectorLake 학술논문) — 완료 — §4 — 2026-07-04
- [x] 1인개발적합성-구조적모트 솔직평가(opportunity-evaluation.md §1 넓은/좁은스킬 경고 적용) — 완료 — §5 — 2026-07-04
- [x] 타이밍/MRS 7신호 데스크프록시 — 완료 — §6 — 2026-07-04
- [x] 페인빈도×강도 매트릭스 배치 — 완료 — §7 — 2026-07-04
- [x] 감점요인(인프라복잡도 등) — 완료 — §8 — 2026-07-04
- [x] 리스크게이트 재확인(Pinecone/Weaviate/LlamaIndex/Databricks 로드맵겹침) — 완료 — §9 — 2026-07-04
- [x] 수요크로스체크(G2/구인공고/다크퍼널) — 완료 — §10 — 2026-07-04
- [x] 바텀업TAM(+비화이트리스트 탑다운 참고대조) — 완료 — §11 — 2026-07-04
- [x] §8 부가프레임워크(boring vertical/TTV/과금모델) — 완료 — §12 — 2026-07-04
- [x] 반증시나리오 능동탐색("RAG is dead" 논쟁, 학술 선행연구) — 완료 — raw 파일 하단 — 2026-07-04
- [x] candidates.md C13 항목 업데이트 — 완료 — 2026-07-04

## 규칙1 체크리스트 (접근 실패/미확인 항목)
- 이번 Stage3 조사에서는 신규 접근실패 항목 없음 — 모든 검색이 WebSearch/WebFetch로 결과를 확보함.
- (참고, 본 태스크 범위 밖) Portkey → Palo Alto Networks 인수 원문(2026-06)은 기존 progress-methodd-rag.md에서 이미 미해결로 남아있던 항목이며 이번 조사에서 재시도하지 않음.

## 재료 추적표 (규칙 5-5)
| 이 단계에서 수집한 재료 | 개수 | 다음 단계에 실제로 넘겼나? | 사유 |
|---|---|---|---|
| WTP/경쟁사 가격·펀딩 데이터(Ragie/Vectorize/CocoIndex) | 3개사 | Y | candidates.md C13 항목 §WTP·§경쟁공백에 반영 |
| ODI 실사례(OAuth stale doc, $12k/월 재임베딩비용, 1.2억벡터 장애) | 3건 | Y | §2 ODI 항목에 반영 |
| r/LangChain 규모(87k) | 1건 | Y | §3 유통 항목에 반영 |
| LiveVectorLake 학술논문(arXiv:2601.05270) | 1건 | Y | §4 경쟁공백·§9 리스크게이트에 반영 |
| MRS 7신호 데스크추정 | 7개 | Y | §6 타이밍 항목에 반영 |
| G2 Glean 리뷰(staleness 불만 1건) | 1건 | Y | §10 수요크로스체크에 반영(약한신호로 명시) |
| 구인공고 검색결과(RAG엔지니어 연봉대, staleness전담직무 미발견) | 1건 | Y | §10 수요크로스체크에 반영 |
| RAG시장규모 리포트(MarketsandMarkets 등 3사 수렴치) | 3개사 | Y | §11 바텀업TAM 탑다운대조(비화이트리스트, 참고용으로만 명시)에 반영 |
| "RAG is dead" 장문맥 논쟁(akitaonrails.com) | 1건 | Y | 반증시나리오에 반영 |

## 최종 판정 요약
**REJECT (밴드 <50), 33/100** — 상세 스코어카드는 candidates.md C13 항목(§Stage 3 딥다이브 결과) 참조.

핵심 결론: Method D 원판정("단독 $10M+ 펀딩 경쟁사 없음")은 문자 그대로 여전히 유효하나, Stage 3 재확인 결과 (1) Ragie($5.5M)·Vectorize($3.6M) 두 펀딩 스타트업이 이미 "신선도 유지"를 완전관리형 RAG 플랫폼의 헤드라인 기능으로 판매 중이고, (2) 구조적 모트 주장의 근거였던 "RAG 전문성"이 실제로는 opportunity-evaluation.md §1이 경고하는 "넓은/커머디티 스킬"에 해당하며, (3) 학술 선행연구(LiveVectorLake)로 대형 플레이어(Databricks) 흡수 경로까지 구체화된 상태다. 세 요인이 겹쳐 WTP·경쟁공백·솔로빌더모트 세 핵심 축이 모두 원래 기대보다 약해 REJECT로 하향됐다.

갭(1차조사 필요, 비가역): 스탠드얼론 애드온 vs 번들플랫폼 간 실제 WTP 격차는 fake-door/concierge 테스트로만 확정 가능 — 데스크 리서치로는 원천 확정 불가.
