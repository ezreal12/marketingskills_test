# Method D 조기게이트 — 로컬 LLM 배포툴 펀딩 현황 (r/LocalLLaMA 후보)

- 조사일: 2026-07-02
- 목적: CLAUDE.md 규칙6-3 Method D — 로컬 LLM 배포툴(Ollama, LM Studio, vLLM, llama.cpp 관련 스타트업)에 $10M+ 펀딩을 받은 기존 플레이어가 있는지 확인, 있으면 그 자리에서 킬.

## ET(Exploding Topics) Trending Startups 직접 조회 — 부분 실패

- Playwright로 `https://ko.semrush.com/app/exploding-topics/pro/trending-startups` 접근 성공. 그러나 이 페이지는 텍스트 검색창이 없고 카테고리/펀딩/성장률 드롭다운 필터만 제공 — "Ollama" 등 특정 회사명으로 직접 필터링 불가.
- `https://ko.semrush.com/app/exploding-topics/startup/ollama` 직접 URL 추정 접근 → 404 "This Page Does Not Exist" (slug 불일치, ET DB에 정확히 이 slug로 없음 — DB에 없다는 뜻은 아니고 슬러그 추정 실패).
- `https://ko.semrush.com/app/exploding-topics/pro/search?query=local%20llm` (Trend Analysis) 검색 시도 → "Analyzing Trend Data For 'local llm'" 로딩 화면에서 "Finding Related Trends" 단계에 멈춘 채 40초+ 경과해도 진행되지 않음(앱 오류로 추정). **규칙1 접근실패 대상으로 synthesis.md에 기록.**

## WebSearch 기반 직접 확인 (ET 밖, 그러나 Method D 목적상 신뢰 가능한 공개 자료로 대체 확인)

### LM Studio — **$10M+ 펀딩 확인, Method D 킬 트리거**
- 펀딩: Series B $19.3M, 2025-04-25 발표.
- 투자자: Conviction, FirstMark Capital, Matrix Partners, Torch Capital, Preston-Werner Ventures, Dylan Field(Figma CEO), Google 등(소스마다 투자자 리스트 약간 다름).
- 출처(복수 교차확인, 전부 2026-07-02 접근):
  - https://pitchbook.com/profiles/company/542298-61 (PitchBook, "LM Studio 2026 Company Profile")
  - https://www.crunchbase.com/organization/lm-studio-1f9c (Crunchbase)
  - https://www.cbinsights.com/company/lm-studio/financials (CBInsights)
  - https://www.startuphub.ai/startups/lm-studio ("LM Studio — $19M Raised")
- 회사 정보: 2023년 설립, 뉴욕 브루클린 소재, 2025년 기준 매출 약 $1.8M, 직원 16명.
- **LM Studio는 정확히 이 후보(r/LocalLLaMA 오디언스)가 실사용하는 로컬 LLM GUI 배포툴이며, $19.3M Series B는 규칙6-3 Method D 킬 기준($10M+) 초과.**
- ⚠️정정(규칙4 검증 라운드1 지적 반영, 2026-07-02): 2025-04-25 → 오늘(2026-07-02)까지 약 14개월 2주 경과, **규칙3 기준 12개월 초과로 "오래됨"**(최초 기재 "최신"은 오류). 유효성 재확인(2026-07-02 WebSearch 재검색): 2026년 현재까지 추가 라운드(Series C 등) 없음, Series B $19.3M이 여전히 최신 확정 라운드로 확인됨(PitchBook/Crunchbase/CBInsights/getlatka 재대조) — 날짜는 오래됐으나 "$10M+ 펀딩 존재"라는 사실 자체는 여전히 유효.

### Ollama — 펀딩 정보 출처 간 불일치(참고용, 판정에 영향 없음)
- 일부 소스(trysignalbase.com, leadsontrees.com)는 "$125K pre-seed, 2025-04"라고 보도하나, 다른 소스(getlatka.com)는 "$500K, 2021-01 Convertible Note"라고 서술 — 서로 다른 라운드/시점을 지칭하는 것으로 보이며 신뢰도 낮은 애그리게이터 간 불일치. TechCrunch가 Ollama를 "2024년 가장 핫한 오픈소스 스타트업"으로 선정했다는 사실은 확인되나(techcrunch.com/2025/03/22/the-20-hottest-open-source-startups-of-2024/), 정확한 총 펀딩액은 이번 조사로 확정하지 못함. **날짜/금액 모두 불확실 — 참고용으로만 기재, Method D 판정은 LM Studio 단독으로 이미 충분히 트리거됨.**

### vLLM / llama.cpp
- vLLM은 UC Berkeley Sky Computing Lab 발(發) 오픈소스 프로젝트로 출발, 현재 vLLM Project(PyTorch Foundation 산하)로 재단화 — 전통적 의미의 "스타트업 펀딩 라운드" 대상이 아님(별도 상업 스타트업 확인 안 함, 시간 제약으로 미조사).
- llama.cpp는 개인(Georgi Gerganov) 주도 오픈소스 프로젝트, 회사가 아님 — Method D 대상 아님.
- **이 둘은 규칙1 체크리스트에 "미조사"로 기록(시간 제약).**

## 판정

**Method D 킬게이트: 발동(YES).** LM Studio가 $19.3M Series B(2025-04, 12개월 초과·오래됨이나 2026-07-02 재확인 결과 여전히 유효)로 정확히 이 오디언스가 쓰는 로컬 LLM 배포 카테고리에서 $10M+ 펀딩을 받은 기존 플레이어로 확인됨. CLAUDE.md 규칙6-3 "걸리면 그 자리에서 킬한다"에 따라 이 후보(r/LocalLLaMA 오디언스를 겨냥한 "로컬 LLM 배포/관리 툴" 방향의 제품 아이디어)는 **NO-GO 강력 신호**.

단, 주의: Method D는 "배포 툴을 만드는" 아이디어에 대한 킬 신호이지, r/LocalLLaMA라는 오디언스 자체가 무가치하다는 뜻은 아니다. 이 오디언스를 겨냥한 다른 각도(예: 배포 툴이 아닌 부가 서비스 — 벤치마킹, 커뮤니티 큐레이션, 하드웨어 구매 가이드 등)는 이번 Method D 조사 범위 밖이며 별도 평가 필요.
