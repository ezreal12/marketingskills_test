# 경쟁사 실제 기능/가격 조사 raw — C13 제품 명세용 (2026-07-05)

접근일: 2026-07-05, 도구: WebSearch/WebFetch만

## Ragie (ragie.ai)
- 가격표(WebFetch https://www.ragie.ai/pricing, 2026-07-05, 최신):
  - Free: 최대 1,000회 리트리벌, 페이지 처리 1,000페이지, 오디오/비디오 스트리밍 10GB 무료
  - Starter: $100/월 — 무제한 리트리벌, 10,000페이지 포함, 초과 시 $0.02/페이지(fast)~$0.05/페이지(hi-res), 저장 $0.002/페이지/월
  - Pro: $500/월 — 60,000페이지 포함, 동일 초과율
  - Enterprise: 커스텀 — 무제한 페이지, 화이트라벨 커넥터
  - 모든 티어에 하이브리드검색·엔티티추출·리랭킹·파티션 포함
- 동기화 메커니즘(WebSearch, 2026-07-05): "A connection will synchronize changes made in the connected service to Ragie automatically" — Google Drive/Notion/Confluence/Slack 등에서 자동 동기화. Enable/disable을 API로 제어 가능. Webhook으로 sync progress·document count 알림.
- **미확인(중요)**: 청크 단위 부분 재인덱싱인지, 문서 전체 재처리인지에 대한 명시적 기술 문서는 못 찾음(docs.ragie.ai 개별 페이지 접근 시 404). "automatic sync"라는 표현만 확인되고 "partial reindex"라는 용어는 공개 검색결과에 없음 — 정직하게 미확인 표기.

## Vectorize.io — 🚨 피벗 확인(중대 발견)
- **2026-07-04 시점 stage3 조사에서는 "실시간 프레시니스 유지를 헤드라인 기능으로 광고하는 RAG 플랫폼"으로 기록됐으나, 2026-07-05 재조사 결과 이 회사는 현재 "Hindsight — Agent Memory That Learns"로 완전히 피벗한 상태임(WebFetch https://vectorize.io/, 2026-07-05, 최신).**
- 현재 포지셔닝: "메모리가 시간이 지나며 학습·개선", "실수로부터 학습", "패턴 자동감지", "compound memory", "reflection layer" — RAG 프레시니스/실시간 업데이트 관련 언급 전혀 없음.
- 현재 가격: 자가호스팅(MIT 라이선스, 무료) / Hindsight Cloud(토큰당 종량제: Retain $15/1M 토큰, Recall $0.75/1M, Reflect $3/1M, Iris Extract $7.5/1M 등) / Enterprise(커스텀, BYOC/온프레미스)
- **시사점**: C13 원 Stage3 판정(2026-07-04)의 "Ragie·Vectorize 2곳이 이미 번들기능으로 판매 중" 서술 중 Vectorize 부분은 **날짜 경과로 실효(stale)**됐다 — 지금 시점 기준 "신선도 유지를 헤드라인 기능으로 파는 펀딩된 스타트업"은 확인 가능한 범위에서 Ragie·CocoIndex 2곳으로 좁혀짐(경쟁공백이 원판정보다 약간 넓어짐). 단, 이는 REJECT 판정 자체를 뒤집을 근거는 아님 — 아래 §3 차별점표·§8 반증 시나리오에서 이 변화를 정직하게 반영.

## CocoIndex (cocoindex.io)
- 메커니즘(WebSearch, 2026-07-05): 선언적 프로그래밍 모델("무엇을 원하는지"만 명시, 소스 상태 기반으로 타겟을 재구성). 소스 상태가 바뀌면 **영향받은 레코드만 식별 → 조인/룩업 전체에 변경 전파 → 타겟 갱신 → 변경 없는 부분은 건드리지 않고 stale row 제거**. Rust 코어 기반 증분 엔진.
- 프레시니스: "sub-second freshness at any repo size" 주장 — 소스 변경이 1초 이내 타겟에 전파. One-time update와 live update(지속적 반응형) 둘 다 지원.
- 가격: 오픈소스(Apache 2.0) 코어는 완전 무료, 모든 기능 포함. Enterprise는 별도(WebFetch https://cocoindex.io/enterprise/, 2026-07-05) — 가격 비공개, Calendly 세일즈 상담 전용. 타깃은 대규모 엔터프라이즈(예시: "100GB 모노레포", "12,400개 저장소", "320개 에이전트·14개 팀"). 지원모델: 전담 엔지니어링 채널, SLA, 커스텀 통합, 로드맵 영향력 — 셀프서브가 아닌 세일즈 컨설팅 전용.

## Glean
- 포지셔닝(WebSearch, 2026-07-05): "ranking results based on relevance, freshness, and user context" — freshness를 **랭킹 시그널**로 사용한다고 확인되나, 자동 재인덱싱의 기술적 메커니즘(전체/부분, 실시간/배치)은 공개 문서·perspectives 블로그에 구체적으로 기술되어 있지 않음(WebFetch로 관련 perspectives 페이지 확인, 세부 메커니즘 없음 확인) — **미확인으로 표기**.
- 알려진 한계(동일 출처): "If a policy changed but the old SOP is still live... search can still reference outdated information" — Glean 자체도 프레시니스 문제를 완전히 해결하지 못함을 인정하는 서술.
- G2 리뷰(원 stage3 raw §2 인용 재확인): "wanted an easier way to flag deprecated or outdated content directly from search results" — 즉 **Glean은 아직 "이 결과가 오래됐을 수 있음"을 사용자에게 명시적으로 경고하는 UI 기능이 없다는 불만이 실제 존재**. 이는 C13의 "신뢰도 경고" 기능이 Glean 대비 명확한 차별 포인트가 될 수 있음을 시사(단, 독립DP 1건 수준의 약한 신호 — §4-2-4 기준 미달, 경량 참고로만 사용).

## 종합 시사점 (경쟁사 기능 매트릭스 작성용 원자료)
| 경쟁사 | 변경감지 방식 | 재인덱싱 범위 | 실시간/배치 | 독립 애드온 판매 가능? | 확인 상태 |
|---|---|---|---|---|---|
| Ragie | 소스 커넥터 자동 동기화(이벤트 기반 추정) | 미확인(청크단위 부분인지 불명) | 자동 동기화(빈도 미확인) | 아니오 — 플랫폼 번들 기능 | 부분확인 |
| Vectorize(Hindsight) | 해당없음 — RAG 프레시니스 제품 아님(피벗) | 해당없음 | 해당없음 | 해당없음 | 확인(피벗) |
| CocoIndex | 소스 상태 diff 기반(선언적 재구성) | **부분(영향받은 레코드만, 조인 전파 포함)** | **실시간(sub-second 주장) + 배치(one-time) 둘 다 지원** | 오픈소스 코어는 셀프호스트 애드온처럼 쓸 수 있음(무료), Enterprise는 컨설팅 전용 | 확인 |
| Glean | 랭킹 시그널로 freshness 사용 | 미확인 | 미확인 | 아니오 — 엔터프라이즈 검색 플랫폼의 부분기능 | 부분확인(한계 인정 서술 확인) |
