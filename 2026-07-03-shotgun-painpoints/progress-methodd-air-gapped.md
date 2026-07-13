# Progress — Method D 킬게이트: 에어갭/온프레미스 LLM 배포 후보군 (C28-C32)

세션: 2026-07-03-shotgun-painpoints
작업일: 2026-07-04
도구: WebSearch만 (규칙 6-3 §2 Method D)

## 진행 현황

- [x] 사전준비 — CLAUDE.md 규칙 6-3/규칙5 재확인 — 완료 — 2026-07-04
- [x] C28 조사 (에어갭 배포 검증기/egress 감시도구) — 완료 — 판정: KILL(카브아웃有) — backup: raw/methodd-air-gapped/C28.md — 2026-07-04
- [x] C29 조사 (법무업계 온프레미스 LLM) — 완료 — 판정: PASS(갭 명시) — backup: raw/methodd-air-gapped/C29.md — 2026-07-04
- [x] C30 조사 (정부/국방 에어갭 엔클레이브 파인튜닝) — 완료 — 판정: KILL(국방/연방 전체, 카브아웃→C31로 흡수) — backup: raw/methodd-air-gapped/C30.md — 2026-07-04
- [x] C31 조사 (저비용 단기 에어갭 배포 대안) — 완료 — 판정: KILL(카브아웃 얇음, N처리) — backup: raw/methodd-air-gapped/C31.md — 2026-07-04
- [x] C32 조사 (헬스케어 인하우스 온프레미스 LLM) — 완료 — 판정: PASS(갭 명시) — backup: raw/methodd-air-gapped/C32.md — 2026-07-04
- [x] 결과 종합표 작성 — 완료 — 2026-07-04

## 규칙1 체크리스트 (접근 실패 항목)
없음 — 전 항목 WebSearch로 확인 완료. 페이월/차단/0건 없었음.

## 규칙 5-5 재료 추적표 (카브아웃 후보 처리)

| 이 단계에서 나온 재료 | 다음 단계에 실제로 넘겼나? | 사유 |
|---|---|---|
| C28 카브아웃(1회성 에어갭 zero-egress 컴플라이언스 인증/감사 서비스) | N | 별도 DP헌팅 필요 — 이번 Method D 라운드 범위 밖. 유력 후보로 플래그만 하고 세션 gaps.md에 등록 예정 |
| C30 카브아웃(주/지방정부·중소 방위하청·주방위군 세그먼트) | Y | C31 검토로 실질 흡수(동일 각도) — 별도 후보 유지 안 함 |
| C31 카브아웃(수직시장 turnkey 패키지) | N | AirgapAI의 "2,800+ 사전설정 워크플로우"와 겹침 위험 높음 + 자원 부족 → 우선순위 낮음, 이번 라운드에서 추가 조사 안 함 |

## 결과 종합표

| 후보 | 판정 | 근거 요약 | 카브아웃 |
|---|---|---|---|
| C28 | KILL | CalypsoAI($40M+, F5 $180M 인수 2025-09), HiddenLayer($50M SeriesA 2023), Protect AI(Palo Alto Networks 인수 2025) | 1회성 컴플라이언스 인증 서비스 — 플래그, 미검증 |
| C29 | PASS | Harvey($11B val, $660M+), Legora($5.6B val, $816M) 모두 클라우드 SaaS 중심, 온프레미스 특화 경쟁사·빅테크 로드맵 겹침 확인 안 됨 | 해당없음(통과) |
| C30 | KILL | Ask Sage($17M SeriesA), Vannevar Labs($75M SeriesB, DIU $99M계약), Scale AI(Thunderforge), Palantir AIP + DIU 조달채널 장악 | 주/지방정부·SMB방산 세그먼트 → C31로 흡수 |
| C31 | KILL | AirgapAI(Iternal Technologies)가 정확히 동일 포지셔닝 이미 존재, Intel 공식 파트너 게재 + Dell/AWS 파트너 = 빅테크 로드맵 겹침 | 수직시장 turnkey 패키지 — 겹침위험 높아 우선순위 낮음(N) |
| C32 | PASS | Hathr AI(클라우드, 펀딩미확인), John Snow Labs(온프레미스 역량 있으나 무펀딩 부트스트랩), Microsoft/AWS/Google 전부 클라우드 로드맵 | 해당없음(통과), 단 John Snow Labs 반증신호 남김 |
