# 안드로이드/모바일 저사양 AI 개발자 — Method D 조기게이트 (raw)

조사일: 2026-07-02. CLAUDE.md 규칙6-3 Method D: "$10M+ 펀딩 경쟁사 존재 + 빅테크 로드맵 겹침" 두 조건이 모두 성립하면 즉시 킬.

## ET Trending Startups 접근 시도

- URL: https://ko.semrush.com/app/exploding-topics/pro/trending-startups/ — 페이지 자체는 정상 로드(Lila Sciences/Mave Health/Nevermined 등 테이블 확인).
- 카테고리 필터 또는 자유텍스트 검색으로 "on-device AI"/"edge AI"/"mobile inference" 관련 스타트업을 직접 필터링하는 기능은 이번 세션에서 확인 못함(드롭다운 카테고리 방식으로 추정, 20개 대카테고리 안에 세부 매칭 카테고리 없음 — 이전 Obsidian 조사 세션에서도 동일하게 "검색 필드 부재" 기록됨). 시간 제약으로 카테고리 드롭다운 전수조사는 미실시.
- **대체**: WebSearch로 펀딩 데이터 직접 확인(아래).

## 조건1 — $10M+ 펀딩 경쟁사 존재 여부

| 기업 | 펀딩 | 날짜 | 온디바이스/안드로이드 관련성 | 출처 |
|---|---|---|---|---|
| **Liquid AI** | **$250M Series A** (AMD 리드, $2.35B valuation) | ⚠️정정(규칙4 검증 라운드1 지적, 2026-07-02): **2024-12-13**(TechCrunch·liquid.ai 블로그·Yahoo Finance 등 1차소스 재검색 일치, 최초 기재 "2025-12-20"은 오기) — 오늘(2026-07-02) 기준 약 18.5개월 경과, **규칙3 기준 12개월 초과·오래됨**. 유효성 재확인(2026-07-02): 2026년 현재까지 추가 라운드 없음, $250M Series A가 여전히 최신 확정 라운드로 확인됨(salestools.io/aibusinessweekly.net 재대조) — 날짜는 오래됐으나 "$10M+ 펀딩 존재" 사실 자체는 여전히 유효 | 직접 명시: "dense 1.3 billion-parameter model for on-device, such as mobile phones" — 온디바이스/모바일이 명시적 타깃 세그먼트 중 하나 | liquid.ai 블로그, techcrunch.com/2024/12/13, techfundingnews.com, aibusinessweekly.net |
| **Nexa AI** | $8.75M 누적(Series A, 2024-07-24) | 2024-07 | Android 전용 SDK(NexaSDK for Android), **Qualcomm과 공식 파트너십**(Hexagon NPU/Adreno GPU/Oryon CPU 지원) | Qualcomm 개발자 블로그(2025-11), Tracxn, GitHub NexaAI/nexa-sdk |
| Wayve/Nuro/Oxa 등 | $100M+ | 2025-2026 | Vehicle Edge AI 카테고리(차량용, 모바일폰 온디바이스와 직접 경쟁 아님) — 배경 참고용 |

- **조건1 판정: 충족.** Liquid AI가 $250M(>$10M 기준 압도적 초과)으로 "온디바이스 모바일폰용 소형 모델"을 명시적으로 개발 중 — 이는 인디해커가 만들 수 있는 어떤 "저사양 안드로이드 최적화 툴/모델"과도 정면 경쟁 범주.

## 조건2 — 빅테크 로드맵 겹침 여부

- **Google Gemini Nano 4 / AICore**: 2026-04 Developer Preview 공개, "up to 4x faster, 60% less battery"(Android Developers Blog, 2026-04). Android 17에 Gemini Nano가 OS 레벨로 통합됨.
  - ⚠️ **단, 하드웨어 요구사항이 "최소 12GB RAM + 플래그십 SoC"로 제한** — Pixel 10, Galaxy S26 등 최상위 기기만 지원(ninetwothree.co, buildmvpfast.com, 2026-04). 즉 Google의 최신 로드맵은 "저사양" 기기를 명시적으로 배제하고 있다는 반대신호도 동시에 존재.
  - 그러나 Gemma 4 계열의 더 작은 오픈모델(2B/4B 등)은 저사양에서도 동작(DP1에서 8GB/12GB RAM 안드로이드 기기 구동 확인됨) — Google의 오픈 Gemma 라인업 자체가 이미 저사양 대응을 커버하고 있어, "저사양 전용 SDK/모델"이라는 틈새가 Google 로드맵과 부분 겹침.
- **Qualcomm AI Engine / Snapdragon**: Nexa AI와의 공식 파트너십을 통해 저사양 포함 광범위한 Snapdragon 라인업에 NPU 가속 SDK를 직접 제공 중(Qualcomm 개발자 블로그 확인).
- **조건2 판정: 충족(단, 고사양 한정이라는 뉘앙스 있음).** Google(오픈 Gemma+AICore)과 Qualcomm(Nexa AI 파트너십을 통한 SDK) 양쪽 모두 온디바이스 안드로이드 AI 영역에 직접 진입해 있음.

## 종합 판정

- **조건1(펀딩) 충족 + 조건2(빅테크 겹침) 충족 → CLAUDE.md 6-3 Method D 규칙 문언 그대로 적용 시 즉시 킬(NO-GO) 대상.**
- 참고(뉘앙스, 킬 판정에는 영향 없음 — Method D는 결과사실만으로 즉시 킬을 지시하며 포지셔닝 뉘앙스로 예외를 허용하지 않는다는 점이 앞선 Obsidian 조사에서도 확인된 원칙):
  - Google의 최신(Gemini Nano 4) 로드맵은 "저사양"을 오히려 배제하는 방향이라, 순수 "저사양 전용" 틈새 자체는 완전히 막히지 않았을 가능성.
  - 그러나 r/LocalLLaMA DP5에서 확인했듯, **이미 다수의 인디 개발자(무료/오픈소스)가 동일한 "저사양 안드로이드 온디바이스 AI" 문제를 각자 풀고 있어(Box, ollitert 등 최소 2개 이상의 경쟁 오픈소스 포크 확인)**, $10M+ 펀딩 경쟁사와는 별개로 인디 레벨 경쟁 밀도 자체도 이미 높음 — 유료 전환 난이도를 추가로 높이는 반대신호.
