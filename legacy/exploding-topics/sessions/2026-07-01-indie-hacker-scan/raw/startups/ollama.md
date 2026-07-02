# Ollama — 펀딩 실측 검증 (Batch D 할일 2) — **ET DB에 없음**

- 접근일: 2026-07-01
- 시도 경로: (1) `/startup/ollama` → 404, (2) `/startup/ollama-inc` → 404, (3) Trends Database 검색창 "ollama" → Ollama 자체는 미등장(음성적으로 유사한 무관 결과만: Dollarama(소매), Llama naturals, Code llama, Open source generative AI, Guanciale(음식) 등 "llama"/음운 유사어 fuzzy match)
- Snapshot: raw/startups/snap-startup-ollama.md(404), raw/startups/snap-startup-ollama-inc.md(404), raw/startups/snap-db-search-ollama.md

## 결론: **ET DB(토픽·스타트업 양쪽 모두)에 Ollama가 존재하지 않음**
Trends Database 퍼지 검색조차 "ollama"와 실제로 관련된 결과를 전혀 반환하지 못함(전부 음운/철자 유사 무관 항목) — 이는 이 세션에서 완전 0건으로 확인된 "local llm inference/local llm"(raw/topics/local-llm-inference.md)과 정확히 같은 패턴.

## 기존 인용치와의 대조 및 해석
- Stage 1 판정문(raw/topics/private-llm.md, raw/topics/offline-ai.md)에서 "Ollama/LM Studio 등 부트스트랩 경쟁자만 존재"로 정성적으로만 언급됐고 구체 펀딩액은 애초에 인용되지 않았음 — 그 부분은 정직했음(과장 없음).
- **그러나 이번 실측 시도로 드러난 더 중요한 사실**: ET는 오픈소스 중심·비영리적 성격이 강한 도구(Ollama는 사실상 무료 오픈소스 CLI 도구, 회사로서의 펀딩 이력이 이 시점 기준 ET에 아예 미등재)를 아예 추적하지 않는 것으로 보인다 — 이는 "Private llm/Offline ai가 진짜 열린 시장(부트스트랩 친화적)"이라는 기존 Stage1 정성 판정을 **오히려 강하게 뒷받침**하는 방증이다: 만약 이 공간에 대형 VC 펀딩 경쟁자가 있었다면 ET Trending Startups에 반드시 잡혔을 것이기 때문.
- 정정/보강 필요: raw/topics/private-llm.md·raw/topics/offline-ai.md에 "Ollama는 ET DB 자체에 미등재(2026-07-01 확인) — 이는 오픈소스/비영리 성격 때문일 가능성이 높으며, 오히려 이 니치가 VC 자본집약 경쟁자로부터 상대적으로 자유롭다는 정성적 방증으로 해석 가능"이라는 각주 추가.
