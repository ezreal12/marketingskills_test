# Stage3 딥다이브 — C32 (헬스케어 인하우스 온프레미스 LLM 전환지원)

세션: 2026-07-03-shotgun-painpoints
작업일: 2026-07-04
도구: WebSearch/WebFetch만 (browsermcp/Playwright 금지 지시)
백업: raw/stage3-c32/
진행상황(본 파일): progress-stage3-c32.md

## 로그
- [x] 착수 — 2026-07-04 — CLAUDE.md, opportunity-evaluation.md, candidates.md 정독 완료
- [x] VOC 보강(독립 소스 2-3건) — 완료 — backup: raw/stage3-c32/01-voc-independent-sources.md — 2026-07-04 22:50 — 6개 독립 소스 확보(Sage Growth Partners 서베이, Nutanix ECI, Deloitte 채용공고, OpenAI 채용공고, IncludedHealth/ZenML 사례, AirgapAI 헬스케어페이지)
- [x] WTP/TAM/리스크게이트 데스크조사 — 완료 — backup: raw/stage3-c32/02-wtp-tam-risk.md — 2026-07-04 23:05
- [x] §1 전체 스코어링 + candidates.md Edit — 완료 — 2026-07-04 23:20

## 핵심 발견(요약)
- **Method D 원 PASS 판정 재검토 필요**: AirgapAI(C31 킬게이트에서 이미 확인된 Intel/Dell 파트너 경쟁사)가 헬스케어 전용 온프레미스 제품(2800+ 워크플로우)을 이미 출시했음을 신규 확인 — 원 Method D(Hathr/JSL/MS·AWS·Google만 확인)가 놓친 경쟁사.
- **Deloitte $1B 헬스케어AI 이니셔티브**가 정확히 "온프레미스+클라우드하이브리드 SLM" 작업을 채용공고로 확인 — Big-4 컨설팅펌 규모의 경쟁압력.
- **반증 신호**: IncludedHealth 사례(ZenML LLMOps DB) — 실제로는 온프레미스→클라우드 역방향 전환(클라우드 HIPAA대응이 예상보다 빨라 셀프호스팅 포기).
- 최종 판정: REJECT 밴드(가중합산 34.5점, 감점(-30) 후 4.5/100).

## 완료
- [x] 전체 작업 완료 — 2026-07-04 23:25 — candidates.md에 (a) C32 Method D 결과 라인에 뒤집힘 주석, (b) Phase7 최종후보 표 12행 갱신, (c) 전체 "Stage3 딥다이브 결과 — C32" 섹션(§1~9 + 재료추적표) 추가 완료. gaps.md에 접근실패 체크리스트 3건 등록 완료.

