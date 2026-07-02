# Phase 1 적대적 검증 Round 11 결과

검증일: 2026-06-30
검증 에이전트: 독립 general-purpose 에이전트 (fork 아님)
검증 대상:
- `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-30-indie-opportunity-scan/10-phase1-longlist.md`
- `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-30-indie-opportunity-scan/11-phase1-market-research.md`
교차 확인 (백업):
- `market-research/b2-tts-presentation.md`
- `market-research/b5-group1.md`
- `market-research/b7-group3-plus-fixes.md`
- `market-research/b9-r5-minor.md`

---

## 판정: FAIL

이유: §4-2 항목 9(출처 추적성)에서 데스크 리서치로 메울 수 있는 결함 5개 발견. 백업 파일에 URL이 이미 존재하나 합성 파일(11-)에 전파되지 않은 패턴이 이번 라운드에서도 반복됨.

---

## D10 수정 6개 전부 확인 ✅

| 결함 ID | 확인 위치 | 수정 상태 |
|---------|-----------|-----------|
| D10-1 | 11-phase1-market-research.md, 테마 K 시장 규모 2번째 bullet | ✅ PASS — "월 4,700만 건·기업 채택률 60%+" 옆에 `([blockchain.news, 2026](https://blockchain.news/news/ai-presentation-tools-2b-market-2026-rankings))` 확인됨 |
| D10-2 | 11-phase1-market-research.md, 테마 K 경쟁사 표 Gamma 행 | ✅ PASS — "$100M ARR·70M 유저·$2.1B 밸류(a16z)" 옆에 `([TechCrunch, 2025-11](https://techcrunch.com/2025/11/10/ai-powerpoint-killer-gamma-hits-2-1b-valuation-100m-arr-founder-says/))` 확인됨 |
| D10-3 | 11-phase1-market-research.md, 테마 C TTS 경쟁사 표 PlayHT 행 | ✅ PASS — "2025년 12월 폐업" 옆에 `([gaga.art 확인](https://gaga.art/blog/playht/))` 확인됨 |
| D10-4 | 11-phase1-market-research.md, 테마 C TTS 반증 신호 3번 | ✅ PASS — "Chatterbox-Turbo 65% vs 25%(2026)" 옆에 `([findskill.ai, 2026](https://findskill.ai/blog/best-open-source-tts-2026/))` 확인됨 |
| D10-5 | 11-phase1-market-research.md, 테마 I/K Resume AI 반증 신호 2번 | ✅ PASS — "49% 고용주" 옆 `([nonairesumes.com, 최신](https://nonairesumes.com/ai-detectors-in-ats-systems-2/))` 및 "Fortune 500 50%+" 옆 `([jobscan.co, 최신](https://www.jobscan.co/blog/can-ats-detect-ai-resume/))` 둘 다 확인됨 |
| D10-6 | 11-phase1-market-research.md, 테마 G TikTok 경쟁사 표 | ✅ PASS — Fastmoss "3.8M 사용자" 옆 `([fastmoss.com 공식](https://www.fastmoss.com/pricing))`, Shoplus "800K 사용자" 옆 `([shoplus.net/about-us 공식](https://www.shoplus.net/about-us))` 확인됨 |

---

## §4-2 전항목 점검 결과

### 1. 목적 달성도 — 달성 ✅
R10과 동일. 4개 레이어·18개 테마·100개+ 후보 수집. B1~B9 시장 조사로 High/Very High 후보 전원 §4-2-6·7·8 보강. 달성.

### 2. 근거 최신성 — 충족 ✅
ET 라이브 데이터 2026-06-30 기준. 시장 조사 B1~B9 동일일. "날짜 미상, 최신 추정" 표기 의무 준수. 충족.

### 3. 표본 적합성 — 달성 ✅
Phase 1 시장 수요 스캔으로서 ET AI·소프트웨어·테크 카테고리가 ICP에 적합. 달성.

