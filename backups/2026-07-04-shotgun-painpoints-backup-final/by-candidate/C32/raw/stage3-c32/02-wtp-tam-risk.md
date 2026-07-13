# C32 Stage3 — WTP·TAM·리스크게이트 raw 백업 (2026-07-04)

## WTP 유사가격 사례
- Hathr AI: $45/mo(개인/소규모), FedRAMP High GovCloud, Claude 기반 — https://www.hathr.ai/ (접근 성공)
- John Snow Labs: 온프레미스 가격 비공개(견적제), 클라우드 AWS Marketplace $1.86~253.56/hr — https://aws.amazon.com/marketplace/pp/prodview-kz47umgfezydo (접근 성공)
- AirgapAI(헬스케어 특화): $697/user 1회성 퍼페추얼 라이선스 vs 클라우드경쟁사 Microsoft $30/user/mo, Nuance DAX $199/provider/mo — https://iternal.ai/ai-for-healthcare-hipaa (접근 성공)
- 일반 HIPAA LLM 구축비용: "$30/user/month(클라우드) ~ $697 1회성(AirgapAI)" 범위 — https://www.budventure.technology/blog/cost-to-build-hipaa-compliant-ai-agents-2026 (WebSearch 요약, 원문 직접 미확인 — 갭)

## TAM 데스크 추정 (바텀업, §7 화이트리스트 소스)
- 미국 병원 총수: 6,093개(2026 AHA Fast Facts, 2024 AHA Annual Survey 기반) — https://www.aha.org/statistics/fast-facts-us-hospitals (접근 성공, 신뢰 소스=AHA 산업협회)
  - 커뮤니티병원 5,121개(비영리 58%/영리 24%/공공 18%)
- 리포트밀 출처(Grand View Research/MarketsandMarkets/Fortune Business Insights/Precedence Research)의 "헬스케어AI시장 2026년 500억~613억불" 수치는 §7 화이트리스트 기준 리포트밀 단독출처로 신뢰 불가 — 참고만 하고 결론 근거로 사용 안 함
- 바텀업 계산(⚠️ 가정 다수): 온프레미스 전환에 실질적으로 예산을 쓸 수 있는 세그먼트 ≈ 대형/중형 헬스시스템(병상 200+ 또는 IT예산 충분) 추정 상위 20~30% ≈ 1,200~1,800개 병원(또는 400~600개 헬스시스템 단위) / 1회성 전환지원 프로젝트 단가 $50k~$250k(컨설팅 사례 범위 참고) / 연간 침투율 1~2%(엔터프라이즈 세일즈 특성상) → 연 5~15개 계약 × $100k(중간값) = $0.5M~$1.5M/년 잠재 매출. 이는 이미 이 세그먼트를 Deloitte(Big-4, $1B 투자)·John Snow Labs(다년 트랙레코드)·AirgapAI(Intel/Dell파트너)가 나눠 갖고 있는 시장.
  - 이 추정 자체가 ⚠️ ASSUMPTION(가격·침투율 데스크 가정, 1차 검증 없음)

## 리스크게이트 (§5)
### 5A 블랙스완
1. 단일플랫폼 70%+ 의존 — 해당없음(오픈웨이트 모델 기반 서비스형 가정 시)
2. **빅테크 로드맵 겹침 — PARTIAL~FULL HIT**: AirgapAI(Intel 공식파트너, Dell/AWS 파트너)가 헬스케어 온프레미스 전용 제품(2800+워크플로우)을 이미 출시. Deloitte($1B 헬스케어AI 이니셔티브)가 정확히 같은 "온프레미스+하이브리드 SLM" 작업을 자체 자본으로 수행 중. OpenAI가 헬스시스템 전담 배포엔지니어링 매니저 채용. 이 셋을 합치면 "온프레미스 전환지원"이라는 좁은 각도 전체가 이미 겹쳐있어 세그먼트 일부만 노출되는 partial hit이 아니라 거의 전체 세그먼트가 노출된 것으로 판단.
3. EU AI Act 금지목록 — 해당없음(금지목록은 사회신용점수 등, 헬스케어AI 일반은 해당 안됨. high-risk 의무는 2027-12-02까지 유예)
4. 의존 API 가격인상 시 마진≤0 — 오픈웨이트 셀프호스팅 전제면 낮은 리스크(플러스 요인)
5. 모델폐기 리스크 — 오픈웨이트 자체호스팅이면 낮은 리스크(플러스 요인)

### 5B API의존성
낮음(오픈웨이트 자체호스팅 가정 시) — 이 항목은 C32에 유리하게 작용하나 경쟁공백/빅테크겹침 항목의 결함을 상쇄하지 못함

### 5C 규제분류 — CLAUDE.md 지시대로 문구 그대로 적용
"Hiring / credit / healthcare / insurance AI = high risk → avoid, OR compliance itself becomes the moat." 헬스케어는 명시적으로 high risk 분류. "compliance itself becomes moat" 예외를 적용하려면 컴플라이언스 수행 자체가 경쟁사 대비 방어력이 되어야 하는데, 이미 John Snow Labs(수년 트랙레코드)·AirgapAI(Intel파트너 인증)·Big Tech(BAA공식제공)가 컴플라이언스를 이미 상품화해서 판매 중이므로 "컴플라이언스=모트" 논리가 성립하지 않음 → **avoid 쪽으로 판정**.

### 5D 방어력 로드맵(Motte-and-Bailey)
Bailey(빠른진입): 가능하나 이미 여러 진입자가 선점. Motte(사후강화): 워크플로우 임베딩·데이터축적·생태계통합 전부 엔터프라이즈 헬스IT 세일즈사이클(12-18개월+)과 EHR(Epic 등) 기존 관계에 의존 — 솔로빌더가 쌓기 매우 어려움. 로우 스코어.
