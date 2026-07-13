# Progress Log — C05 Product Spec

- [x] 1단계: candidates.md C05 섹션(라인402~440) 재독 — 완료 — 2026-07-05
- [x] 1단계: raw/stage3-c04-c05/research-notes.md 재독 — 완료 — 2026-07-05
- [x] 2단계: 경쟁사 실기능 조사(Ollama/Unsloth/Fireworks/gguf-my-repo) — 완료 — backup: raw/product-spec-c05/competitor-research.md — 2026-07-05
  - 핵심 발견: 완전무인 자동화(감지→다단계양자화→배포)는 4곳 모두 부재 = C05의 유일 차별각도.
  - 단, "신규 아키텍처 자체 지원"은 llama.cpp 코어 병목(사람 코드작업 필요)이라 자동화 불가 — C05 스코프는 "llama.cpp 지원 이후" 단계로 좁혀야 함.
  - 반증 신호 갱신: Fireworks Virtual Cloud BYOC/하이브리드 GA(엔터프라이즈 전용) — 격차 좁혀지는 추세.
- [x] 3단계: SPEC-DRAFT.md 작성 — 완료 — backup: raw/product-spec-c05/SPEC-DRAFT.md — 2026-07-05

## 재료 추적표 (규칙 5-5)
| 이 작업에서 수집한 재료 | 개수 | 다음 단계에 넘겼나? | 사유 |
|---|---|---|---|
| Ollama/Unsloth/Fireworks/gguf-my-repo 실기능 조사 | 4건 | Y | SPEC §3 차별점표에 전부 반영 |
| Fireworks Virtual Cloud BYOC GA 신규발견 | 1건 | Y | SPEC §8 반증시나리오2에 반영 |
| llama.cpp 코어 대응속도(수일) 신규발견 | 1건 | Y | SPEC §1 전제조건 + §8 반증시나리오3에 반영 |

세션 종료(라운드1 시점) — SPEC-DRAFT.md 완성. candidates.md는 수정하지 않음(지시 준수 확인).

## 라운드4 FAIL 보강 (2026-07-05)
- [x] 4단계: GitHub API(PR merge 타임스탬프)·HuggingFace API(bartowski 최초 GGUF 업로드 타임스탬프) 실측 3건(Llama 4 Scout/Gemma 4/Qwen3-Next) — 완료 — backup: raw/product-spec-c05/competitor-research.md §7-1 — 2026-07-05
  - 핵심 발견: 간격 4분(Llama4)~19시간(Gemma4)~44일(Qwen3-Next) — "수일" 가정은 부정확, 편차 매우 큼.
- [x] 5단계: candidates.md L426 바텀업TAM("수백 곳") 산출근거 재조사 — 완료(단, 직접 근거는 못 찾음, 방법론만 제시) — backup: raw/product-spec-c05/competitor-research.md §8 — 2026-07-05
- [x] 6단계: SPEC-DRAFT.md §3/§7/§7-2(신설)/§7-3(신설)/§8/종합코멘트 갱신 — 완료 — backup: raw/product-spec-c05/SPEC-DRAFT.md — 2026-07-05
- [x] 7단계: ROUND4-FIXES.md 작성 — 완료 — backup: raw/product-spec-c05/ROUND4-FIXES.md — 2026-07-05

## 재료 추적표 (규칙 5-5, 라운드4)
| 이 라운드에서 수집한 재료 | 개수 | SPEC-DRAFT/competitor-research에 반영? | 사유 |
|---|---|---|---|
| GitHub PR merge 타임스탬프(3건) | 3 | Y | competitor-research.md §7-1, SPEC-DRAFT §7-2 |
| HF bartowski 최초 GGUF 업로드 타임스탬프(3건) | 3 | Y | competitor-research.md §7-1, SPEC-DRAFT §7-2 |
| TAM 상위모집단 수치(은행/병원/방산 3건) | 3 | Y | competitor-research.md §8, SPEC-DRAFT §7-3 |
| TAM 좁히기 비율 근거 | 0(못 찾음) | Y(정직하게 "근거 없음"으로 기록) | 방법론만 제시, candidates.md 병합은 오케스트레이터 몫 |

세션 종료(라운드4 시점) — SPEC-DRAFT.md 보강 완료. candidates.md는 여전히 수정하지 않음(지시 준수).