### 4. 표본 크기 — 달성 ✅
시장 수요 스캔 산출물. 각 최종 판정에 복수 경쟁사·반증 신호·시장 수치 동원. 달성.

### 5. 데이터 독립성 — 달성 ✅
ET 4개 독립 레이어 교차 확인. 동일 출처 반복 인용은 가격·트랙션 확인 목적. 달성.

### 6. 시장 규모 — 충족 ✅
R10 확인 수준 유지. High/Very High 후보 전원 시장 규모 수치+URL 또는 "독립 수치 없음" 명기. 충족.

### 7. 경쟁사 깊이 — 충족 ✅
D10-1~D10-6 수정으로 R10에서 확인된 경쟁사 가격 URL 부재 문제 해소. 충족.

### 8. 확증편향/반대신호 — 충족 ✅
초기 Very High 후보 다수가 심층 조사 후 비추천으로 하향됨. 반증 능동 탐색 실증. 충족.

### 9. 출처 추적성 — **신규 결함 5개 발견 → FAIL 사유**

백업 파일(b2·b5·b7·b9)과 합성 파일(11-)을 교차 확인한 결과, 구체적 수치가 합성 파일에 포함됐으나 URL이 전파되지 않은 사례 5건 추가 발견. 이 패턴은 D10-2~D10-5와 동일하다: 백업에 URL 존재 → 합성 파일에 미전파.

---

**D11-1: ElevenLabs "$330M ARR, $3.3B 밸류" URL 백업에 존재하나 합성 파일에 미전파**
- 위치: `11-phase1-market-research.md`, 테마 C TTS SaaS 경쟁사 표 ElevenLabs 행
- 문제 구절: `| ElevenLabs | Free/$6/$22/$99/$299/월 | **$330M ARR, $3.3B 밸류** |`
- 문제: URL 없음, ⚠️ 태그 없음. TTS SaaS 비추천 결론의 핵심 근거("ElevenLabs 압도")인 ARR/밸류에이션 수치가 추적 불가.
- 백업 URL (`b2-tts-presentation.md`, 출처 목록 line 113): `https://www.saastr.com/elevenlabs-just-hit-330m-arr-it-took-twilio-8-years-to-get-there/`
- 심각도: HIGH — TTS SaaS 비추천 판정의 핵심 근거. "$3.3B 밸류에이션(추정)"은 b2에서도 "(추정)" 표기를 붙였으나 합성 파일에서 생략됨.
- 해결: 합성 파일 ElevenLabs 행에 SaaStr URL 인라인 추가. "$3.3B 밸류"에 "(추정)" 표기 복원.

---

**D11-2: Microsoft Word Legal Agent "2026.04 내장" URL 백업에 존재하나 합성 파일에 미전파**
- 위치: `11-phase1-market-research.md`, B5 그룹 Spellbook AI 행, 최대 반증 신호 열
- 문제 구절: `**Microsoft Word Legal Agent 2026.04 내장**(M365 번들, $30/월).`
- 문제: URL 없음, ⚠️ 태그 없음. 법률 AI 비추천 결론의 핵심 근거인 Microsoft 제품 출시 주장이 추적 불가.
- 백업 URL (`b5-group1.md`, line 189):
  - `https://complexdiscovery.com/microsoft-puts-legal-agent-inside-word-sharpening-contract-review-competition/`
  - `https://legaltechnology.com/2026/04/30/microsoft-releases-new-legal-agent-for-word/`
- 심각도: HIGH — Spellbook AI 비추천 판정의 최대 반증 신호이며 매우 구체적인 사실 주장(특정 날짜 출시).
- 해결: 합성 파일 해당 구절에 위 URL 중 1개(legaltechnology.com 권장) 인라인 추가.

---

