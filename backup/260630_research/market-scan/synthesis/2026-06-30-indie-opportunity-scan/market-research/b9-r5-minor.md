# B9 — Phase 1 Round 5 Minor 결함 해소 조사 (R5-6 ~ R5-9)

- 작성일: 2026-06-30
- 조사자: WebSearch 에이전트 (b9)
- 목적: Phase 1 Round 5 FAIL 중 Minor 4개 결함(R5-6~R5-9) 해소

---

## R5-6: Zeffy 경쟁사 가격 (Givebutter, Aplos)

### Givebutter 가격
출처: https://givebutter.com/pricing (2026년 G2 리스팅 확인)

**무료 티어 (Free)**
- 플랫폼 수수료 0% (팁 활성화 시)
- 팁 비활성화 시 3% 플랫폼 수수료 부과
- 기능: 무제한 사용자·연락처·이메일 발송·모금 캠페인
- 결제 처리 수수료는 도너가 커버 (Givebutter Guarantee)
- 2025년 9월 이후 신규 계정에 새 표준 가격 적용

**Givebutter Plus (유료 프리미엄)**
- 시작가: $29.99/월 (250 연락처)
- 1,000 연락처 및 2,500 연락처 티어도 존재
- 추가 기능: 자동화 워크플로우, SMS 메시징, 직접 우편 통합, 커스텀 리포트

**수익 모델 특징**: 도너가 팁을 자발적으로 내는 구조로 비영리가 0원 부담 → 경쟁자 차별화 어려움

### Aplos 가격
출처: https://www.aplos.com/pricing (TrustRadius, GetApp 확인)

| 플랜 | 월 가격 | 주요 기능 |
|------|---------|----------|
| Lite | $79/월 | 펀드 회계, 기부 추적, 온라인 기부 폼, 재무 리포트 |
| Core | $129/월 | Lite + 추가 기능 |
| Advanced | $189/월 | Core + 예산 편성(펀드/프로젝트/부서), 고정 자산 추적 |
| Enterprise | $229/월~ | 맞춤형 솔루션, 영업팀 문의 |

**무료 체험**: 15일 무료 트라이얼 (신용카드 불필요)
**특별 혜택**: 창업 1년 이내 교회·비영리 → 6개월 무료
**프로모션**: 신규 고객 $39.50~$49.50/월 할인 가능

### 1인 빌더 판단 (R5-6 / Zeffy/비영리 결제 특화)
**❌ 비추천**
Givebutter가 완전 무료(팁 모델)로 시장을 선점했고, Aplos는 회계 특화 SaaS로 자리 잡음. Zeffy 자체도 무료 모델. 1인 빌더가 가격이나 기능으로 차별화할 여지 없음; 비영리 결제는 신뢰·규정 준수 요건이 높아 진입 장벽 높음.

---

## R5-7: Relevance AI — AI 에이전트 플랫폼 시장 규모

### 독립 리서치 기관 수치

