# ET(Exploding Topics) 역검증 — r/LocalLLaMA 페인포인트 키워드

- 조사일: 2026-07-02
- 목적: pain-points-dp.md에서 확보한 페인포인트 관련 키워드를 ET Trend Analysis(`ko.semrush.com/app/exploding-topics/pro/search`)에 넣어 검색량 추세 확인.

## 접근 결과: 실패 (규칙1 체크리스트 대상)

- `https://ko.semrush.com/app/exploding-topics/pro/search?query=local%20llm&geo=ALL` 접근 후 검색창에 "local llm" 입력 → Search 클릭 → "Analyzing Trend Data For 'local llm'" 로딩 화면 진입까지는 성공.
- 그러나 4단계 로딩 시퀀스(Initializing Trend Discovery → Analyzing 100M+ Consumer Behavior Signals → **Finding Related Trends(여기서 멈춤)** → Identifying Top Channels) 중 3단계에서 40초 이상 경과해도 진행되지 않음. 페이지를 새로고침하지 않고 대기만 함(재조사 시 새로고침 또는 재시도 필요).
- 다른 키워드(quantization, GGUF, GPU pricing 등)는 이 오류로 인해 시도조차 하지 못함.

## 규칙1 체크리스트 등재 대상

- [ ] ET Trend Analysis "local llm" 검색 — pain-points-dp.md DP2(모델선택 과부하) 및 method-d-gate.md 관련 검색량 추세 확인 목적 — "Finding Related Trends" 단계에서 무한 로딩(앱 오류 추정), 40초+ 대기 후에도 미해결 — 2026-07-02
- [ ] ET Trend Analysis "GPU pricing" / "gguf quantization" / "self hosted llm" 등 추가 키워드 검색 — 위 오류로 시도 자체를 못함 — 2026-07-02

## 참고: 이전 세션(같은 날, 다른 조사)의 성공 사례

같은 세션 progress.md 기록에 따르면 2026-07-02 16:00경 "network security"/"zero trust security"/"cybersecurity" 키워드는 ET Trend Analysis에서 "정확한 구문은 'Not enough data'이나 Related Trends 하위주제 전부 실측 검색량 확인"으로 성공한 바 있음(raw/sparktoro/free-report-it-security/et-crosscheck.md 참조). 즉 이 페이지 자체는 정상 작동 이력이 있으므로, 이번 실패는 일시적 앱 오류이거나 "local llm"이라는 2단어 구문 자체의 처리 문제일 가능성 — 규칙2 재조사(다른 키워드로 재시도, 페이지 새로고침 후 재시도)가 필요.

## 판정

ET 역검증은 **미완료**. Method D 킬게이트(LM Studio $10M+ 펀딩)가 이미 명확한 NO-GO 신호를 주고 있어 이 역검증 실패가 최종 판단을 뒤집지는 않으나, 규칙4 "출처추적성" 기준상 이 항목은 갭으로 명시하고 후속 재조사가 필요함을 synthesis.md에 기록한다.