**D11-3: Gretel AI "NVIDIA $320M 인수(2025)" URL 백업에 존재하나 합성 파일에 미전파 (2회 반복)**
- 위치 1: `11-phase1-market-research.md`, B6 그룹 Gretel AI / Synthetic Data 행, 최대 반증 신호 열
  - 문제 구절: `**Gretel AI가 NVIDIA에 $320M 인수 완료(2025)**`
- 위치 2: `11-phase1-market-research.md`, B7 그룹 Gretel AI / Synthetic Data 행, 최대 반증 신호 열
  - 문제 구절: `**Gretel AI가 NVIDIA에 $320M 인수 완료(2025)**`
- 문제: 두 위치 모두 URL 없음, ⚠️ 태그 없음. 합성 데이터 공간 비추천 결론의 핵심 근거.
- 백업 URL (`b7-group3-plus-fixes.md`, 출처 목록):
  - `https://techcrunch.com/2025/03/19/nvidia-reportedly-acquires-synthetic-data-startup-gretel/`
  - `https://siliconangle.com/2025/03/19/nvidia-reportedly-acquires-gretel-320m-strengthen-ai-training-tools/`
  - (동일 URL이 `b9-r5-minor.md`에도 존재)
- 심각도: HIGH — 비추천 판정의 핵심 근거이자 매우 구체적인 M&A 사실 주장. 동일 URL이 두 위치에 모두 누락.
- 해결: 합성 파일 두 위치 모두에 TechCrunch URL 인라인 추가.

---

**D11-4: Tripo AI "(6.5M 사용자, $50M Series A 2026.03, $200M Series A+ 2026.06)" URL 백업에 존재하나 합성 파일에 미전파**
- 위치: `11-phase1-market-research.md`, B7 그룹 Tripo AI 행, 최대 반증 신호 열
- 문제 구절: `**트렌드 주체가 Tripo AI 자체(6.5M 사용자, $50M Series A 2026.03, $200M Series A+ 2026.06)**`
- 문제: URL 없음, ⚠️ 태그 없음. Tripo AI 비추천 판정의 핵심 근거인 투자 규모 및 사용자 수가 추적 불가.
- 백업 URL (`b7-group3-plus-fixes.md`, 시장 규모 섹션 line 154):
  - `https://newmarketpitch.com/blogs/news/tripo-ai-series-a-analysis`
- 심각도: MEDIUM-HIGH — 비추천 판정의 핵심 수치. 투자 라운드 날짜/금액이 매우 구체적.
- 해결: 합성 파일 해당 구절에 newmarketpitch.com URL 인라인 추가.

---

**D11-5: Tonic AI "합성 데이터 $447M~$765M(2025)" 출처명만 있고 URL 없음**
- 위치: `11-phase1-market-research.md`, B9 그룹 Tonic AI 행, 시장 규모 열
- 문제 구절: `합성 데이터 $447M~$765M(2025) (Fortune BI/Research Nester/Precedence Research 합의)`
- 문제: 3개 리서치 기관명이 나열됐으나 하나도 URL이 없음. §4-2-9의 "실제 출처(URL·인용문)로 추적 가능" 기준 불충족.
- 백업 URL (`b9-r5-minor.md`, 출처 목록):
  - Fortune BI: `https://www.fortunebusinessinsights.com/synthetic-data-generation-market-108433`
  - Precedence Research: `https://www.precedenceresearch.com/synthetic-data-generation-market`
  - MarketsandMarkets: `https://www.marketsandmarkets.com/Market-Reports/synthetic-data-generation-market-176419553.html`
- 심각도: MEDIUM — 시장 규모 추정치 신뢰도에 직접 영향. D11-3(Gretel 인수)보다 Tonic AI 비추천에 주는 영향은 간접적.
- 해결: 합성 파일 시장 규모 수치 뒤에 위 URL 중 1~2개 인라인 추가. 또는 "(Fortune BI / Precedence Research / MarketsandMarkets, 2025, [URL1], [URL2])" 형식으로 표기.

---