**Grand View Research** (출처: https://www.grandviewresearch.com/industry-analysis/ai-agents-market-report)
- 2025년 AI 에이전트 시장: **USD 7.63 billion**
- 2026~2033 CAGR: 49.6%
- 2033년 예상: USD 182.97 billion

**MarketsandMarkets** (출처: https://www.marketsandmarkets.com/Market-Reports/ai-agents-market-15761548.html)
- 2025년 AI 에이전트 시장: **USD 7.84 billion**
- 2030년 예상: USD 52.62 billion
- CAGR: 46.3%

**결론**: 두 독립 리서치 기관 모두 2025년 AI 에이전트 시장을 약 $7.6~7.8B로 추정하며 일치. 2030년까지 CAGR 46~49% 초고속 성장 전망.

### 1인 빌더 판단 (R5-7 / Relevance AI / No-code AI 에이전트 플랫폼)
**⚠️ 조건부**
시장 규모 $7.8B(2025)로 확인됨. 단, Relevance AI, Make.com, Zapier, n8n 등 수평적 플랫폼과 직접 경쟁은 불가. 특정 수직 산업(예: 법률 사무소용 AI 에이전트 빌더, 소형 클리닉 예약 자동화 등) 특화 시 1인 빌더 진입 가능성 있음.

---

## R5-8: Kea AI 시장 규모 — 독립 출처 교체

### 문제 요약
기존 "$10B→$49B by 2029" 출처 = Kea AI 자체 블로그 → 독립 출처 불인정

### 독립 제3자 수치 (레스토랑/QSR AI 세그먼트)

**Technavio / Research and Markets (GlobeNewswire, 2025-09-30 발표)**
- AI in QSR Market: 2024~2029 사이 **USD 6.83 billion 성장**
- CAGR: 24.9%
- 출처: https://www.globenewswire.com/news-releases/2025/09/30/3158454/

**Market.us**
- AI in Quick Service Restaurants Market: 2024년 **USD 915.3M** → 2034년 **USD 12,047.8M**
- CAGR: 29.4%
- 출처: https://market.us/report/ai-in-quick-service-restaurants-market/

**Grand View Research (AI Voice Agents — 레스토랑 포함)**
- 2025년 AI 음성 에이전트 시장: **USD 2.54 billion**
- 2026년: USD 3.51 billion
- 2026~2033 CAGR: 39.0%
- 2033년: USD 35.24 billion
- 출처: https://www.grandviewresearch.com/industry-analysis/ai-voice-agents-market-report

### 수치 교체 제안
Kea AI 자사 블로그 수치 삭제 후 아래로 교체:
> "AI in QSR 시장은 2024년 $915M에서 2034년 $12B 규모로 성장 예상, CAGR 29.4% (Market.us, 2025년 최신); AI 음성 에이전트 전체 시장은 2025년 $2.54B → 2033년 $35.24B, CAGR 39% (Grand View Research, 2025)."

⚠️ 주의: Market.us는 중소 리서치 기관으로 Technavio/GVR 대비 신뢰도 다소 낮음. Technavio 수치($6.83B 성장, CAGR 24.9%)를 보조 출처로 병기 권장.

### 1인 빌더 판단 (R5-8 / Kea AI / 레스토랑 음성 AI)
**⚠️ 조건부**
시장 규모 독립 출처 확보 완료. 레스토랑 체인·프랜차이즈 대상은 영업 사이클 길고 의사결정자 복잡 → 1인 빌더에게 어려움. 단, 소형 독립 레스토랑 타겟 특화 OR 음성 AI API 래퍼로 재포지셔닝 시 진입 검토 가능.

---

## R5-9: Tonic AI 경쟁사 가격·반증

### 경쟁사 가격 현황

**MOSTLY AI**
출처: https://www.trustradius.com/products/mostly-ai/pricing, opentools.ai 뉴스
- Free 티어: 일 5 크레딧 (기능 테스트용)
- Team 티어: $3/크레딧
- Enterprise 티어: $5/크레딧
- 월 예상 비용: Team $1,860 / Enterprise $3,100 (사용량 따라 상이)
- 크레딧 = 가상 CPU+GPU 시간 기반 소모

**Syntho**
출처: https://www.syntho.ai/pricing/, Capterra
- 공개 가격 없음 (연 라이선스 기반, 기능별 가격)
- 1년 이상 약정 기반 계약
- 추가 배포당 추가 비용 발생
- 엔터프라이즈 중심 포지셔닝

**Hazy**
출처: aiopsschool.com, Capterra
- 공개 가격 없음 (엔터프라이즈 전용, 문의 필요)
- 투자: $28.3M 시리즈 C (IQ Capital)
- 금융 서비스·NLP 특화

**Tonic AI (Tonic.ai)**
출처: https://www.tonic.ai/pricing, G2, Gartner
- 공개 가격 없음 (영업팀 문의 필요)
- 제품 라인업: Tonic Fabricate(AI 합성 데이터), Tonic Structural(테스트 데이터 관리), Tonic Textual(비정형 데이터 리댁션)
- G2: 고객 서비스 및 직관적 설계 긍정 평가 다수
- 소기업~엔터프라이즈 지원 주장하나 SMB 가격 불명확

### 반증 신호: Gretel AI NVIDIA 인수

출처: TechCrunch, SiliconAngle, Benzinga (2025년 3월 보도)
- NVIDIA가 합성 데이터 스타트업 Gretel AI를 **$320M+에 인수** (2025년 3월)
- Gretel 직원 약 80명 NVIDIA로 편입, NVIDIA 생성형 AI 서비스 스위트에 통합
- 목적: AI 모델 훈련용 합성 데이터 수요 대응, Microsoft·Meta 경쟁

### 반증 신호: 합성 데이터 시장 규모

출처: Fortune Business Insights, Research Nester, Precedence Research, MarketsandMarkets, The Insight Partners

| 출처 | 2025년 시장 규모 |
|------|----------------|
| Fortune Business Insights | USD 603.61M |
| Research Nester | USD 447.16M |
| Precedence Research | USD 584.52M |
| Research and Markets | USD 764.84M |
| The Insight Partners | USD 3.05B (소프트웨어 포함 광의) |

**합의**: 협의 합성 데이터 생성 시장 2025년 약 $450M~$765M — 빠른 성장(CAGR 31%+)이나 현재 규모 소규모.

### 종합 반증 분석

1. **엔터프라이즈 전용**: 모든 주요 경쟁사(Tonic, Syntho, Hazy)가 공개 가격 없음 → SMB 접근 어려움
2. **빅테크 진입**: NVIDIA의 Gretel 인수($320M, 2025.03)로 빅테크가 합성 데이터 시장 직접 진입 확인 → 시장 통합 가속
3. **시장 규모 제한**: 2025년 $450~765M (협의) → 1인 빌더가 공략할 수 있는 볼륨이 작음
4. **MOSTLY AI 유일 가격 공개**: Team $3/크레딧($1,860~+/월) → SMB에게 높은 가격 장벽
5. **가격 불투명성**: 대부분 "영업팀 문의" → 긴 엔터프라이즈 영업 사이클 시사

### 1인 빌더 판단 (R5-9 / Tonic AI / 합성 데이터·개인정보 마스킹)
**❌ 비추천**
시장이 엔터프라이즈 전용으로 고착화, NVIDIA의 Gretel 인수로 빅테크 직접 진입 확인. 합성 데이터 시장 2025년 규모 $450~765M으로 작고 경쟁이 치열. 1인 빌더가 진입하기에는 영업 사이클이 길고 신뢰 요건(규제 준수)이 높음. SMB용 가격 진입점 없음.

---

## 요약표

| 후보 | 결함 항목 | 조사 결과 요약 | 판단 |
|------|----------|--------------|------|
| Zeffy (비영리 결제) | R5-6: 경쟁사 가격 미확인 | Givebutter 무료(팁 모델), Aplos $79~$229/월. 무료 경쟁 심각 | ❌ 비추천 |
| Relevance AI (AI 에이전트 플랫폼) | R5-7: 시장 규모 출처 부족 | GVR $7.63B, MarketsandMarkets $7.84B (2025) — 독립 출처 2개 확보 | ⚠️ 조건부 |
| Kea AI (레스토랑 음성 AI) | R5-8: 자사 블로그 출처만 | QSR AI $915M→$12B CAGR 29.4%(Market.us); AI 음성 에이전트 $2.54B→$35.24B CAGR 39%(GVR) | ⚠️ 조건부 |
| Tonic AI (합성 데이터) | R5-9: 경쟁사 가격·반증 미확인 | 모든 경쟁사 비공개 가격, NVIDIA Gretel 인수($320M), 시장 $450~765M(2025) — 엔터프라이즈 전용 | ❌ 비추천 |

---

## 출처 목록

- Givebutter 가격: https://givebutter.com/pricing
- Givebutter G2: https://www.g2.com/products/givebutter/pricing
- Aplos 가격: https://www.aplos.com/pricing
- Aplos TrustRadius: https://www.trustradius.com/products/aplos-nonprofit-software/pricing
- GVR AI Agents: https://www.grandviewresearch.com/industry-analysis/ai-agents-market-report
- GVR AI Agents Press: https://www.prnewswire.com/news-releases/ai-agents-market-size-to-hit-50-31-billion-by-2030-at-cagr-45-8---grand-view-research-inc-302447060.html
- MarketsandMarkets AI Agents: https://www.marketsandmarkets.com/Market-Reports/ai-agents-market-15761548.html
- AI in QSR Market (GlobeNewswire/Research and Markets, 2025-09-30): https://www.globenewswire.com/news-releases/2025/09/30/3158454/
- AI in QSR Market (Market.us): https://market.us/report/ai-in-quick-service-restaurants-market/
- GVR AI Voice Agents: https://www.grandviewresearch.com/industry-analysis/ai-voice-agents-market-report
- MOSTLY AI 가격 (TrustRadius): https://www.trustradius.com/products/mostly-ai/pricing
- MOSTLY AI 가격 뉴스 (opentools.ai): https://opentools.ai/news/mostly-ais-new-pricing-tiers-what-you-need-to-know
- Syntho 가격: https://www.syntho.ai/pricing/
- Syntho Capterra: https://www.capterra.com/p/219446/Syntho/
- Tonic AI G2: https://www.g2.com/products/tonic-ai/reviews
- Tonic AI 가격: https://www.tonic.ai/pricing
- Gretel NVIDIA 인수 (SiliconAngle): https://siliconangle.com/2025/03/19/nvidia-reportedly-acquires-gretel-320m-strengthen-ai-training-tools/
- Gretel NVIDIA 인수 (TechCrunch): https://techcrunch.com/2025/03/19/nvidia-reportedly-acquires-synthetic-data-startup-gretel/
- 합성 데이터 시장 (Fortune BI): https://www.fortunebusinessinsights.com/synthetic-data-generation-market-108433
- 합성 데이터 시장 (Precedence Research): https://www.precedenceresearch.com/synthetic-data-generation-market
- 합성 데이터 시장 (MarketsandMarkets): https://www.marketsandmarkets.com/Market-Reports/synthetic-data-generation-market-176419553.html
