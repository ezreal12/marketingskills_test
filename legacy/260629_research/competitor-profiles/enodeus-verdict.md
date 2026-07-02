# ENODEUS 프로파일 — 적대적 검증 감사 추적

**검증 대상**: `competitor-profiles/enodeus.md`
**검증 루브릭**: CLAUDE.md §4-2 (리서치 산출물) + §4-3 판정
**검증자**: 신규 general-purpose 에이전트 (fork 아님), 기본값 FAIL

---

## Round 1 (2026-06-29) — 판정: **FAIL**

§4-2 10항목 중 7개 달성. 프로파일↔§8-7 대조 = 창작·격상 없음(검증자가 [검색index]·DNS·enodeus.com 분리·threat 평가를 직접 실검증해 전부 사실 확인). 결함 1건:

- **결함 1** 창업자 NDT 자격 레벨을 "미발견/비가역 갭"으로 단정했으나 데스크로 surface됨. 검증자가 WebSearch로 LinkedIn 헤드라인 변형(`ch.linkedin.com/.../es`)에서 "NDT FPI L1 NAS 410 EN4179" 확인. 같은 프로필 "ZfP-Inspektor"를 [검색index]로 이미 캡처했으므로 도달 범위 안. (§4-2 item 9 출처추적성 · item 10 갭명시 위반 — 데스크 가용 항목을 비가역 갭에 오분류.) 부수: `ch.linkedin`=스위스(독일어권) → 지역 [추정] 보강 가능.

나머지(제품 실재·트랙션·가격·플랫폼·AI 방식 등)는 정당한 비가역 갭으로 정직 문서화 확인. browsermcp 연결 해제·Rule 1 체크리스트 정직 기록 확인.

### Round 1 수정 내역 (2026-06-29)
1. Team "자격증 레벨 미발견" → "FPI L1, NAS 410/EN 4179 [검색index] 확인; PT/MT/VT 타 메소드 ISO 9712 레벨은 미명시".
2. Strengths #1 "(자격 레벨 미확인)" → "(FPI L1/NAS 410·EN 4179 데스크 확인; PT/MT/VT 풀세트 미명시)".
3. Key Intelligence Gaps item 3에서 자격을 비가역 갭에서 제거·범위 축소("PT/MT/VT 전체 레벨만 미명시, FPI L1·스위스는 데스크 확인").
4. At a Glance 지역 [추정] "독일어권 유럽" → "스위스(독일어권) — ch.linkedin 변형 [검색index]+[추정]".
5. Team 표 배경에 FPI L1/NAS 410·EN 4179 추가.
6. Rule 1 체크리스트 자격 항목 [~]로 갱신(FPI L1 데스크 확인, PT/MT/VT 전체만 미명시).

→ Round 2 재검증 실행.

---

## Round 2 (2026-06-29) — 판정: **PASS** (꼬리표 0개)

**검증자**: 신규 general-purpose 에이전트 (fork 아님), 기본값 FAIL. browsermcp 연결 해제 → WebSearch/WebFetch로 독립 교차검증.

**Round 1 결함 해소 — 해소 확인.** 창업자 자격(FPI L1/NAS 410·EN 4179)이 Team(L86·88)·Strengths #1(L115)·Key Intelligence Gaps item 3(L146)·Rule 1 체크리스트(L157)에 `[검색index] 데스크 확인`으로 반영됐고, 비가역 갭 목록에서 제거·범위 축소(PT/MT/VT 전체 ISO 9712 레벨만 미명시)됨. 지역 스위스[추정]도 At a Glance(L30)에 `ch.linkedin 변형 [검색index]+[추정]`로 보강됨. "자격 미발견/비가역 갭" 잔존 0곳.

**독립 교차검증 (검증자 직접 WebSearch):**
- ✅ 헤드라인 변형 재현: 검색 결과 제목 "Maximiliano Olmos Sanchez - NDT FPI L1 NAS 410 EN4179" / URL `ch.linkedin.com/in/auditorolmos/es` 직접 surface. → FPI L1·NAS 410·EN 4179 추적 가능(창작 아님), Swiss 도메인 변형 확인.
- ✅ ENODEUS 제품 풋프린트 0 재확인(제품/회사/파일럿 검색 모두 0건).
- ✅ 창업자 base 프로필 재현("Specialist NDT technician since 2007, 3rd Party QC inspector, steel fabrication") = [검색index] 캡처와 일치.
- 라벨 정직성: 자격은 전 위치에서 `[검색index]`로만 표기(`[LinkedIn-1차]`로 격상 안 함). §8-7 1차 본문에는 자격·스위스 미포함 → 출처 혼동 없음.

**§4-2 10항목**: 1 달성(비가역 갭 정직 표기) · 2 최신(2026-06) · 3 on-niche · 4 단일 경쟁사 프로파일, 1차 출처 1건 한계 정직 기록 · 5 독립성(독립 출처 0건 명시, 중복계상 없음) · 6 N/A(시장규모는 타 페이즈) · 7 기능/가격/트랙션 전부 비가역 갭으로 정직 문서화 + 0풋프린트 검증자 재확인 · 8 반대신호 능동 기록(2건째 진입자·"우리만의 아이디어 아님") · 9 출처추적성 재현 확인 · 10 갭·browsermcp 해제·Rule2 불가 정직 기록.

**비고(비차단 관찰):** 검색 스니펫에 창업자의 메소드 *경험* "VT/PT/MT/UT/RT/Gammagraphy"가 보이나, 이는 *경험*이지 *ISO 9712 인증 레벨*이 아니며 갭 item 3는 정확히 "레벨 미명시"로만 한정 — 오분류 아님. 도메인 신뢰는 이미 캡처됨, 결론 불변. → 결함 아님(데스크 enrichment 여지일 뿐).

**비가역 갭 정직성**: 제품 실재·트랙션·가격·플랫폼·AI 방식·PT/MT/VT 전체 자격 = 1차 접촉 전용 비가역 갭으로 명시 → PASS 비차단. browsermcp 연결 해제·Rule 2 보류 정직 기록 → 비차단.

**결론**: 데스크 가용 결함 0개. **PASS 확정.** 다음 페이즈 진입 가능.
