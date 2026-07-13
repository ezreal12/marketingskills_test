# Method D 5분 킬게이트 — Marketplace(VS Code 확장) 후보 (C24~C27)

세션: 2026-07-03-shotgun-painpoints
실행일: 2026-07-04 (오늘 날짜 `date +%F` 확인 완료: 2026-07-04)
목적: CLAUDE.md 규칙6-3 공통다운스트림 §2 조기 킬러게이트(Method D) — (1) 펀딩$10M+ 경쟁사 존재 여부, (2) 빅테크 로드맵 겹침(예: VS Code/Copilot 자체 네이티브 해결 위험) 확인. DP헌팅/Stage2 착수 금지.
도구: WebSearch만 사용.

## 진행 현황

- [x] C24 로컬LLM(Ollama/LM Studio) 연결 안정화 유틸/레이어 — 완료: KILL — backup: raw/methodd-marketplace/C24.md — 2026-07-04
- [x] C25 에이전트 채팅 프리징 방지/안정성 레이어 — 완료: KILL — backup: raw/methodd-marketplace/C25.md — 2026-07-04
- [x] C26 멀티프로바이더 어댑터(벤더락인 해소) — 완료: KILL — backup: raw/methodd-marketplace/C26.md — 2026-07-04
- [x] C27 로컬모델 autocomplete 컨텍스트 품질 개선 — 완료: KILL — backup: raw/methodd-marketplace/C27.md — 2026-07-04

## 규칙1 체크리스트 (접근 실패 항목)

- [ ] "빅테크 로드맵 겹침 — C25 VS Code 확장호스트 안정성 네이티브 로드맵" — 검색으로 직접 확인 못함(부분 성립, 펀딩조건만으로 킬조건 충족되어 추가조사 안함) — 2026-07-04
- [ ] "빅테크 로드맵 겹침 — C27 로컬모델 자동완성 컨텍스트 개선 네이티브 로드맵" — 검색으로 직접 확인 못함(간접신호만, Google DeepMind Windsurf acqui-hire) — 2026-07-04

## Method D 카브아웃 각도 추적 (규칙 6-3 §2 카브아웃 방치 금지)

| 후보 | 카브아웃 각도 | 검증상태(Y/N) | 사유/다음액션 |
|---|---|---|---|
| C24 | 공식 Ollama VSCode 확장/Copilot BYOK 로컬설정 대상 진단·워치독 유틸 | N | 이미 공식채널이 계속 개선중, 별도 검증 보류 결정(우선순위 낮음으로 명시) |
| C25 | 벤더 비종속 범용 확장호스트 헬스모니터 | N | [범용] 태그, 니치스킬 무관, 검증 불필요로 판단(우선순위 낮음 유지) |
| C26 | 인라인 autocomplete 전용 멀티프로바이더 라우팅(BYOK가 커버 안 하는 영역) | N | [범용] 태그, 니치스킬 무관, 검증 불필요로 판단(우선순위 낮음 유지) |
| C27 | 완전 에어갭/규제산업 특화 로컬전용 컨텍스트품질 도구 | N | C28 에어갭 클러스터 트랙과 통합 재평가 필요 — 별도 세션/단계에서 처리 요망 |

## 결론

C24/C25/C26/C27 모두 이 각도로는 Method D 킬게이트에서 KILL. 4개 후보 전원 펀딩$10M+ 경쟁사 존재 조건 충족(C24: Cline$32M/Cody$223M+/Cursor생태계, C25: Cline$32M, C26: OpenRouter$40M, C27: Tabnine$102M/Codeium$243M/Cursor생태계). C24/C26은 빅테크(Microsoft VS Code/GitHub Copilot) 로드맵 겹침도 명시적으로 확인됨(각각 2026-03 Ollama 통합, 2026-04/06 BYOK GA). DP헌팅/Stage2 착수 금지.
