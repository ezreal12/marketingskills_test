# Progress — C01 카브아웃 제품 명세 작성

- [x] 1단계: 기존 raw 재검토 — deep-dive-findings.md, methodd-edge-quant/C01.md, carveout-edge-android/C01.md, spec-audit/audit-C01-C06.md, progress-C01-C06.md 전체 읽음 — 완료 — 2026-07-05
- [x] 2단계: OpenRouter `provider.quantizations` 필드 공식 문서 WebFetch — 완료 — backup: competitor-research.md §1 — 2026-07-05
- [x] 2단계: Auto Exacto(2026-03-12 출시) 공식 블로그 WebFetch — 완료 — backup: competitor-research.md §2 — 2026-07-05
- [x] 3단계: 8개 섹션 명세 작성 — 완료 — 산출물: SPEC-DRAFT.md — 2026-07-05

## 신규 웹서치 없이 재사용한 기존 근거(1단계, 7개 독립DP 재확인)
1. r/LocalLLaMA 792표 스레드(2025-10) — 서드파티 벤더 몰래 양자화 의혹 (원문 미확보, 규칙1 체크리스트 잔존)
2. Google 개발자포럼 "Serious Breach of Developer Trust and Stability"(2025-05, gemini-2.5-pro-preview 무단 리다이렉트)
3. OpenAI GPT-5.5 커뮤니티 불만(2026-02, Pro→GPT-5.2 몰래 다운그레이드, KuCoin 보도 인용)
4. CISPA 학술연구 — Gemini 2.5 직접호출 83%→로그프록시경유 37% 정확도 급락
5. PLOS One 논문(2026-02) — 배포 트랜스포머 서비스 전반 "행동 드리프트"
6. Karvonen 블로그+arXiv 4편(2511.20621 DiFR/2504.04715 모델치환감사/2506.06975 순위기반균일성검정/2410.20247 모델동등성테스트)
7. Kaspersky 블로그 — "불량 프록시의 모델 치환"이 업계 인정 리스크 카테고리로 문서화

## 신규 확인된 갭
- 7개 DP 중 사용자가 원한 "정확한 검증 기능 형태"(예: 어떤 지표로 비교해줬으면 하는지)를 명시적으로 서술한 원문은 CISPA(정확도 %), Karvonen(통계적 발산탐지 기법), RooCode Issue #11325(디코딩 실패 증상)뿐 — 나머지(Google포럼/OpenAI/PLOS/Kaspersky)는 "문제가 있다"는 확인이지 "이런 기능을 원한다"는 요구사항 형태는 아님. §7(근거vs가정)에 명시.
- r/LocalLLaMA 792표 스레드 원문은 여전히 미확보(규칙1 잔존 항목) — 이번 작업 범위(신규 웹서치 금지 지시)상 재조사하지 않음, SPEC-DRAFT.md에 미확인으로 표기.