### 10. 갭 명시 — 충족 ✅
비가역 갭(WTP 실측·B2B 트리거 이벤트·경쟁사 전환율) 명시. HR·Cybersecurity Type 필터 미적용 솔직 기재. 충족.

---

## R11 수정 지시

아래 5개 항목을 즉시 해소한 후 Round 12 검증을 요청하라. D11-1~D11-4는 백업 URL이 이미 존재하므로 복사·붙여넣기만으로 즉시 해소 가능. D11-5는 URL 목록이 b9에 있음.

| 결함 ID | 대상 파일·위치 | 수정 내용 |
|---------|---------------|-----------|
| D11-1 | `11-phase1-market-research.md`, 테마 C TTS 경쟁사 표 ElevenLabs 행 | `**$330M ARR, $3.3B 밸류**` → `**$330M ARR** ([SaaStr](https://www.saastr.com/elevenlabs-just-hit-330m-arr-it-took-twilio-8-years-to-get-there/))**, $3.3B 밸류(추정)**` |
| D11-2 | `11-phase1-market-research.md`, B5 그룹 Spellbook AI 행, 최대 반증 신호 열 | `Microsoft Word Legal Agent 2026.04 내장` → `Microsoft Word Legal Agent 2026.04 내장 ([legaltechnology.com, 2026-04](https://legaltechnology.com/2026/04/30/microsoft-releases-new-legal-agent-for-word/))` |
| D11-3 (x2) | `11-phase1-market-research.md`, B6 그룹 Gretel AI 행 + B7 그룹 Gretel AI 행 | 양쪽 `**Gretel AI가 NVIDIA에 $320M 인수 완료(2025)**` → `**Gretel AI가 NVIDIA에 $320M 인수 완료(2025)** ([TechCrunch, 2025-03](https://techcrunch.com/2025/03/19/nvidia-reportedly-acquires-synthetic-data-startup-gretel/))` |
| D11-4 | `11-phase1-market-research.md`, B7 그룹 Tripo AI 행, 최대 반증 신호 열 | `(6.5M 사용자, $50M Series A 2026.03, $200M Series A+ 2026.06)` → `(6.5M 사용자, $50M Series A 2026.03, $200M Series A+ 2026.06, [newmarketpitch.com, 2026](https://newmarketpitch.com/blogs/news/tripo-ai-series-a-analysis))` |
| D11-5 | `11-phase1-market-research.md`, B9 그룹 Tonic AI 행, 시장 규모 열 | `(Fortune BI/Research Nester/Precedence Research 합의)` → `([Fortune BI](https://www.fortunebusinessinsights.com/synthetic-data-generation-market-108433) / [Precedence Research](https://www.precedenceresearch.com/synthetic-data-generation-market) / [MarketsandMarkets](https://www.marketsandmarkets.com/Market-Reports/synthetic-data-generation-market-176419553.html), 2025, 최신)` |

---

## 전체 품질 평가 (참고)

10라운드까지의 보강으로 §4-2 항목 1~8·10은 완전히 충족됐다. 항목 9(출처 추적성)에서 동일한 패턴의 결함이 반복되고 있다: 백업 파일에는 URL이 존재하나 합성 파일(11-)에 전파되지 않는 문제. 이번 발견된 5개(D11-1~D11-5) 모두 백업 파일에 URL이 이미 존재하므로 복사·붙여넣기 수준의 작업으로 즉시 해소 가능하다. 수정 범위는 5개 구절, 작업 시간 5분 이내로 추정된다.

스탠 스토어 "$35M ARR" 수치는 b5 백업에서 stan.store 가격 블로그를 출처로 표기했으나 가격 블로그가 ARR을 직접 기재하지 않을 가능성이 있다. 이는 b5 백업 자체의 출처 불일치일 수 있어 이번 Round의 FAIL 사유로는 분류하지 않았으나, Round 12에서 교차 확인 권장.
