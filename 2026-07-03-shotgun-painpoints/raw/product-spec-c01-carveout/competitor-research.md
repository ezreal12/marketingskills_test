# 경쟁사 실제 기능 조사 — OpenRouter `provider.quantizations` vs Auto Exacto

조사일: 2026-07-05 | 도구: WebFetch(공식 문서/블로그 원문)

## 1. OpenRouter `provider.quantizations` 필드 (요청 파라미터)

출처: https://openrouter.ai/docs/guides/routing/provider-selection (WebFetch, 2026-07-05 접근, 날짜 미상 문서 — "최신 유지 추정"으로 표기, 오래됨 여부 불확실)

- **위치**: 이 필드는 **요청(request) 파라미터**로만 존재한다 — 사용자가 `provider: { quantizations: ["fp8"] }` 형태로 "이 양자화 레벨의 프로바이더만 써달라"고 필터링 요청하는 용도.
- **값 종류**: `int4`, `int8`, `fp4`, `fp6`, `fp8`, `fp16`, `bf16`, `fp32`, `unknown`.
- **응답(response) 필드로 실측치를 돌려주는 서술 없음** — 즉 "실제로 어떤 양자화로 서빙됐는지"를 사후 확인하는 기능이 아니라, 사전 필터링 기능이다.
- **자기신고 여부**: 문서는 "providers can support various quantization levels for open-weight models"라고만 서술하고, 이 값이 OpenRouter가 독립 검증한 값인지 프로바이더가 스스로 신고한 값인지 **명시적으로 밝히지 않는다**. 다만 검증 파이프라인이나 참조모델 비교 로직에 대한 서술이 전혀 없다는 점, 그리고 아래 경고문이 함께 실려 있다는 점에서 자기신고/메타데이터 성격이 강함(간접 추정).
- **핵심 경고문(원문 인용)**: "Quantized models may exhibit degraded performance for certain prompts, depending on the method used." — OpenRouter 스스로 양자화 저하 가능성을 인정하지만, 이를 정량화하거나 프로바이더별로 비교 벤치마크를 제공하지는 않는다.
- **결론**: 이 필드는 **사전 필터(요청 시점 선택 조건)**이지 **사후 검증(실제 서빙된 것이 맞는지 확인)**이 아니다. C01이 채우려는 틈(사후 독립 검증)과 기능적으로 겹치지 않는다 — 오히려 상호 보완적일 수 있음(사용자가 fp8을 요청했는데 실제로는 int4가 서빙됐는지 확인하는 건 OpenRouter 필드 밖의 일).

## 2. Auto Exacto (2026-03-12 출시)

출처: https://openrouter.ai/blog/announcements/auto-exacto/ (WebFetch, 2026-07-05 접근, 2026-03 게시 — 12개월 이내, 최신)

- **핵심 기능**: "가장 저렴한" 프로바이더가 아니라 "가장 성능 좋은" 프로바이더로 자동 라우팅하는 어댑티브 라우팅 시스템. tool-calling 요청에 기본 활성화.
- **해결하려는 문제**: 신모델 출시 직후 프로바이더 간 품질 편차(variance)가 가장 크게 벌어지는 시점 — "Provider variance peaks right when a model launches, which is also when the most people try to use it." 기존에는 `:exacto` 접미사 수동 지정 + 정적 프로바이더 목록이 필요했음.
- **작동 방식 — 3개 신호원**:
  1. **프로덕션 tool-call 텔레메트리**: 2026-08부터(원문 그대로 인용된 날짜, 문맥상 오기 가능성 있으나 원문 그대로 기재) OpenRouter를 거치는 모든 tool_call 응답을 JSON 유효성·스키마 준수·툴 이름 정확도로 채점.
  2. **통제된 벤치마크**: TauBench Verified Airline, GPQA-Diamond를 내부 인프라에서 주기적으로 재실행.
  3. **처리량 지표**: 프로덕션 트래픽의 실시간 토큰/초 측정.
- **성과 수치**: GLM-5·GLM-4.7 tool-call 오류율 각각 88%·80% 감소. DeepSeek V3.2 TauBench 점수 69%→74% 상승.
- **🚨 결정적 인용문(원문)**: "People blame quantization for provider variance. We haven't seen a measurable impact on tool-call quality from quantization alone." — OpenRouter는 자체 텔레메트리로 "양자화가 tool-call 품질 편차의 주범이 아니다"(진짜 원인은 tool-call 파서 구현 차이)라고 **명시적으로 결론** 내림.

## 3. 자기신고(self-report) vs 독립검증(independent verification) — 기능적 차이 정리

| 항목 | OpenRouter `quantizations` 필드 | Auto Exacto | C01 카브아웃(제안 제품) |
|---|---|---|---|
| 시점 | 요청 전(사전 필터) | 라우팅 결정(실시간, 내부용) | 서빙 후(사후 검증) |
| 검증 대상 | 없음 — 사용자가 지정한 조건으로 필터링만 | tool-call 정확성·처리량 (품질 프록시) | **광고된 양자화/모델 가중치 자체**를 참조모델 출력과 통계적으로 비교 |
| 데이터 소스 | 프로바이더 자기신고(추정) | OpenRouter 자체 텔레메트리+벤치마크 (독립적이지만 "품질"이지 "양자화 일치여부"가 목적이 아님) | 참조모델(동일 가중치, 알려진 정밀도로 직접 호스팅) vs 실서빙 응답의 활성화/출력 분포 비교 |
| 결과 공개 여부 | 필터 조건 그대로 사용자에게 노출 | 라우팅 결정에만 내부 반영 — "이 프로바이더가 광고한 양자화와 다르다"는 사용자向 리포트/경보 없음 | 사용자向 "정밀도 점수 + 이탈 경보"가 핵심 산출물 |
| 명시적 입장 | 저하 가능성 인정하나 정량화 안 함 | "양자화는 tool-call 편차의 주범이 아니다"(측정 가능한 영향 없음, 원문) | 정밀도 저하를 정량적으로 측정·경보하는 것이 존재 이유 |

**결론**: 두 기능 모두 "특정 벤더가 광고 스펙과 다른 정밀도로 서빙 중인지 사용자에게 통계적으로 검증·경보"하는 기능이 아니다. OpenRouter는 오히려 자체 데이터로 "양자화는 문제의 핵심이 아니다"라는 상반된 결론까지 공개적으로 내놓았다 — 이는 C01의 핵심 가설(양자화가 품질저하의 주요 원인)에 대한 **직접적 반대신호**로, §8 반증 섹션에서 정면으로 다뤄야 한다.

## 출처
- https://openrouter.ai/docs/guides/routing/provider-selection (WebFetch, 2026-07-05)
- https://openrouter.ai/blog/announcements/auto-exacto/ (WebFetch, 2026-07-05, 게시 2026-03-12, 최신)

## 접근 실패 체크리스트 (규칙1)
- (이번 2단계 조사에서는 접근 실패 없음 — 두 URL 모두 WebFetch 성공)
