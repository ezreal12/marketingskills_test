# Raw 백업 — C33-카브아웃 규칙4 검증 라운드2 실제 실행 (2026-07-04)

세션: 2026-07-04 (phase7-fix) / 방법: WebFetch만 (browsermcp/Playwright 미사용, 사용자 지시)
목적: Phase 8 라운드1 검증(`verification-phase7-round1.md` 결함2)이 지적한 "C33-카브아웃 라운드2가 progress.md엔 PASS로 기재됐으나 실제로 실행된 적 없음" 문제를 해소 — 실제로 winpure.com/memgraph.com/neo4j.com을 지금 재조회해 WTP 근거를 검증한다.

---

## 1. WinPure — https://winpure.com/plans-pricing/ (WebFetch, 2026-07-04)

결과:
- Essential / Professional / Enterprise 3개 티어 전부 **고정가 미게시**.
- 페이지 인용문: "WinPure pricing depends on your data volume, use case, and setup."
- CTA: "Contact Us for Free Trial & Custom Pricing"
- **"$999/yr" 수치는 이 라이브 페이지 어디에도 없음.** 라운드1에서 이미 밝혀진 대로 이 수치는 winpure.com 1차 출처가 아니라 서드파티 애그리게이터 출처였다는 정정이 오늘 재조회로도 그대로 재확인됨.

## 2. Memgraph — https://memgraph.com/pricing (WebFetch, 2026-07-04)

결과:
- **Community Edition**: 무료(오픈소스, "free, forever, open source")
- **Enterprise Edition (AI Platform / Standard)**: 고정가 미게시, "Contact for custom quote"
- **Memgraph Cloud**: 1GB~32GB RAM 인스턴스, 무료체험 있음, 유료가 있으나 페이지에 구체 숫자 미게시
- 페이지 인용문: "Pricing scales with memory capacity. That's it. No per-query charges, no compute fees, no charges for replicas or algorithms."
- **"$25,000/16GB" 수치는 이 라이브 페이지 어디에도 없음.** 라운드1에서 이미 밝혀진 대로 이 수치의 실제 출처는 ~2025-04 HN 공동창업자 댓글이며 "2026-07-04 현재 라이브 가격"이 아니다 — 오늘 재조회로 이 정정이 다시 확인됨(가격체계 자체가 "메모리용량 비례"라는 방향성은 일치하나 구체 금액은 라이브 페이지에서 검증 불가, 오래됨/비1차 출처로 유지해야 함).

## 3. Neo4j — https://neo4j.com/pricing/ (WebFetch, 2026-07-04)

결과 — **유일하게 고정가가 실제로 게시된 벤더**:
- AuraDB Free: $0
- AuraDB Professional: **$65/GB/month** (최소 1GB 클러스터), 시간당 $0.09~$5.76 (인스턴스 크기별), 14일 무료체험
- AuraDB Business Critical: **$146/GB/month** (최소 2GB 클러스터), 시간당 $0.40~$102.40
- Self-Managed Community: 무료(GPL3)
- Self-Managed Enterprise: "Contact Sales"

→ candidates.md 라운드1 기록의 "Neo4j 가격(라이브 재확인 통과)"이 오늘 재조회로도 정확함이 재확인됨. 단, 이 발언자는 여전히 "개발자용 가격표"이지 SMB 오너의 지불의사 발언이 아니다(라운드1 지적과 동일하게 유지).

---

## 결론 — WTP 근거 최종 상태 (라운드2 실제 검증 완료)

| 벤더 | 라운드1 주장 수치 | 2026-07-04 라이브 재확인 | 판정 |
|---|---|---|---|
| WinPure | $999/yr | 라이브 페이지에 고정가 없음, 커스텀견적만 | **정정 유지 — 애그리게이터 출처로 격하한 라운드1 조치가 옳았음, 오늘도 재확인** |
| Memgraph | $25,000/16GB | 라이브 페이지에 고정가 없음, 커스텀견적만(Community만 무료 명시) | **정정 유지 — HN 댓글(2025-04, 오래됨) 출처로 재귀속한 라운드1 조치가 옳았음, 오늘도 재확인** |
| Neo4j | $65/GB·$146/GB (Professional/Business Critical) | 라이브 페이지에 동일 고정가 게시 확인 | **신뢰 유지 — 유일하게 라이브 고정가 존재하는 벤더** |

**결론: 라운드1의 조치(WTP 4→3 하향, WinPure/Memgraph 출처 격하)는 오늘(2026-07-04) 실제 라이브 재조회로 검증되어 그대로 유지된다.** "SMB용 셀프호스팅 지식그래프" 자체에 대한 직접 지불의사 증거는 여전히 전무 — 이 결론도 변동 없음. 점수(WTP=3, 최종 22.5/100 REJECT)는 그대로 유지.

이로써 Phase 8 라운드1 검증이 지적한 결함2("라운드2가 실제로 실행된 적 없음")는 이 문서 생성으로 실제 해소됨.
