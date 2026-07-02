# LM Studio — 펀딩 실측 검증 (Batch D 할일 2) — **ET DB에 없음**

- 접근일: 2026-07-01
- 시도 경로: (1) `/startup/lm-studio` → 404, (2) Trends Database 검색창 "lm studio" → **"No results found for lm studio in the trends database"** 완전 0건(퍼지 매치조차 없음)
- Snapshot: raw/startups/snap-startup-lm-studio.md(404), raw/startups/snap-db-search-lm-studio.md(0건)

## 결론: **ET DB(토픽·스타트업 양쪽 모두)에 LM Studio가 존재하지 않음**
Ollama와 마찬가지로 완전히 미등재 — 이번 Batch D에서 확인된 "local llm inference/local llm"(raw/topics/local-llm-inference.md, 완전 0건) · "Ollama"(raw/startups/ollama.md, 미등재) · "LM Studio"(본 파일, 미등재)가 **동일한 하나의 패턴**을 이룬다: 로컬 LLM 실행 생태계 전체가 ET의 Trending Startups/Trends Database 알고리즘 범위 밖에 있다.

## 기존 인용치와의 대조 및 종합 해석
- Stage 1 판정문에서 "Ollama/LM Studio 등 부트스트랩 경쟁자만 존재"로 정성 언급됐던 부분은 구체 펀딩액을 인용하지 않아 오류는 없었음.
- **종합 시사점(3개 조사 결과 결합)**: local-llm-inference(0건) + Ollama(미등재) + LM Studio(미등재) = **로컬 LLM 실행/추론이라는 니치 전체가 ET의 "트렌드/스타트업 추적 레이더" 밖에 있다.** 이는 두 가지로 해석 가능:
  1. (긍정적 해석) 아직 어떤 데이터 provider도 카테고리화하지 못한 진짜 신생/블루오션 니치일 가능성 — VC 자본이 대거 유입되지 않은 오픈소스/커뮤니티 주도 시장이라 ET의 "펀딩·검색량 기반" 추적 알고리즘에 안 걸림.
  2. (주의 해석) 검색 볼륨 자체가 데스크톱 개발자층으로 한정되어 있어 ET가 다루는 "일반 소비자 검색 트렌드" 스케일에 못 미칠 가능성 — 이 경우 시장 자체가 작을 수 있음.
  - 어느 쪽이든 **Stage 2에서 GitHub Star 수, r/LocalLLaMA·Hacker News 언급 빈도 등 ET 외부 지표로 반드시 교차검증 필요**(⚠️ 갭, 1차 조사 성격에 가까우나 데스크로 일부 가능).
- 정정/보강 필요: raw/topics/private-llm.md·raw/topics/offline-ai.md에 "Ollama·LM Studio 모두 ET DB 완전 미등재(2026-07-01 확인) — VC 자본집약 경쟁자 부재를 방증하나, 동시에 ET가 이 니치 자체를 추적하지 못한다는 뜻이기도 함"이라는 각주 추가.

## ⚠️ 후속 정정 (태스크#26, 2026-07-02)
"ET DB 미등재"는 ET가 추적하지 않는다는 뜻일 뿐, 실제 펀딩 여부와는 별개임이 확인됐다. WebSearch 직접조사 결과 **LM Studio는 2025-04 Series B $19.3M을 유치**했다(Matrix/Conviction/FirstMark/Torch Capital 등, PitchBook/Crunchbase/CBInsights 교차확인). synthesis.md "Private llm" Stage3 Competitive gap 점수를 6→5로 하향 정정, 최종 점수 49.0→47.0으로 재계산 완료(NO-GO 결론 자체는 불변, 오히려 확고해짐). 상세: `raw/sparktoro-alt/local-llama-community/method-d-gate.md`.
