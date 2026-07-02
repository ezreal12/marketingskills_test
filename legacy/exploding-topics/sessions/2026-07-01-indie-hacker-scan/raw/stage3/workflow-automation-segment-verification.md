# Workflow Automation — 고객 세그먼트 실측 검증 (규칙4 라운드5 검증 지적 반영)

지적: "SMB·크로스플랫폼 세그먼트는 절연"이라는 주장이 synthesis.md 자기인용에 불과했고 실제 WebSearch 근거가 없었음(4개 raw 파일 전수 grep 0건). 아래는 오케스트레이터가 직접 WebSearch로 검증하고 즉시 백업한 실제 근거.

## 검색: "Zapier customer base SMB small business vs enterprise 2026" — 2026-07-02 접근

핵심 확인 사실:
- Zapier 고객 구성: 소기업(1-10인) 49.9%, 11-50인 밴드가 스위트스팟(17.0%). **55%가 50인 미만(<50 employees), 36% 중견, 9%만 대기업(>1000인)**.
- 매출 기준: **76%가 $50M 미만 매출**, 7% 대기업(>$1000M), 7% 중견.
- Enterprise 세그먼트는 고객 수 기준 5%에 불과하나, 매출 기준으로는 30%를 차지(평균 계약액 $75,000+/년) — 소수지만 고가치 세그먼트로 존재.
- 출처: fueler.io/blog/zapier-usage-revenue-valuation-growth-statistics, sacra.com/research/zapier-netflix-productivity (2026, 최신)

## 검색: "n8n Bardeen Gumloop target customers SMB startups vs enterprise" — 2026-07-02 접근

핵심 확인 사실:
- **n8n**: "파워유저·개발자 픽, 특히 셀프호스팅" — 기술팀 대상, 엔지니어링 역량 있는 팀이 선택.
- **Gumloop**: 마케터·오퍼레이터·스타트업 대상("속도 우선, 인프라 관리 부담 최소화")이나, **Instacart·Shopify 같은 엔터프라이즈 고객도 확보**(완전히 SMB 전용은 아님).
- **Bardeen**: "Chrome-first, 개인 대상" — 팀 자동화보다는 개인 생산성 도구.
- 출처: marketermilk.com/blog/gumloop-vs-n8n, gumloop.com/blog/n8n-alternatives (2026, 최신)

## 결론 (정직한 평가 — 완전한 분리가 아니라 "predominant" 세그먼트 차이)
증거는 "SMB/기술팀/개인이 이 카테고리의 압도적 다수(고객 수 기준 55-91%)"를 지지하나, **완전한 세그먼트 분리는 아니다** — Zapier·Gumloop 둘 다 실제 엔터프라이즈 고객을 보유하며 Zapier는 엔터프라이즈에서 매출의 30%를 얻는다. 따라서 "MS/Google의 엔터프라이즈 번들링이 이 후보의 세그먼트와 완전히 무관하다"는 강한 주장은 과장이며, **"고객 수 기준으로는 압도적 다수가 절연되나, 매출·전략적 고가치 고객 기준으로는 겹침이 존재"**로 정정하는 것이 정확하다.
