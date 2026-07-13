# C32 Stage3 — 독립 VOC 소스 raw 백업 (2026-07-04, WebSearch/WebFetch만)

## 목적
원 소싱(healthcare.digital, ibl.ai — 둘 다 벤더편향)의 약점을 보강하기 위해 벤더블로그가 아닌 독립 소스로 병원 온프레미스 AI 전환 관련 증거를 최소 2-3건 확보.

## 1. Sage Growth Partners — Health IT Purchasing Forecast 2026-2027
- URL: https://hitconsultant.net/2026/03/24/sage-growth-partners-health-it-purchasing-forecast-2026-2027-ai-roi/
- 접근일: 2026-07-04, 접근결과: 성공
- 유형: 독립 시장조사기관(Sage Growth Partners) 서베이, 언론(HIT Consultant) 보도 — 벤더 아님
- 표본: 병원/헬스시스템 C-suite 임원 101명
- 핵심 수치: 41% C-suite가 향후 2년간 자본투자 축소 예상 / 57%가 AI임상솔루션을 최우선 기술과제로 순위(2023년 19%에서 급증) / 85%가 올해 AI예산 증가 응답 / 77%가 ROI를 최우선 구매기준으로 응답(2023년 50%에서 상승)
- **온프레미스 vs 클라우드 전환 언급**: 문서에 명시적 언급 없음(갭)
- 최신성: 2026-03 발행, 12개월 이내 — 최신

## 2. Nutanix — Healthcare Enterprise Cloud Index (8th annual)
- URL: https://www.nutanix.com/blog/why-the-future-of-healthcare-ai-is-hybrid-and-containerized
- 원본 리포트: https://www.nutanix.com/go/8th-annual-healthcare-eci-vertical-report
- 접근일: 2026-07-04, 접근결과: 성공
- 유형: 벤더(Nutanix, 하이퍼컨버지드 인프라 공급사)가 스폰서한 대규모 서베이 — **C32의 직접 경쟁사는 아님**(인프라 하드웨어 벤더, 온프레미스 전환지원 컨설팅과는 다른 레이어)이나 벤더편향 가능성 있어 주의 인용
- 핵심 수치: 88% 헬스케어IT리더가 "현재 인프라가 온프레미스AI 준비 안 됨" 인정 / 86%가 AI를 컨테이너 채택의 주 동인으로 인식 / 83%가 "섀도우AI"(비IT부서 자체 AI도입)가 데이터주권·컴플라이언스를 위협한다고 응답(79%가 섀도우AI 실재 인정) / 78%가 VM+컨테이너 혼합 운영
- 발행일: 2026-06-24 — 최신(12개월 이내)
- 시사점: "온프레미스 전환 자체의 수요"는 실재하나(인프라 미준비 인정 88%), 이게 "전환지원 서비스"에 대한 지불의사로 직결되는지는 불명

## 3. Deloitte — Research Engineer, Post-Training & SLMs, Healthcare AI (채용공고)
- URL: https://apply.deloitte.com/en_US/careers/JobDetail/Research-Engineer-Post-Training-Small-Language-Models-SLMs-Healthcare-AI/355692
- LinkedIn 미러: https://www.linkedin.com/jobs/view/research-engineer-%E2%80%94-post-training-small-language-models-slms-healthcare-ai-at-deloitte-4426726775
- 접근일: 2026-07-04, 접근결과: 성공(WebSearch 요약)
- 유형: 실제 채용공고 — 독립 1차 증거, 벤더블로그 아님
- 내용: Deloitte가 Llama/Qwen/Mistral/DeepSeek 등 오픈웨이트 모델 기반 헬스케어 특화 SLM을 "온프레미스 및 클라우드-하이브리드 배포"용으로 post-training하는 리서치 엔지니어 채용 중. PHI/HIPAA 데이터핸들링, 임상 등급 평가 프레임워크 포함.
- 배경: Deloitte "AI-first" 헬스케어 이니셔티브에 $1B 커밋 투자(별도 WebSearch로 교차확인, 정확한 $1B 수치는 Deloitte 공식페이지에서 직접 재확인 필요 — 갭)
- **경쟁 리스크 신호**: 이는 C32가 하려는 것과 정확히 같은 작업(헬스케어 조직 대상 온프레미스/하이브리드 LLM 전환)을 Big-4 컨설팅펌이 자체 자본으로 이미 실행 중이라는 강한 반증

## 4. OpenAI — Manager, AI Deployment Engineering (Health & Life Sciences) 채용공고
- URL: https://openai.com/careers/manager-ai-deployment-engineering-health-and-life-sciences-seattle/
- 접근일: 2026-07-04, 접근결과: 성공(WebSearch 요약)
- 유형: 채용공고 — 1차 증거
- 내용: OpenAI가 헬스시스템의 "실험→프로덕션 전환"을 돕는 배포엔지니어 팀을 이끌 매니저 채용. HIPAA/FDA 규제환경에서 안전/컴플라이언스 프레임워크 구축 명시.
- **경쟁/빅테크 로드맵 겹침 신호**: OpenAI 자체가 헬스시스템 대상 전담 배포지원 조직을 구축 중 — C32가 노리는 "전환 지원" 역할을 빅테크가 자사 클라우드 제품 중심으로 직접 흡수하는 정황(단, 온프레미스 자체보다는 자사 클라우드/하이브리드 배포 지원 성격이 강함 — 온프레미스 국한 여부는 갭)

