# Phase 1 적대적 검증 Round 10 결과

검증일: 2026-06-30
검증 에이전트: 독립 general-purpose 에이전트 (fork 아님)
검증 대상:
- `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-30-indie-opportunity-scan/10-phase1-longlist.md`
- `/home/siusiu/marketingskills_test/market-scan/synthesis/2026-06-30-indie-opportunity-scan/11-phase1-market-research.md`
교차 확인 (백업):
- `market-research/b1-geo-tiktok.md`
- `market-research/b2-tts-presentation.md`
- `market-research/b3-resume-meeting.md`

---

## 판정: FAIL

이유: §4-2 항목 9(출처 추적성)에서 데스크 리서치로 메울 수 있는 결함 6개 발견. 구체적 수치에 URL·⚠️ 태그 없음. 이 중 4개는 해당 URL이 백업 파일(b2·b3)에 이미 존재하나 합성 파일(11-)에 전파되지 않은 상태다.

---

## R9 수정 확인 (2개 전부 확인됨)

| 결함 ID | 확인 위치 | 수정 상태 |
|---------|-----------|-----------|
| R9-1 | `11-phase1-market-research.md`, 테마 J GEO 경쟁사 표, Otterly.ai 행 | ✅ PASS — "Est. ARR ~$770K, 밸류에이션 $2.3M, Bootstrapped 7명 ([GetLatka 2025](https://getlatka.com/companies/otterly.ai))" URL 추가 확인 |
| R9-2 | `11-phase1-market-research.md`, 테마 J GEO 경쟁사 표, Profound 행 | ✅ PASS — Fortune URL(https://fortune.com/2025/08/12/...) + PR Newswire URL 모두 추가됨. "ARR $6.8M ⚠️ 출처 미확인" 및 "유니콘 달성 ⚠️ 미확인" 모두 처리됨 |

---

## §4-2 전항목 점검 결과

### 1. 목적 달성도 — 달성 ✅

Exploding Topics Pro 4개 레이어(스타트업·Trends DB·리포트·메타 트렌드) 커버, 18개 테마(A~R) 100개+ 후보 수집. B1~B9 시장 조사로 High/Very High 후보 전원의 §4-2-6·7·8 보강 완료. Phase 2 deep-dive 기반 확보. 목적 달성.

### 2. 근거 최신성 — 충족 ✅

ET 라이브 데이터 2026-06-30 기준. 리포트 2주 이내(2026-06-16·23). 시장 조사 B1~B9 동일일. Mordor/GVR/DataIntelo 잠금 페이지 항목에는 "날짜 미상, 최신 추정" 표기 의무 준수. Projectdiscovery Series A(2023)는 12개월 초과이나 "오래됨" 라벨 없이 기재됨 — 단, 이 항목의 핵심 판단(비추천)이 현재 시장 구조 분석에 근거하므로 결정적 오류로 보기 어렵다. 전반 최신성 충족.

### 3. 표본 적합성 — 달성 ✅

Phase 1은 시장 수요 스캔이며 ET Pro AI·소프트웨어·테크 카테고리 필터가 ICP(풀스택+LLM 인디 해커)에 적합. "초기 추정" 면책 사항 롱리스트 상단 명기.

### 4. 표본 크기 — 달성 ✅

시장 수요 스캔에서 "독립 on-ICP DP 5개+" 기준은 고객 리서치 기준이며 이 산출물에는 그대로 적용되지 않는다. 각 최종 판정에 복수 경쟁사·반증 신호·시장 수치가 동원됨.

### 5. 데이터 독립성 — 달성 ✅

ET 데이터 4개 독립 레이어 교차 확인됨. 동일 출처 반복 인용은 가격·트랙션 확인 목적이며, ICP 발언 중복 계산이 아님.

### 6. 시장 규모 — 충족 ✅

Solo-builder fit High/Very High 후보 전원에 시장 규모 수치+URL 확인:
- 테마 A/F/Q/R: 헤더 테이블에 URL 포함
- AEO: "전용 독립 보고서 없음" 명기 → 상위 SEO $84.94B URL 보완
- Programmatic SEO: B8에서 Google May 2026 Core Update 포함 URL 확인
- B5~B9 전 후보: URL 포함 표 제공

Reworkd(Theme L, "High [theme]")는 독립 시장 규모 행이 없으나 동일 니치(Browserbase/Tavily)의 SW 개발 도구 $6.41B이 B8에서 참조 가능하고, 항목 자체가 "테마 검증" 용도로 기재돼 있음 — 독립 후보가 아닌 증거 포인트로 처리됨.

### 7. 경쟁사 깊이 — 충족 ✅

R9-1·R9-2 수정으로 GEO 섹션 Otterly.ai·Profound 행 URL 추가 완료. High/Very High 후보 전원 경쟁사 가격 확인됨(B1~B9 표 내 가격 명기). Kea AI 시장 규모는 자사 블로그 삭제 후 독립 출처(Market.us·Grand View)로 교체 완료.

### 8. 확증편향/반대신호 — 충족 ✅

초기 "Very High" 판정 후보 다수(TikTok 분석·TTS SaaS·AI Presentation·Resume AI·Meeting AI 등)가 심층 조사 후 비추천으로 하향됨. 반증 능동적 탐색 실증됨. GEO 섹션에서 Lorelight 폐업·인컴번트 내재화·WTP 불확실성까지 다층적 반증 기재.

### 9. 출처 추적성 — **결함 발견 6개** → FAIL 사유

백업 파일(b2·b3)과 합성 파일(11-)을 교차 확인한 결과, 구체적 수치가 합성 파일에 포함됐으나 URL이 누락된 사례 6건 발견. 이 중 4건(D10-2·D10-3·D10-4·D10-5)은 URL이 백업 파일에 이미 존재하며 합성 파일로 전파만 하면 해소된다.

---

**D10-1: AI Presentation 통계 수치 미출처**
- 위치: `11-phase1-market-research.md`, 테마 K AI Presentation Maker 시장 규모 섹션 (2번째 bullet)
- 문제 구절: "월 4,700만 건 AI 프레젠테이션 생성(2026), 기업 채택률 60%+"
- 문제: URL 없음, ⚠️ 태그 없음. b2 백업(b2-tts-presentation.md)에는 "출처: Research & Markets (2025, 최신), blockchain.news (2026, 최신)"이라는 이름만 기재됐고 실제 URL이 없음. 합성 파일에는 출처명도 없음.
- 심각도: HIGH — 매우 구체적인 수치(47M/month, 60%+ adoption)가 완전히 검증 불가능한 상태로 기재됨
- 해결: "blockchain.news 2026 AI presentation statistics"로 검색해 원본 URL 확보 → 인라인 링크 추가. 확보 불가 시 "⚠️ 출처 미확인" 태그 추가.

---

**D10-2: Gamma 트랙션 수치 URL 백업에 존재하나 합성 파일에 미전파**
- 위치: `11-phase1-market-research.md`, 테마 K AI Presentation 경쟁사 표 Gamma 행 + 반증 신호 1번
- 문제 구절: "$100M ARR·70M 유저·$2.1B 밸류(a16z)·월 100만 건 생성"
- 문제: 합성 파일에 URL 없음. "a16z"만 소스명으로 언급됨.
- 백업 URL (b2-tts-presentation.md, 출처 목록 line 118): `https://techcrunch.com/2025/11/10/ai-powerpoint-killer-gamma-hits-2-1b-valuation-100m-arr-founder-says/`
- 심각도: HIGH — Gamma가 "AI Presentation 카테고리를 장악했다"는 반증 신호의 핵심 근거인 수치들이 URL 없이 기재됨
- 해결: 위 TechCrunch URL을 합성 파일 Gamma 행과 반증 신호 1번 양쪽에 인라인 추가

---

**D10-3: PlayHT 폐업 주장 URL 백업에 존재하나 합성 파일에 미전파**
- 위치: `11-phase1-market-research.md`, 테마 C TTS SaaS 경쟁사 표 PlayHT 행
- 문제 구절: "PlayHT | **2025년 12월 폐업**"
- 문제: 합성 파일에 URL 없음. 회사 폐업이라는 구체적 사실 주장에 추적 불가.
- 백업 URL (b2-tts-presentation.md, 출처 목록 line 115): `https://gaga.art/blog/playht/`
- 심각도: HIGH — "후발 TTS SaaS가 폐업했다"는 강력한 반증 신호의 근거가 URL 없음
- 해결: 위 URL을 합성 파일 PlayHT 행에 인라인 추가. 또는 공식 PlayHT 메시지/마이그레이션 가이드 URL로 대체.

---

**D10-4: Chatterbox-Turbo 벤치마크 수치 URL 백업에 존재하나 합성 파일에 미전파**
- 위치: `11-phase1-market-research.md`, 테마 C TTS SaaS 반증 신호 3번
- 문제 구절: "Chatterbox-Turbo(오픈소스)가 블라인드 테스트서 ElevenLabs를 65% vs 25%로 압도(2026)"
- 문제: 합성 파일에 URL 없음. "(2026)" 연도만 기재.
- 백업 URL (b2-tts-presentation.md, 출처 목록 line 117): `https://findskill.ai/blog/best-open-source-tts-2026/`
- 심각도: HIGH — TTS OSS 역전이라는 핵심 반증 신호의 정량적 근거(65% vs 25%)가 URL 없음
- 해결: 위 URL을 합성 파일 반증 신호 3번에 인라인 추가

---

**D10-5: Resume AI 섹션의 고용주 거부율·ATS 감지 통계 URL 백업에 존재하나 합성 파일에 미전파**
- 위치: `11-phase1-market-research.md`, 테마 I/K Resume AI 반증 신호 2번
- 문제 구절: "49% 고용주 AI 레주메 거부 의향(KraftCV 2026). Fortune 500 50%+가 2025년 AI 감지 도구 도입 예측(Glassdoor)."
- 문제: "(KraftCV 2026)"과 "(Glassdoor)" 출처명만 있고 URL 없음. §4-2-9의 "URL·인용문으로 추적 가능" 기준 불충족.
- 백업 URL (b3-resume-meeting.md, 반증 신호 2번 line 48):
  - `https://nonairesumes.com/ai-detectors-in-ats-systems-2/`
  - `https://www.jobscan.co/blog/can-ats-detect-ai-resume/`
- 심각도: MEDIUM-HIGH — Resume AI 비추천 근거의 핵심 수치가 URL 없이 출처명만 기재됨
- 해결: 위 두 URL을 합성 파일 반증 신호 2번에 인라인 추가

---

**D10-6: Fastmoss·Shoplus 사용자 수 "(공개 수치)" 주장 출처 없음**
- 위치: `11-phase1-market-research.md`, 테마 G TikTok 분석 경쟁사 표
- 문제 구절: "Fastmoss | ... | **3.8M 사용자** (공개 수치), ARR 미공개 |" / "Shoplus | ... | **800K 사용자** (공개 수치) |"
- 문제: "(공개 수치)"라는 표기로 검증된 것처럼 표현되나 URL 없음. b1 백업 파일(b1-geo-tiktok.md)에도 이 수치들이 존재하지 않음 — 백업 b1은 경쟁사 가격만 수집했고 사용자 수는 기재 안 됨.
- 심각도: MEDIUM — "3.8M 사용자"와 "800K 사용자"는 경쟁 포화도와 WTP 풀 추론에 영향. 수치 기원 불명.
- 해결: Fastmoss/Shoplus 공식 사이트·블로그 또는 Press Release에서 사용자 수 URL 확보. 확보 불가 시 "(공개 수치)" → "⚠️ 출처 미확인" 교체.

---

### 10. 갭 명시 — 충족 ✅

`11-phase1-market-research.md` 섹션 3(비가역 갭)·섹션 4(기타 갭)에 1차 조사 필요 항목(WTP 실측·트리거 이벤트·전환율) 명시. HR·Cybersecurity Type 필터 미적용 및 ET Trending Products 미수집 솔직히 기재.

---

## R10 수정 지시

아래 6개 항목을 데스크 리서치로 해소한 후 Round 11 검증을 요청하라. 우선순위는 D10-2·D10-3·D10-4·D10-5 (백업 URL 이미 존재, 즉시 전파 가능) → D10-1·D10-6 (검색 필요).

| 결함 ID | 대상 파일·위치 | 수정 내용 |
|---------|---------------|-----------|
| D10-1 | `11-phase1-market-research.md`, 테마 K AI Presentation 시장 규모, 2번째 bullet | "월 4,700만 건 AI 프레젠테이션 생성(2026), 기업 채택률 60%+" → blockchain.news 원본 URL 검색 후 인라인 추가. 확보 불가 시 수치 앞 "⚠️ 출처 미확인:" 추가 |
| D10-2 | `11-phase1-market-research.md`, 테마 K AI Presentation 경쟁사 표 Gamma 행 + 반증 신호 1번 | Gamma "$100M ARR·70M 유저·$2.1B 밸류(a16z)·월 100만 건" 뒤에 `([TechCrunch, 2025-11](https://techcrunch.com/2025/11/10/ai-powerpoint-killer-gamma-hits-2-1b-valuation-100m-arr-founder-says/))` 추가 |
| D10-3 | `11-phase1-market-research.md`, 테마 C TTS SaaS 경쟁사 표 PlayHT 행 | "2025년 12월 폐업" 뒤에 `([출처](https://gaga.art/blog/playht/))` 추가 |
| D10-4 | `11-phase1-market-research.md`, 테마 C TTS SaaS 반증 신호 3번 | "Chatterbox-Turbo 65% vs 25%(2026)" 뒤에 `([findskill.ai, 2026](https://findskill.ai/blog/best-open-source-tts-2026/))` 추가 |
| D10-5 | `11-phase1-market-research.md`, 테마 I/K Resume AI 반증 신호 2번 | "KraftCV 2026" → `([nonairesumes.com, 최신](https://nonairesumes.com/ai-detectors-in-ats-systems-2/))` 추가; "Glassdoor" → `([jobscan.co, 최신](https://www.jobscan.co/blog/can-ats-detect-ai-resume/))` 추가 |
| D10-6 | `11-phase1-market-research.md`, 테마 G TikTok 경쟁사 표 Fastmoss·Shoplus 행 | Fastmoss 사이트·PR에서 "3.8M 사용자" URL 확보 후 추가; Shoplus "800K 사용자" URL 확보 후 추가. 확보 불가 시 "(공개 수치)" → "⚠️ 출처 미확인" 교체 |

---

## 전체 품질 평가 (참고)

9라운드 보강으로 §4-2 항목 1~8·10은 완전히 충족됐다. 잔여 결함은 합성 파일(11-)에서 백업 파일(b2·b3)의 URL이 전파되지 않은 패턴이 반복되는 문제다. D10-2~D10-5는 백업 URL이 이미 존재하므로 복사·붙여넣기만으로 즉시 해소 가능하다. D10-1과 D10-6은 웹 검색 또는 ⚠️ 태그로 처리하면 된다. 수정 범위 좁음.
