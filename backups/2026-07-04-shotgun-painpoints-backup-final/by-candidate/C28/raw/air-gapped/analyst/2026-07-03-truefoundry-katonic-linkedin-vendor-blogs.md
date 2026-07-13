# Vendor blog raw extracts — air-gapped AI deployment pain points
접근일: 2026-07-03

## TrueFoundry — "Air-Gapped AI: Deploying LLMs in Defense & Regulated Finance"
URL: https://www.truefoundry.com/blog/air-gapped-ai-deploying-enterprise-llms-in-highly-regulated-industries
날짜: 미상 (블로그, 벤더 콘텐츠 — TrueFoundry는 MLOps/LLM infra 벤더, 자사 솔루션 판촉 목적)

- "Most enterprise deployments that call themselves 'isolated' have a NAT gateway" — 진짜 air-gap과 단순 격리의 혼동
- 팀들이 air-gapped 시스템 인수 시 운영비용을 2-3배 과소평가
- 5가지 반복 아키텍처 누수 실패 모드:
  1. SDK 텔레메트리 (boto3, google-cloud, azure-sdk가 초기화 시 벤더 엔드포인트로 텔레메트리 전송, 명시적 설정 없이도)
  2. 토크나이저 자동 다운로드 (HuggingFace 기본 다운로드 시도 → 배포 몇 주 후 파드 재시작 실패)
  3. 런타임 이미지 풀 (로컬 미러 대신 외부 레지스트리 참조 → air-gap 위반)
  4. 인증서 갱신 자동화가 기본적으로 공개 CA(Let's Encrypt) 사용 → 3개월 후 엔클레이브 밖 접근
  5. NTP/DNS 누수 — 시간동기화·DNS 해석이 "isolated" 네트워크임에도 공개 엔드포인트에 도달
- 타임라인/리소스 부담: 인가(accreditation) 1-2개월, 스테이징 검증 3-4개월, 프로덕션 설치+정식 리뷰 5-6개월. 단일 워크로드에 전담 엔지니어 3-5명 필요.
- 프론티어 모델(Claude, GPT-4) 사용 불가 — 로컬 GPU 위의 자체호스팅 오픈소스 모델로 제한됨. 프론티어 추론 필요 워크로드는 air-gapped 자세와 대체로 호환 불가.
- ⚠️ 벤더 콘텐츠(자사 인프라 제품 판촉) — 자발적 커뮤니티 불만 아님. 구체적 실제 사례/기업명 없음.

## LinkedIn (DreamFactory 저자) — "Government and Defense: Air-Gapped LLM Data Access"
URL: https://www.linkedin.com/pulse/government-defense-air-gapped-llm-data-access-dreamfactory-swyse
날짜: 미상

- "The difference between 'on-premise' and 'air-gapped' is not just network topology. It is a fundamentally different operational model" (Katonic AI 인용)
- 모델 가중치(10GB-400GB)는 USB/광학미디어를 통한 암호화 오프라인 전송 + chain-of-custody 프로토콜 필요
- Stuxnet 사례 언급 — air-gapped 시스템도 오염된 USB로 감염 가능했던 역사적 전례
- 라이선스 검증을 위해 "phone home" 시도하는 플랫폼들이 격리 환경에서 조용히 실패(silent failure)
- 레거시 시스템 통합: 국방 기관이 현대 AI 통합을 염두에 두지 않은 수십년 된 데이터베이스와 연결하는 데 어려움
- 컴플라이언스: ITAR, SOC 2, HIPAA, GDPR 준수 요구, GDPR 위반 시 글로벌 연매출 4%까지 벌금
- 7년 감사추적(audit trail) 보존 요구
- 모든 업데이트는 암호서명된 물리 미디어로만 전달
- "2026 DoD directive: AI vendors must deploy latest models within 30 days of public release as procurement requirement" — ⚠️출처 불명확/미검증, 단일 벤더블로그 주장, 별도 1차 출처 확인 안됨. 최신성/사실성 낮음으로 표기.
- ⚠️ 벤더 콘텐츠(DreamFactory — API/데이터 접근 게이트웨이 벤더). 자발적 불만 아님.

## iternal.ai — "Best AI for Air-Gapped Environments (2026) — SCIF & Classified"
URL: https://iternal.ai/best-ai-air-gapped-environments
날짜: 2026 (벤더 비교 콘텐츠 — iternal.ai 자사 포함 경쟁 비교글)

- 비용: AirgapAI $697 ~ Palantir/Azure disconnected "$5M+ annual"
- Azure OpenAI Disconnected: "extremely expensive for true air-gap"
- Palantir AIP: "extremely expensive ($5M+ typical)", "heavy consulting requirements", "12-18 months" 구현
- Azure: "complex deployment requirements", "6-12 months" 구현, "long procurement cycles (6-12 months)"
- AWS: "complex security configurations", "3-6 months"; AWS Bedrock은 "not truly air-gapped (network-isolated, not disconnected)" — 즉 벤더 자칭 "air-gap"과 실제 불일치하는 사례
- IBM watsonx: "complex licensing structure"
- Hugging Face: "significant ML expertise" 필요, "no out-of-the-box enterprise features"
- ⚠️ 벤더 비교 콘텐츠 — iternal.ai 자사 솔루션 판촉이 목적이라 경쟁사 폄하 편향 가능성 있음. 정량 수치(비용/기간)는 출처 재검증 필요.

## LLM.co — "The Struggles & Opportunities in On-Prem LLMs"
URL: https://llm.co/blog/on-prem-llm-difficulty
날짜: 2026-02-06 (12개월 이내, 최신)

- "GPUs are expensive, loud, power-hungry, and hard to source" — 사무실 환경 배치 시 소음/발열 문제로 어려움
- 온프레미스는 클라우드 대비 트래픽 급증/동시사용자 대응 탄력성 부족, 조직들이 오케스트레이션 오버헤드 과소평가
- "Most vendors don't provide out-of-the-box orchestration" — 임베딩모델·RAG파이프라인·벡터DB·UI 수동 구성 필요
- "On-prem = secure" 위험한 가정 — 제로트러스트·접근통제·모니터링 별도 구현 필요
- 컴플라이언스 문서화 부담: 자동화된 감사 시스템 없이는 HIPAA/GDPR 준수 증빙이 어려움
- 언급된 업종: 법무(고객기밀), 헬스케어(PHI), 은행/금융기관(AML·KYC·데이터거주요건), 정부/국방(국가안보 컴플라이언스)
- ⚠️ 벤더 콘텐츠(LLM.co 자사 온프렘 LLM 서비스 판촉)