## 5. IncludedHealth "Wordsmith" — ZenML LLMOps Database 사례 (제3자 애그리게이터, 벤더 아님)
- URL: https://www.zenml.io/llmops-database/building-a-comprehensive-llm-platform-for-healthcare-applications
- 접근일: 2026-07-04, 접근결과: 성공
- 유형: 제3자 LLMOps 사례DB(ZenML), IncludedHealth 자체 발표 내용을 정리 — 벤더가 아닌 독립 애그리게이터가 정리한 실제 헬스케어 조직 사례
- **핵심 반증 신호(중요)**: IncludedHealth는 2023년 초 "HIPAA 준수 클라우드LLM 접근이 지연될 것"으로 예상해 처음엔 파인튜닝+셀프호스팅으로 방향을 잡았으나, Google Cloud VertexAI가 예상보다 빨리 적절한 보안통제를 갖추고 출시되자 **6개월 내로 셀프호스팅을 포기하고 클라우드(OpenAI/GCP VertexAI/AWS Bedrock 3개 프로바이더) 중심 아키텍처로 전환**. 즉 실제 헬스케어 조직이 "온프레미스 전환"이 아니라 "온프레미스에서 클라우드로 되돌아간" 역방향 사례.
- 시사점: 온프레미스 전환 수요가 SaaS→인하우스 방향으로 항상 흐르는 게 아니라, 클라우드 벤더의 HIPAA 대응 속도가 빨라지면서 반대 방향(인하우스→클라우드)도 실재. C32의 "SaaS→인하우스 전환 흐름"이라는 전제 자체가 일방향이 아님을 보여주는 독립 반증 DP.

## 6. AirgapAI(Iternal Technologies) — 헬스케어 전용 랜딩페이지 (직접 경쟁사 증거)
- URL: https://iternal.ai/ai-for-healthcare-hipaa
- 접근일: 2026-07-04, 접근결과: 성공
- 유형: 벤더 자사 페이지지만 "경쟁사 실존 증거"로서 중요(VOC로는 안 씀, Method D 재확인용)
- 내용: AirgapAI가 이미 "PHI never leaves your network", 2,800+ 사전제작 워크플로우(임상문서화·환자커뮤니케이션·사전승인 포함), Blockify 기반 "78x more accurate than RAG", 다중에이전트("Entourage Mode") 제공. Microsoft Copilot/Google Cloud Healthcare AI/AWS HealthLake/Epic AI/Nuance DAX 대비 포지셔닝. $697/user 1회성 라이선스.
- **중요도**: C31(저비용 에어갭 배포, AirgapAI가 이미 점유)의 Method D 킬 근거였던 바로 그 벤더가, 정확히 C32가 노리는 헬스케어 온프레미스 전환 니치에 이미 특화 제품을 출시해 놓았음. C31 킬게이트 당시 "Intel 공식 파트너+Dell/AWS 파트너=빅테크 로드맵 겹침"으로 기록됐던 바로 그 위험이 C32에도 직접 적용됨. **원 Method D PASS 판정(C29-C32 일괄, Hathr/John Snow Labs/MS·AWS·Google만 확인)이 AirgapAI를 놓친 것으로 확인 — 재검토 필요.**

## 7. John Snow Labs — 가격 구조 (부트스트랩 경쟁사, 참고용)
- 검색 결과: 정확한 온프레미스 가격 비공개(견적제), AWS Marketplace 클라우드가는 $1.86~$253.56/hr. Healthcare/Finance/Legal 등 고규제산업에서 온프레미스 배포가 일반적이라고 자사 설명.
- 시사점: 이미 다년간 헬스케어 온프레미스 NLP/LLM으로 매출을 내는 부트스트랩 경쟁사가 실존 — WTP 자체는 입증되나 그 WTP를 이미 이 회사가 흡수 중.

## 접근 실패/미확인 체크리스트 (규칙1)
- [ ] Deloitte 헬스케어 AI $1B 투자 — 정확한 출처(Deloitte 공식 자료) 직접 확인 실패 — WebSearch 요약 정보로만 확인, 원문 1차 확인 필요 — 2026-07-04
- [ ] r/healthIT, r/HealthInformatics 등 Reddit 커뮤니티의 온프레미스 전환 불만 스레드 — WebSearch로 직접 발견 못함(검색엔진 Reddit 인덱싱 한계 가능성, CLAUDE.md 규칙2 대상) — 2026-07-04
- [ ] AirgapAI 실제 헬스케어 고객사명·트랙션(고객수) — 랜딩페이지 마케팅 문구만 확인, 실고객 사례 미확인 — 2026-07-04
