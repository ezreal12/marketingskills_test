# Progress — C03 Stage 3 딥다이브 (2026-07-04)

도구 제약: 이번 태스크는 사용자 지시로 WebSearch/WebFetch만 사용(browsermcp/Playwright 금지). 규칙2의 browsermcp 재조사는 이번 세션 범위 밖 — 미확인 항목은 규칙1 체크리스트에 남기고 다음 세션에서 규칙2 적용 필요.

- [x] opportunity-evaluation.md 전체 재독 — 완료 — 2026-07-04 22:4x
- [x] candidates.md C03 관련 기존 항목 확인(Method D raw, ET 교차검증 raw) — 완료 — 기존 raw 재사용
- [x] WTP 근접치 조사(Bencher/CodSpeed/LLM observability 가격) — 완료 — backup: `raw/stage3-c03/websearch-findings.md` §2
- [x] 커뮤니티규모/유통 조사(GitHub stars, r/LocalLLaMA, Discord) — 완료 — backup: §1
- [x] 구인공고 조사 — 완료(약한 신호만 확보) — backup: §3
- [x] 다크퍼널 독립DP 확장 조사(ROCm/Vulkan 회귀 추가확보) — 완료 — backup: §4
- [x] §5D 리스크게이트용 llama.cpp 자체 CI/벤치마크 툴 커버리지 재확인 — 완료 — backup: §5
- [x] 바텀업 TAM 데스크추정(Edge AI 시장, GVR/FBI/Deloitte) — 완료 — backup: §6
- [x] Stage3 스코어링(§1 공식대로 항목별 1-10점+가중합산) — 완료 — 본 응답에 포함
- [x] candidates.md C03 항목 Edit 업데이트 — 완료

## 갭(1차조사 필요, 데스크리서치로 못 메움)
- llama.cpp 프로덕션 채택 회사 실명단위 목록 — 구조적으로 비공개(회사들이 LLM 인프라 스택 공개 안 함)
- "llama.cpp 백엔드 회귀 벤치마킹" 전담 채용공고 원문 — 니치가 좁아 검색으로 못 찾음, browsermcp 재조사(규칙2) 대상으로 다음 세션에 이월
- WTP 실측(콘시어지/랜딩페이지 테스트) — 사용자가 직접 진행 예정(스코프 대조표에서 이미 제외)
