# Private LLM — 리스크게이트(§5A ②빅테크 로드맵 겹침, Apple) 재검증

규칙4 Stage3 검증에서 지적: 최초 Deep-dive 에이전트가 인용한 "Apple Siri WWDC 2026 온디바이스 번들링"(windowsnews.ai, nullzen.dev 출처) 근거가 raw 파일에 백업되지 않음(규칙5 위반). 아래는 오케스트레이터가 WebSearch로 직접 재검증하고 즉시 백업한 내용.

## 검색: "Apple Siri WWDC 2026 on-device LLM private local AI" — 2026-07-02 접근

핵심 확인 사실:
- Apple은 WWDC 2026에서 재구축된 Siri AI를 공개 — 온디바이스 처리·프라이버시 우선 설계를 강조. Apple x Google 파트너십 기반 Gemini 아키텍처 활용 1.2조 파라미터 MoE 모델.
- **Apple Foundation Models 3 Core**: iOS 27에 번들된 온디바이스 모델, `FoundationModels` Swift 프레임워크로 접근 가능 — "특정 기능용 분류기가 아닌 진짜 소형 LLM"이며 기기에서 완전히 실행됨. 이미지 입력 지원, 커스텀 툴 호출 개선.
- **Private Cloud Compute(PCC) 확장**: 클라우드 절반 스택 — Apple조차 데이터를 읽을 수 없음을 암호학적으로 증명하는 컴퓨트 환경. WWDC 2026에서 서드파티 개발자에게 개방(기존엔 Apple 자체용). AFM 3 Cloud Pro는 Google Cloud 인프라+NVIDIA GPU에서 실행(PCC가 Apple 실리콘 밖으로 확장된 최초 사례).
- **Core AI**: Apple 실리콘에서 커스텀 AI 모델을 직접 실행하는 신규 프레임워크(생성형 AI 워크로드 전용 설계, 기존 Core ML의 재포장 아님).

출처(전부 2026년 6월 발행, 최신):
- https://developer.apple.com/wwdc26/guides/apple-intelligence/
- https://dev.to/arshtechpro/wwdc-2026-apples-new-server-llm-on-private-cloud-compute-whats-in-it-for-developers-2edd
- https://simonwillison.net/2026/Jun/8/wwdc/
- https://windowsnews.ai/article/apples-wwdc-2026-siri-ai-overhaul-puts-pressure-on-windows-copilot-with-privacy-focus.426152

## 결론 및 세그먼트 구분 재확인
최초 Deep-dive가 주장한 대로 Apple이 2026년(최신)에 "온디바이스 프라이버시 우선 AI"를 iOS 27에 무료로 번들링한 것은 사실로 확인된다. 다만 이것이 침식하는 세그먼트는 **소비자용 iOS 개인 어시스턴트/컴패니언 앱**(예: 기존 "Private LLM" 유료 iOS 앱, $9.99)이며, ET raw 데이터의 Private llm 토픽이 시사하는 **개발자·규제산업(금융/헬스케어/정부기관) 온프레미스 배포** 세그먼트(AnythingLLM 등 B2B SaaS 유형)와는 구매자·유스케이스가 다르다 — 최초 판정의 "세그먼트 한정적 리스크"라는 정성적 결론은 이번 재검증으로도 유지된다.
