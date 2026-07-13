# C29 법원판례 재검증 진행상황

목적: C29(법무업계향 온프레미스 LLM) 핵심근거인 두 판례(*US v. Heppner* SDNY 2026-02, *UK v SSHD (Hamid)* UKUT 81 2026-04)의 raw 백업이 존재하지 않아, 독립 재조사로 실재 여부·정확한 인용을 재확인한다.

- [x] 세션 raw/ 트리 grep으로 기존 백업 부재 재확인 — 완료 — 2026-07-04 (verification-round1.md, progress-air-gapped.md만 존재, 실제 raw 파일 없음)
- [x] WebSearch: "United States v. Heppner" 2026 attorney-client privilege AI — 완료 — 2026-07-04 — 실재 확인, 사건명/법원/판사/날짜 전부 정확
- [x] WebSearch: "Hamid"/Munir UKUT 81 2026 Upper Tribunal AI — 완료 — 2026-07-04 — 실재 확인하되 사건명("Munir" 누락)·날짜(2026-04→실제 2025-11-17) 부정확 발견
- [x] 로펌 client alert 교차확인 (Harvard Law Review, Debevoise, Gibson Dunn, O'Melveny, Paul Weiss, NYSBA, White & Case / NRF, HSF Kramer, Law Gazette, DAC Beachcroft, Bird & Bird, Osborne Clarke, Birketts, Simmons & Simmons 등 15개 이상) — 완료 — 2026-07-04
- [x] 결과를 raw/air-gapped/legal-privilege-court-cases-reverify.md에 저장 — 완료 — backup: raw/air-gapped/legal-privilege-court-cases-reverify.md — 2026-07-04

## 결론
- Heppner(미국): 완전 정확, 근거강도 유지.
- Munir/Hamid(영국): 실재하나 인용 세부사항(원고명 누락, 날짜) 수정 필요 — candidates.md/progress-air-gapped.md 정정 권고.
- 규칙4-2-4 예외(조용한 vertical, 법원판례를 비-포럼 DP로 인정) 적용 자체는 유효하게 유지 가능.
- 규칙5(raw 백업) 위반은 이번 재조사로 raw 파일 생성됨으로써 해소.
