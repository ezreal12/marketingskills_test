# C05 SPEC-DRAFT.md — 규칙4 §4-2B 검증 라운드1 FAIL 보강 기록

- 대상 검증 결과: `raw/spec-verify/verify-c05.md` (종합 판정 FAIL, 3개 결함)
- 보강 작업일: 2026-07-05
- 보강 방식: 신규 WebFetch/WebSearch 실행(원문 직접 확인) + SPEC-DRAFT.md 직접 수정 + competitor-research.md에 신규조사 append
- **candidates.md는 이 라운드(ROUND1)에서는 건드리지 않음 — [정정, 라운드3] 이는 CLAUDE.md에 명시된 규칙이 아니라 동시편집 충돌을 피하기 위한 당시의 작업상 선택이었을 뿐이다. 이후 오케스트레이터가 라운드2 검증 결과를 반영해 candidates.md L927/L931을 실제로 정정했다(라운드3 검증에서 확인됨) — "규칙대로"라는 표현은 근거 없는 단정이었으므로 철회한다.**

---

## 결함1 — Fireworks Virtual Cloud BYOC GA 시점 오표기 (§4-2-9 출처추적성)

**지적**: SPEC-DRAFT.md가 "2026-07 GA"라고 특정 월을 표기했으나, 근거자료(competitor-research.md 원본)에는 "발견일자(2026-07-05)"만 있었고 실제 GA 발표 시점 근거가 없었음. 발견일과 사건일 혼동 가능성.

**재검증 방법**: `https://fireworks.ai/blog/virtual-cloud`를 WebFetch로 직접 열어 바이라인·본문 날짜 표기를 확인. 추가로 공식 블로그 목록(`https://fireworks.ai/blog`)과 교차 확인.

**재검증 결과**:
- 원문 바이라인: **"PUBLISHED 6/16/2025"** (직접 확인)
- 본문 문구: "As of June 2025, Fireworks processes 5 trillion+ tokens every day..." — 2025-06 게시 재확인
- WebSearch 요약 중 "2026-02-12 게시"라는 상충 정보가 있었으나 WebFetch 원문 직접 확인이 우선하므로 채택하지 않음(검색 요약 오류로 판단)
- 실제 GA 시점: **2025-06-16(블로그 게시 기준)**. 오늘(2026-07-05) 기준 **12개월을 초과** — 규칙3 "오래됨" 태그 적용 대상. 단, 서비스 자체는 2026-07 현재도 운영 중(`fireworks.ai/enterprise`, `fireworks.ai/platform/virtual-cloud-infrastructure`에 현재도 게재)임을 별도 확인.

**수정 내역**:
- SPEC-DRAFT.md §3 차별점표의 "배포 위치" 행: "2026-07 GA" → "GA 시점 재확인: 2025-06-16 블로그 게시 확인, 오늘 기준 12개월 초과 오래됨이나 2026-07 현재도 서비스 지속 확인"으로 정정.
- §8 반증 시나리오 2: "현재(2026-07) Virtual Cloud GA 확인으로 리스크가 강화됐다"는 서술을, "GA는 최근 일이 아니라 1년 이상 전부터 존재해 온, 지금도 유효한 리스크"로 재해석하는 정정 문단 추가.
- 종합 코멘트 섹션에 라운드1 정정 사실 요약 추가.
- `competitor-research.md`에 §6-1 신설, WebFetch 원문 확인 근거·소스 URL 기록.

---

## 결함2 — tech-push: 개별 기능이 원 DP에서 요청됐는지 매핑 부재 (§4-2B-3)

**지적**: 원 DP(r/LocalLLaMA 442표)가 실제로 요청한 내용과, §2/§4에 구체화된 개별 기능(다단계 양자화 프리셋 추천, perplexity+스모크테스트 검증, 레지스트리 어댑터, SLA타이머+크레딧환급, 감사로그) 간 매핑이 전혀 없었음.

**재검증 방법**: 원 DP 원문 백업 파일(`raw/edge-llm-quant/reddit/2026-07-03-gguf-new-arch-support-lag.md`, browsermcp로 이미 확보돼 있던 raw)을 다시 읽어 게시물 본문·댓글 4건을 재확인.

**재검증 결과**: 원문 핵심 인용 "llama.cpp day one support is an absolute must"와 댓글들은 (a) llama.cpp/GGUF가 로컬 CPU 오프로드 유저에게 사실상 표준이라는 공감, (b) 아키텍처 구현 자체가 어렵고 개발자 인력 부족이 병목이라는 인정, (c) 대안 경로(vLLM/transformers)의 Windows/WSL 설치 고통에 대한 반복 불만으로만 구성됨. 개별 자동화 메커니즘(감지·다단계양자화·자동검증·자동배포·SLA·감사로그) 중 어느 것도 원문에 등장하지 않음.

**수정 내역**: SPEC-DRAFT.md에 신규 §7-1 "개별 기능 → VOC 매핑 재검증" 표를 추가:

