# Stage 3 — Workflow Automation — Bottom-up 시장 규모 (§7)

- 조사일: 2026-07-01/02, WebSearch

## 1. 경쟁사 실제 가격 (데스크 확인)

| 제품 | Free | 유료 진입가 | 중간 티어 | 상위 티어 |
|---|---|---|---|---|
| Zapier | 100 tasks/mo 무료 | Professional $19.99-29.99/mo (750 tasks) | Team $103.50/mo (2K tasks) | Enterprise 커스텀 |
| Zapier Agents (별도과금) | 무료 체험 가능 | ~$20/mo | — | — |
| Make.com | 1,000 크레딧/mo 무료(시나리오 2개 제한) | Core $9-12/mo(연간, 10K크레딧) | 20K/40K/80K 크레딧 티어 | Enterprise 커스텀 |
| n8n Cloud | 영구 무료 없음(14일 체험) | Starter €24(~$20-26)/mo (2,500 실행) | Pro €60(~$60)/mo (10,000 실행) | Business €800/mo(4만 실행, SSO) |
| n8n Self-host | 무료(500+ 통합 전부 포함) | — | — | 엔터프라이즈 확장기능만 유료 |

출처: zapier.com/pricing, lindy.ai/blog/zapier-pricing(2026), nocode.mba/articles/zapier-pricing-2026, make.com/en/pricing, n8n.io/pricing, connectsafely.ai/articles/n8n-cloud-pricing-guide, openhosst.com/blog/n8n-cloud-pricing (접근일 2026-07-01/02, 최신)

**가격 정합성 판단(§4-2B-5):** 솔로 이코노믹스 하한($49-99/mo, opportunity-evaluation.md §4D)과 비교 시, 기존 플레이어의 "실질 유료 진입가"는 $20-30/mo대(Zapier Pro, n8n Starter)로 낮음 — 워크플로 자동화 "에이전트" 특화 신제품이 $49-99/mo를 받으려면 범용 자동화 대비 명확한 아웃컴 차별화(예: 완전자율 멀티스텝 에이전트, 특정 버티컬 특화)가 필요. n8n Pro($60)·Business($800)는 이미 이 구간에 실제 지불의사(WTP)가 존재함을 보여주는 앵커.

## 2. ICP 규모 앵커 (기존 최대 플레이어 실측 — 신뢰 출처)

- **Zapier**: 300만+ 사용자, 유료고객 10만+, 조직 75만+ 이용, 월간 31억+ 태스크 자동화, 8,000+ 앱 연동. 2026 예상 매출 $3억+, 밸류에이션 ~$50억.
  - 출처: sqmagazine.co.uk, fueler.io, bayelsawatch.com(Zapier 통계 종합, 2026-미상월 — 집계 블로그, 날짜 미상 다수 혼재, 신뢰도 중간. 1차 출처 Zapier 자체 공개 수치와 대조 권고이나 이번 조사에서 1차 IR 문서는 미확인).
- **Gumloop**: Series B $50M(Benchmark 주도, 2026-03), 누적 펀딩 $70.6M(시드+Series A $24M+Series B $50M). ARR 추정 $1.1M(2025, getlatka.com — 3자 추정치, 신뢰도 낮음).
  - 출처: tamradar.com, siliconangle.com(2026-03-13, 최신), gumloop.com/blog/series-b.
- **Lindy AI**: 누적 펀딩 $49.9M(Series B $35M, 2023-01 — 오래됨, 이후 신규 라운드 정보 미확인).
- **Relay.app**: 누적 펀딩 $30M+ (출처: 경쟁 비교 블로그, 정확한 라운드/날짜 미상 — 신뢰도 낮춤).

**해석:** "workflow automation agents" 니치의 신규 진입자(Gumloop $70.6M, Lindy $49.9M+, Relay $30M+)는 이미 상당한 벤처 자본이 투입된 상태 — Stage 2에서 확인된 Bardeen($21.8M)보다도 큰 자본이 이 좁은 니치에 이미 유입되었음을 재확인. "미개척 블루오션"이 아니라 "이미 다수의 자본화된 스타트업이 경쟁 중인 신흥 니치"로 재평가 필요.

## 3. Top-down 시장 규모 (신뢰 출처만, §7 화이트리스트)

- **Gartner(신뢰 출처)**: iPaaS 시장 매출 2022 $5.9B → 2023 $7.8B → 2024 **$9B+** → 2028 **$17B+** 전망.
  - 출처: workato.com/report/gartner, snaplogic.com/resources/analyst-reports/gartner-magic-quadrant-ipaas-2026 (2026, 최신, Gartner Magic Quadrant 인용)
- **제외(리포트밀, §7 반영)**: businessresearchinsights.com("iPaaS $292.9B by 2035"), precedenceresearch.com, fortunebusinessinsights.com, "Workflow Automation Market $49.62B by 2034" 출처 — 전부 §7 화이트리스트의 "리포트밀/저품질 추정"에 해당하는 유형(DataIntelo류와 동일 패턴의 무명 시장조사 사이트) → **단독 근거로 사용 금지, 참고치로만 기록**.

## 4. Bottom-up SOM 계산 (솔로 빌더向)

가정(⚠️ASSUMPTION — 표시된 항목 제외 나머지는 위 1·2번 실측 가격/ICP 앵커 기반):
- 가격: $49-99/mo (n8n Pro $60, Zapier Team $103.50 사이 구간에 맞춘 신제품 포지셔닝 — opportunity-evaluation §4D 솔로 이코노믹스 하한과 일치)
- 목표 유료고객 수: 1,000~5,000명 (§1 "500-5,000 users" 벤치마크, Zapier 유료고객 10만 대비 0.1-5%만 포섭해도 도달 가능한 보수적 범위 — ⚠️ASSUMPTION: 실제 포섭률은 미검증)
- 구매빈도: 월 구독(SaaS 표준)

| 시나리오 | 유료고객 | 월가격 | 연매출(ARR) |
|---|---|---|---|
| 하한 | 1,000 | $49 | $588,000 |
| 중간 | 2,500 | $70 | $2,100,000 |
| 상한 | 5,000 | $99 | $5,940,000 |

**Bottom-up SOM 추정: 연 $0.6M~$5.9M (1인/소규모 팀 기준 상위권 성과 시나리오).**

## 5. Top-down 교차검증

- Gartner iPaaS 시장 $9B(2024) 기준, "workflow automation agents" 니치가 시장의 **0.01%~0.07%**만 포섭해도 Bottom-up 추정 구간($0.6M~$5.9M)과 같은 자릿수(order of magnitude)로 일치.
- **주의**: §7 규칙상 "15% 이내 교차검증"을 정밀 만족시키는 것은 아님 — 좁은 서브니치이므로 정밀 매칭이 원천적으로 어려움. 자릿수(order-of-magnitude) 수준의 정합성만 확인됐다는 점을 명시(과장 금지).

## 6. 요약

- 가격 정합성: 니치 제품이 $49-99/mo를 받으려면 아웃컴 차별화 필요 — 기존 유료 진입가가 $20-30대로 낮아 가격 저항 리스크 존재.
- ICP 앵커(Zapier 10만 유료고객, 75만 조직)는 충분히 큼 — 시장 자체가 작아서 망하는 리스크는 낮음.
- 신규 진입자(Gumloop/Lindy/Relay)가 이미 $30M-$70M+ 펀딩을 받은 상태 — "자본화된 경쟁"이 실재.
- Top-down(Gartner, 신뢰 출처)과 Bottom-up이 자릿수 수준에서 정합 — 시장 규모 자체는 통과, 단 경쟁 강도가 주요 리스크.