| 기능 | 442표 DP에서 요청됐나? | 판정 |
|---|---|---|
| 머지 이후 신속 로컬 대응이라는 상위 니즈 | Y | 직접 VOC |
| 자동 감지(폴링) | N | ⚠️엔지니어 판단(tech-push 가능성) |
| 다단계 양자화 프리셋 자동추천 | N | ⚠️엔지니어 판단(tech-push 가능성) |
| 자동 검증(perplexity+스모크테스트) | N | ⚠️엔지니어 판단(tech-push 가능성) |
| 레지스트리 자동배포+알림 | N | ⚠️엔지니어 판단(tech-push 가능성) |
| SLA타이머+크레딧환급 | N | **⚠️엔지니어 판단(tech-push), 순수 전략적 확장 — VOC 근거 없음** |
| 감사로그 | N | **⚠️엔지니어 판단(tech-push), 순수 전략적 확장 — VOC 근거 없음** |

결론 문단에 "MVP 핵심 개념만 직접 VOC이고 구현 메커니즘은 전부 엔지니어링 판단"이라는 점, 그리고 Enterprise SLA 기능(SLA타이머·크레딧환급·감사로그)은 원 DP 세그먼트(개인 취미 개발자)와 타깃 세그먼트(B2B 규제산업)가 애초에 달라 VOC 근거가 구조적으로 없다는 점을 명시.

---

## 결함3 — 가격 정합성: Geekbench AI Pro 앵커 부적합 (§4-2B-5)

**지적**: Geekbench AI Pro($99 일회성, 개인용)를 Enterprise SLA($500~2,000/월 리테이너, B2B 반복과금)의 앵커로 쓰는 것은 사업모델·세그먼트·과금주기 불일치. 이미 수집돼 있던 TrueFoundry/Allganize/iternal.ai(raw/stage3-c04-c05/research-notes.md L61)가 재검토 없이 방치됨.

**재검증 방법(신규 WebSearch)**:
- TrueFoundry 공식 요금제 페이지 + 자체 블로그(LiteLLM 비교) 검색
- Allganize 공식 페이지·리뷰사이트 검색
- iternal.ai 공식 페이지·계산기 페이지 검색

**재검증 결과**:
- TrueFoundry: Enterprise는 "영업 문의" 커스텀 가격, 공개 숫자 없음. 단 자사 블로그에 **셀프호스팅 인프라 비용 $600~1,000/월**이 구체적으로 공개돼 있음 — 자릿수 참고 근거로 사용 가능.
- Allganize: "규모 기반 커스텀 가격"만 확인, 숫자 비공개.
- iternal.ai(AirgapAI): **월 구독이 아닌 "기기당 1회성 영구 라이선스"** 모델 채택 — 온프레미스/에어갭 세그먼트의 대안 과금 관행으로 신규 발견.

**수정 내역**:
- SPEC-DRAFT.md §5 "가격 정합성 근거"를 전면 재작성: Geekbench를 1차 앵커에서 제외(개인 세그먼트 참고용으로만 격하), TrueFoundry $600~1,000/월을 자릿수 참고 앵커로 채택, iternal.ai의 1회성 라이선스 발견을 과금모델 대안 신호로 명시.
- "과금 구조 코멘트" 문단에 iternal.ai 발견을 반영해 "리테이너(구독) 고정 전 1회성 라이선스+SLA 지원계약 병행 검토 필요"라는 문장 추가.
- 가격 구간($500~2,000/월) 자체는 여전히 ⚠️가정(비가역 갭)으로 유지 — 근거의 질만 개선, 조건부 PASS로 격상시키지 않음.
- `competitor-research.md`에 §6-3 신설, 3사 조사 원문·소스 URL 기록.

---

## 재료 추적표 (규칙 5-5 연동)

| 이 라운드에서 수집한 재료 | 다음 단계(SPEC-DRAFT.md)에 실제로 반영했나? | 사유 |
|---|---|---|
| Fireworks Virtual Cloud 블로그 원문 게시일(2025-06-16) | Y | §3, §8, 종합코멘트에 반영 |
| 442표 DP 원문 재독해(감지/양자화/검증/배포/SLA/감사로그 매핑) | Y | 신규 §7-1 표로 반영 |
| TrueFoundry 셀프호스팅 비용($600~1,000/월) | Y | §5 가격 정합성 근거 교체 |
| Allganize 커스텀가격(숫자 비공개 확인) | Y | §5에 "비공개" 사실 자체를 명시 |
| iternal.ai AirgapAI 1회성 라이선스 모델 | Y | §5·과금구조코멘트·§8 반증4 참고자료로 반영 |

---

## 다음 단계

보강된 SPEC-DRAFT.md를 신규 general-purpose 에이전트(fork 아님)로 재검증해 PASS/FAIL 재판정 필요 (규칙4 §4-4 피드백 루프).
