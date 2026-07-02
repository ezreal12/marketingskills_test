# Exploding Topics 스킬 개선 계획 — 통합 백업 (리팩토링 명세서)

> **이 문서의 목적**: ET 스킬을 리팩토링하기 **전에**, 이번 세션에서 나온 모든 발언·브리핑·비판·개선안·웹 조사 내용을 1개 파일에 보존한다. 이 문서 자체가 리팩토링의 명세서(spec)다.
>
> - **작성일**: 2026-07-01 (`date +%F` 확인)
> - **출처 대화**: indie-opportunity-scan 세션 (Phase 1 PASS 후, 사용자와의 개선 논의)
> - **대상 스킬**: `.claude/skills/exploding-topics/SKILL.md` + `references/playwright-recipes.md`
> - **상태**: 리팩토링 미착수. 이 문서 승인 후 스킬 수정 예정.
> - **개선안 총량**: 17개 = 절차(넓이 1~7, 깊이 8~10) + 평가기준(11~17)

---

## 0. 한 줄 요약

이번 ET 스캔은 **단 하나의 구역**(`exploding × 고검색량 × AI/Tech × VC투자`)만 파서 40개+ 후보 중 ✅가 1개뿐이었다. 원인은 스킬이 **"지도"(뭐가 어디 있나)일 뿐 "전수 스캔 절차서"가 아니어서** 한 구역 캠핑을 막지 못한 것. 개선 방향은 스킬을 **(절차) 전수 스캔 + 깊이 사다리 + (기준) 가중 점수표**로 재설계해, "한 구역만 파기"와 "두 숫자만 읽고 끝내기"를 **구조적으로 불가능**하게 만드는 것.

---

## 1. 배경 — 이 문서가 나온 경위

1. Phase 1 시장 조사가 19라운드 적대적 검증 끝에 PASS(꼬리표 0개)됨.
2. 사용자가 결과 브리핑을 요청 → 40개+ 후보 중 ✅ 1개(딥페이크 탐지 API)만 추천됐음이 드러남.
3. 사용자가 **결론의 근거 충분성**을 비판적으로 검토하라고 지시 → 추천 결론이 가장 부실함을 확인.
4. 사용자가 "✅가 1개뿐인 건 너무 적다. ET로 보충할 방법은?"을 질문 → 방법론 5가지 도출.
5. 사용자가 "한 구역만 판 게 치명적. **모든 분야/구역을 전부** 확인해야 한다. 개선점을 통합해 스킬을 개선하라" 지시 → 절차 개선 1~7 설계.
6. 사용자가 "넓이는 됐는데 **각 분야 조사의 깊이**가 부족하다" 지적 → 깊이 사다리(개선 8~10) 설계.
7. 사용자가 "리팩토링 전 **웹을 적극 조사**해 개선 여지 재검토" 지시 → 외부 프레임워크로 평가기준 개선 11~17 도출.
8. 사용자가 "리팩토링 전 **전부 1개 md로 백업**" 지시 → **이 문서**.

---

## 2. Phase 1 조사 결과 브리핑 (컨텍스트)

### 무엇을 했나
1인 인디 해커(풀스택 웹/안드로이드/LLM 에이전트/파인튜닝)가 ET Pro로 발굴한 폭발 키워드 40개+를 각각 **① 시장 규모 ② 경쟁사 가격·트랙션 ③ 반증 신호(왜 하면 안 되는가)** 3축으로 데스크 리서치.

### 판정 분포
- ✅ **추천 1개**: Deepfake detection API (KYC·미디어·금융 B2B)
- ⚠️ **조건부(수직 특화만) ~10개**: GEO/AI-SEO, AI 챗봇(수직), appwrite, OpenReplay, Relevance AI, LoRA tooling, AEO, Kea AI(소형 레스토랑), AIApply, AI 면접연습, pSEO(고유데이터)
- ❌ **비추천 ~29개**: TikTok 분석, TTS, AI PPT, 레주메, 미팅노트, Tavily, GrowthBook, Infisical, Projectdiscovery, AI career coach, Spellbook, Browserbase, FastGPT, Composio, Zeffy, Topmate, Tiphaus, Hosthub, VanceAI, Tripo AI, Gretel/Tonic AI 등

### ❌ 의 4대 탈락 패턴
1. **이미 강자가 먹음** (ElevenLabs/Gamma/Linktree 독점)
2. **빅테크가 공짜 번들 내장** (Zoom/Teams/MS Word/구글)
3. **트렌드 주인공 = 그 회사 자신** (Tripo +8500%가 Tripo 본인의 성장; Composio도 동일)
4. **OSS 공짜 + 본인 이미 유료화 완료** (GrowthBook/Infisical/FastGPT)

### ✅ 딥페이크가 추천된 이유 (당시 논리)
- 돈 낼 고객 명확(KYC·미디어·금융 B2B)
- 상업 98% vs OSS 84.7% 정확도 격차가 "공짜로는 부족 → 유료 WTP" 방어
- 가격대 형성됨(Sightengine $29+, Hive $0.025/영상)

---

## 3. 결론 근거 충분성 — 비판적 재검토 (핵심)

**핵심 판정: 19라운드 검증은 "인용 위생(traceability)"을 검증했을 뿐, "근거 충분성"은 검증하지 않았다.**

| 결론 유형 | 근거 충분성 | 판정 |
|---|---|---|
| 39개 "만들지 마라"(❌/⚠️) | 공급측(경쟁·가격·번들) 증거 탄탄 | **대체로 충분** |
| 1개 "만들어라"(딥페이크 ✅) | 리포트밀 시장규모 + 블로그 1개發 통계 + 미검증 니치 | **불충분** |

### 구체 결함
1. **검증이 항목 9(출처 추적성)에만 매몰** → 항목 3·4·5(표본 적합성·크기·독립성)는 매 라운드 "✅" 도장만. 수요측 데이터로 보면 사실상 미충족.
2. **수요측 데이터 0**: 실제 잠재고객 목소리(인터뷰·VOC) 한 건도 없음. 전부 시장리포트·가격페이지·투자발표·2차 일화. 딥페이크 추천을 뒷받침하는 실제 KYC/미디어 구매자 DP = 0.
3. **출처 품질 미등급화**: 리포트밀(저품질 추정) ~13회 등장 — DataIntelo·Intel Market Research·Cognitive Market Research·Maximize·Data Bridge·Market Research Future·datainsightsmarket·Global Growth Insights. 정상 기관(MarketsandMarkets 8·Grand View 11·Mordor 6·Precedence 5)과 동급 취급.
   - **하필 추천 후보(딥페이크)의 핵심 숫자 2개가 최약체 출처**: 시장규모 `$1.84B`=Intel Market Research(리포트밀+날짜 미상), 정확도 격차 `98% vs 84.7%`=FuturaMo **블로그 1개**.
4. **추천이 자기 채점 기준 위반**: 빅테크 번들(AWS Rekognition 내장 명시됨)·펀딩 경쟁사(Reality Defender/Hive)는 다른 후보를 ❌시킨 논리. 딥페이크만 단일 블로그 통계로 ✅ 받음 → "이거라도 하나 추천하자" 편향 의심.
5. **ET 역설**: ET는 정의상 "이미 폭발=이미 붐빔". 폭발 키워드는 블루오션의 반(反)지표. 39개 탈락이 이를 증명했으나 결론으로 명명 안 됨.
6. **TAM은 있고 SAM/SOM 없음**: 딥페이크 "$1.84B"는 1인이 먹을 몫을 안 알려줌. KYC/미디어 구매자 수·예산 = 0. (TikTok 후보만 "1~5%만 유료"로 잘함)
7. **"수직 특화만" 10회 반복 = 발견이 아니라 도피**: 긍정 사례를 못 찾아 디폴트 처리한 희망.

### 공정하게 — 잘한 것
- 반증 신호 수집(§4-2 항목 8) 강함: PlayHT 폐업·Lorelight 폐업+창업자 자백·고용주 AI이력서 거부·빅테크 번들.
- 가격 대부분 1차 페이지 확인.
- "트렌드 주인공=회사 자신" 착시 일부 포착.
- 비가역 갭(WTP·트리거·전환율) §3에 정직히 명시.

→ **"만들지 마라"는 신뢰 가능. "만들어라"(딥페이크)는 현재 근거로 ✅ 불가, 정직한 등급은 "⚠️ 수요 검증 필요 1순위 가설".**

---

## 4. 근본 문제 — "한 구역만 팠다"

### 현재 스캔이 실제로 판 구역 (scrapes 파일 대조 확인)

| 축 | 이번 스캔이 쓴 값 | 뜻 |
|---|---|---|
| Growth 필터 | `exploding`만 | 가장 늦은·붐비는 단계 |
| Sort By | `Growth`만 | 성장률 1등 = 모두가 보는 것 |
| Volume | 사실상 High/Very High | 검색량 큼 = 이미 유명 |
| Category | Technology·Productivity·Marketing·HR·Cyber **5개만** | 20개 중 5개 |
| Startups 펀딩 | "VC가 검증한 문제"로만 | 자본 들어온 곳=점령 중 |
| Trending Products | **통째로 스킵** | — |
| Meta Trends | AI 내러티브 2개만 | 비AI 섹션 미수집 |

### 근본 원인
현재 스킬은 **"지도"**(섹션·버튼·필터 나열)일 뿐 **"경로(방법론)"가 없다.** 지도만 주면 사람은 가장 가까운 곳(AI/Tech, 폭발 성장)만 가고 "다 봤다"고 착각한다.

### 개선 철학
> 스킬을 **"지도"에서 "전수 스캔을 강제하는 작업 절차서"로** 바꾼다. 빠뜨린 구역이 있으면 **스킬 자체가 "아직 안 끝났다"고 막도록** 만든다.

---

## 5. 개선안 A — 넓이 (개선 1~7)

### 개선 1 — "전수 스캔 프로토콜" 신설
- ET 20개 DB 카테고리(+88개 드롭다운, Startups 24개, Products 18개)를 **커버리지 매트릭스(빠짐 점검표)**로 만들고, 전부 ✅ 또는 "스킵 사유 기록" 전엔 **결론 금지.**
- 커버리지 매트릭스 예시:
```
| 카테고리        | 회피정찰 | 기회발굴 | 상태   |
| AI             |   ✅    |   ❌    | 부분   |
| finance        |   ❌    |   ❌    | 미착수 |
| insurance      |   ❌    |   ❌    | 미착수 |
| ... (20개 전부) ...                      |
```
- **CSV를 주력 도구로**: 넓게 훑을 땐 'Export to CSV' 먼저, 깊게 볼 때만 snapshot. (CSV 버튼은 모든 섹션에 이미 있는데 안 썼음)
- CLAUDE.md 규칙 1(미열람 체크리스트)·규칙 5(progress 로그)와 연동.

### 개선 2 — "구역(Quadrant) 독트린" 신설
같은 ET라도 필터 조합에 따라 정반대 구역이 보인다. **두 패스 모두 의무.**
```
| 목적          | Sort By          | Growth    | Volume | Type       | 무엇이 보이나         |
| 패스A 회피정찰 | Growth           | exploding | High+  | brands     | 이미 이긴 강자(피할 곳)|
| 패스B 기회발굴 | Discovered Date  | regular   | Low    | non-brands | 빈 슬롯(들어갈 곳)    |
|              | / Lowest Volume  |           |        |            |                     |
```
- 패스 A만 하고 끝내면 **미완료**. A+B를 모든 카테고리에 돌려야 완료.
- ✅(블루오션)는 패스 B 구역에 산다 — 이번에 한 번도 안 연 곳.

### 개선 3 — "함정 경보(Traps)" 신설 (이번에 당한 함정 박제)
| 함정 | 뜻 | 이번 사례 |
|---|---|---|
| ET 역설 | 폭발=이미 붐빔. 고성장은 블루오션 반대 신호 | 40개 중 39개 탈락 |
| 단일기업 착시 | "+8500%"가 회사 1개의 성장 | Tripo·Composio |
| 헤드라인 숫자 유혹 | 큰 시장규모에 홀리지 마라, 내 고객 수가 진짜 | TikTok $64B인데 유료 1~5% |
| 공급측 전용 맹점 | ET는 관심만, "돈 낼지(WTP)"는 절대 못 알려줌 | 딥페이크 ✅인데 수요 0 |

### 개선 4 — "신호 해석법(Signal Interpretation)" 신설
1. **펀딩 양면**: 검증용(VC=진짜 문제) + **회피용**(이미 $10M+ 스타트업 있으면 피하고, Bootstrapped만 있으면 열림).
2. **단일기업 착시 판별**: Trends DB 토픽명이 Startups에 같은 회사명으로 또 뜨면 = 카테고리 아님.
3. **Volume → 내 몫(SAM/SOM) 추정**: "실제 유료 가능 비율"을 깎아 계산. (TikTok식 "1~5%"를 전 후보 의무화)
4. **brand vs non-brand**: non-brand 일반어 상승 + 지배 브랜드 없음 = 빈자리.

### 개선 5 — "다음 단계 핸드오프" 강화
- **ET 경계선 명시**: ET는 관심·경쟁·자본까지만.
- 수요·WTP → `customer-research` 스킬(ET로는 영원히 못 풂)
- 경쟁사 진짜 트랙션 → `competitor-profiling` 스킬
- 시장 규모 출처 등급 경고(리포트밀 금지) — 개선 17에서 구체화

### 개선 6 — "전수 스캔 레시피" 추가 (`playwright-recipes.md`)
```
1. 커버리지 매트릭스 표 생성(20개 카테고리 행)
2. 카테고리마다: a.패스A 필터→Export CSV→저장→매트릭스✅
                b.패스B 필터→Export CSV→저장→매트릭스✅
                c.실패 시→규칙1 체크리스트
3. 20개 전부 ✅ 전 결론 금지
4. CSV에서 후보 추출→규칙4 적대적 검증
```

### 개선 7 — Meta Trends·하위 트렌드를 "후보 생성기"로 격상
- 모든 섹션(Wellness·B2B·Food·DTC 등, AI만이 아니라) 순회.
- 각 카드의 **sub-trend chip**(작은 니치 토픽)을 후보 목록에 직접 투입.

---

## 6. 개선안 B — 깊이 (개선 8~10) — "깊이 사다리"

### 왜 필요한가 (사용자 지적)
개선 1~7은 **넓이**만 키운다. 넓이↔깊이는 한정 시간 안에서 서로 잡아먹어서, 전수 스캔을 강제하면 후보가 폭증해 **후보당 깊이가 더 얕아진다.** 즉 넓이 개선이 깊이를 악화시킨다.

### 안 쓴 ET 깊이 도구 (결정적 증거)
이번엔 후보마다 Volume+Growth 두 숫자만 읽고 넘어감. ET가 주는 깊이 데이터를 전부 방치:
| ET 깊이 도구 | 뭘 알려주나 | 이번에 썼나 |
|---|---|---|
| **Forecast 지표**(Growing/Stationary/Declining) | 곧 죽을지 | ❌ |
| **Channel Breakdown** | 수요가 어디서(레딧/유튜브/커뮤니티) 오는지 = 고객 위치+진입 경로 | ❌ |
| **Related Trends**(CSV 추출) | 인접 틈새 + 대체재(반증) | 거의 안 씀 |
| **15년 타임프레임** | 구조 변화 vs 반짝 유행 | ❌ (5년 기본값) |
| **Seasonality/Volatility/Sentiment** | 계절성·위험·여론 | ❌ |
| **Trend Analysis(/pro/search) Related Trends+Geo** | 특정 후보 심층·지역 차익 | 최소만 |

### 해결 — 깊이를 단계별로 배급하는 4단계 깔때기
| 단계 | 대상 수 | 깊이 | 쓰는 ET 깊이 도구 | 1건당 |
|---|---|---|---|---|
| **0. 스윕** | 수백 | 행만(Volume·Growth·Type) | CSV Export | 초 |
| **1. 트리아지** | 수백→수십 | Forecast·Speed·Seasonality로 기계적 컷 | 토픽 상세 Key Indicators | 1~2분 |
| **2. 중간 다이브** | 수십→~10 | Channel Breakdown(수요 위치)·Related Trends(대체재)·15년(유행여부)·Sentiment + 가격·경쟁 빠른 확인 | 토픽/스타트업 상세 풀 | 10~20분 |
| **3. 딥다이브** | ~10→3~5 | 풀 §4-2 + customer-research·competitor-profiling 핸드오프 + SAM/SOM + 실수요(Channel Breakdown에서 찾은 실제 포럼/서브레딧) | ET+외부 종합 | 시간 단위 |

- **개선 8 — "깊이 사다리" 섹션 신설**: 위 4단계 + 단계별 의무 깊이 체크리스트. "단계 N 요건 미충족 시 다음 단계 금지."
- **개선 9 — "ET 깊이 도구 활용법" 신설**: Forecast→단계1, Channel Breakdown·Related Trends·15년→단계2, 핸드오프→단계3. (Channel Breakdown 등 시각 전용 ⚠️ → 스크린샷 의무, 규칙 5 백업 연동)
- **개선 10 — 단계별 산출물 의무**: 각 단계 통과율(몇 개 들어와 몇 개 나갔는지) progress 로그 기록.

---

## 7. 개선안 C — 평가 기준 (개선 11~17) — 웹 조사로 발견

> 핵심 깨달음: 개선 1~10은 **절차**(어떻게 스캔/얼마나 깊게)를 고쳤지만, **각 후보에게 무엇을 물어볼지(기준)**는 비어 있었다. 외부 프레임워크들이 그 빈칸을 채웠다.

### 개선 11 — 이진 판정(✅/⚠️/❌)을 "가중 점수표"로 교체 ★ (최대 업그레이드)
- **근거**: 제품 기회 평가 표준은 가중 점수. POEM(고객·제품·타이밍·경쟁·재무), RICE(도달·임팩트·확신·노력), Weighted Scoring Model.
- **문제**: 이번 ⚠️ 10개가 전부 "수직 특화만"으로 뭉쳐 1등~꼴등 구분 불가.
- **넣을 것**: `점수 = 고통강도×W1 + 결제의향×W2 + 경쟁공백×W3 + 1인빌더적합×W4 + 타이밍×W5 + 유통접근×W6`. 빠른 첫 매출 목표→결제의향·유통접근 고가중.
- **효과**: 후보가 줄 세워짐 → 사용자 원래 목표 1번("랭킹된 기회 목록") 직접 충족.

### 개선 12 — "검색 의도(Intent)" 분류 ★ (빠른 첫 매출 직결)
- **근거**: 검색어는 정보형(70%)·내비형·상업형·거래형. 상업형("best X","X vs Y","X alternative")·거래형("buy","pricing")이 돈에 가까움.
- **문제**: 이번엔 검색량만 봤지 의도 미분류. 정보형은 검색량 커도 돈 안 됨.
- **넣을 것**: 후보 키워드를 4의도로 태깅, 상업형·거래형 가산. ET 볼륨은 의도 모름 → 수식어로 분류.
- **효과**: "검색량 큰데 결제 0" 함정 회피 + "○○ alternative 상승=이탈 고객 기회" 포착.

### 개선 13 — "Why Now?" 타이밍 분석 (NFX 3-force)
- **근거**: NFX 임계질량 이론 — ① 기반기술 ② 경제적 동인 ③ 문화·규제 수용. 핵심은 "임계점에 가장 가깝게 진입". Sequoia도 "Why now"를 피치덱 앞에.
- **문제**: ET는 "무엇이" 오르는지만, "왜 지금"은 안 줌. 이번엔 인과 미질문 → "이미 늦었나"도 모름.
- **넣을 것**: 후보마다 "왜 지금 폭발? 3개 힘 중 무엇? 지속되나, 임계점 지났나?"
- **효과**: 유행 vs 구조변화 구별 + 너무 늦은 진입 회피.

### 개선 14 — "유통 경로 + 개인 강점" 필터
- **근거**: 인디 해커 5대 기준 중 "명확한 유통 경로(유료광고 없이 닿나)"와 "개인 연결 필터(업종 경험·인맥)". 솔로 제품은 유통 실패로 죽음.
- **문제**: 이번엔 "만들 수 있나"만, "고객 어떻게 만나나"·"의뢰자 강점 일치하나" 미평가.
- **넣을 것**: 유통 점수(Channel Breakdown 근거) + 개인 강점 필터(의뢰자 역량/인맥 매칭 가산).
- **효과**: "좋은데 팔 데 없는" 제품 회피 + 불공정 우위 살린 우선순위.

### 개선 15 — "반복 고통 빈도 + 예산 권한" 차원
- **근거**: 구독 성립 = 고통이 매일·매주 반복 + 구매자가 예산 권한. 마이크로-SaaS는 고객 500~5,000명이면 충분, 1% 전환 흑자면 됨.
- **넣을 것**: 빈도 점검(잦을수록 구독 정당) + 예산 권한 점검 + 구체 SOM 임계("가격×500~5,000명=흑자?").
- **효과**: "연 1회 쓰는 걸 월 구독으로" 실수 회피 + 막연한 TAM 대신 바텀업 흑자 계산.

### 개선 16 — "지배자가 고객을 화나게 한" 진입 신호
- **근거**: 성공 마이크로-니치 패턴 = "지배자가 최근 가격 인상·기능 비대·세그먼트 무시로 사용자를 화나게 한 곳". r/SaaS "I wish there was a tool that…" 10회+ 반복 = 후보.
- **넣을 것**: 지배자의 최근 가격인상/기능비대/세그먼트 방치 탐색 + ET Related Trends "○○ alternative 상승"을 정량 지표로 + 포럼 "I wish…" 마이닝(단계 2~3).
- **효과**: 막연한 "빈 시장" 대신 이탈 고객이 모인 구체적 진입 지점.

### 개선 17 — "수요 검증 사다리 + 신뢰 출처 화이트리스트"
- **근거(a) 수요 검증**: 가장 강한 신호=돈 받는 것. 가짜문 랜딩 15%+ 전환 → 컨시어지/사전판매(10명 중 3명 결제) → Mom Test(미래 의향 말고 과거 행동).
- **근거(b) 출처 신뢰**: 바텀업(가격×ICP×빈도)으로 짓고 톱다운과 15% 이내 교차검증. 신뢰 출처=Statista·IBISWorld·Census·Crunchbase·업계협회·Gartner/McKinsey·SEC 10-K. 제네릭 리포트 회피.
- **문제**: 개선 5는 "출처 등급 매겨라"가 막연. 수요 검증은 "customer-research로 넘겨라"가 추상.
- **넣을 것**: 단계 3 끝에 수요 검증 사다리 의무(15%/3-of-10/Mom Test) + 시장규모는 바텀업 우선+톱다운 교차+리포트밀 금지 화이트리스트.
- **효과**: 이번 최악 결함 정통 차단(딥페이크 시장규모=리포트밀, 핵심통계=블로그 1개 → 바텀업+화이트리스트면 불통과).

---

## 8. 통합 funnel 그림

```
[입구 넓게]  20개 카테고리 × 2패스 (개선 1·2·6·7)
     ↓  수백 개
[단계1 트리아지]  Forecast 컷(개선 8·9) + 검색의도(12) + Why-now(13)
     ↓  수십 개
[단계2 중간]  Channel Breakdown·Related Trends·15년(8·9)
              + 유통/개인강점(14) + 빈도/예산(15) + 지배자불만(16)
     ↓  ~10개
[단계3 딥다이브]  핸드오프 + 바텀업 SOM + 수요 검증 사다리 + 신뢰출처(5·17)
     ↓  3~5개
[전 단계 관통]  가중 점수표(11)로 채점·랭킹
     ↓
[규칙4 적대적 검증]  PASS해야 사용자 보고
```

요지: **"넓게 훑되, 좁혀질수록 깊게 판다."** 한 구역 캠핑(넓이 실패)도, 두 숫자만 읽고 끝(깊이 실패)도 구조적으로 불가능.

---

## 9. 가중 점수표 초안 (개선 11 — 빠른 첫 매출 튜닝, 사용자 조정 필요)

| 차원 | 설명 | 가중치(초안) | 측정 근거 |
|---|---|---|---|
| 결제 의향(WTP) | 이미 유사 도구에 돈 내나 + 검색 의도(상업/거래) | **25%** | 경쟁사 유료 플랜 존재, 개선 12 |
| 유통 접근 | 광고 없이 타깃에 닿나 | **20%** | ET Channel Breakdown, 개선 14 |
| 경쟁 공백 | 지배자 없음 + 지배자가 고객 화나게 함 | **20%** | 개선 4·16 |
| 1인 빌더 적합 | 기술 범위 + 의뢰자 개인 강점 일치 | **15%** | 개선 14 |
| 타이밍 | Why-now 3힘 + 임계점 전인가 | **10%** | 개선 13 |
| 고통 빈도/시장 | 반복 빈도 + 바텀업 SOM 흑자 가능 | **10%** | 개선 15·17 |
| **합계** | | **100%** | |

> 각 차원 1~10점 → 가중합 → 0~100 정규화. 70점+ = 딥다이브 우선, 50~70 = 보류, 50미만 = 탈락.

---

## 10. 정직한 한계
1. ET는 여전히 수요측 WTP를 못 줌 — 개선들은 후보를 더 만들 뿐, 최종 검증은 1차 조사(포럼/인터뷰) 필요.
2. 저볼륨·초기 트렌드는 노이즈 큼 → 거짓 양성 증가, 깔때기 더 크게.
3. 저볼륨일수록 "시장 규모 미확인" 갭 증가(AEO에서 이미 겪음).
4. Trending Products는 대부분 물리 상품 → 1인 SW 적합 낮음(단 "셀러용 도구" SW 인접 각도 존재).
5. 가중 점수표 가중치는 주관적 → 사용자 조정 필요.
6. 깊이 사다리도 공짜 아님 → 단계별 배급으로 비용 관리.
7. 인용 프레임워크 다수 날짜 미상(에버그린 방법론, 치명적이진 않으나 §규칙 3대로 표기).
8. Channel Breakdown 등 ET 깊이 도구 일부 시각 전용(⚠️) → 스크린샷 필요.

---

## 11. 출처 목록 (웹 조사, 2026-07-01 확인)

### ET 자체 방법론
- [Content at Scale: Exploding Topics Pro Breakdown](https://contentatscale.ai/blog/exploding-topics-pro/) (날짜 미상) — 6개월 조기 탐지, 지속적 유기 성장곡선, 애널리스트가 트렌드 vs 유행 검증
- [Unite.AI: Exploding Topics Review](https://www.unite.ai/exploding-topics-review/) (날짜 미상) — 데이터 소스(Google/Amazon/소셜/팟캐스트)

### SaaS 아이디어 검증
- [WeArePresta: Startup Validation Framework 2026](https://wearepresta.com/startup-validation-framework-2026-the-ultimate-guide-to-testing-ideas/) (2026, 최신) — 30일 검증, 가짜문 15%, 컨시어지 사전판매 3-of-10, Mom Test
- [IdeaProof: How to Validate a SaaS Idea 2026](https://ideaproof.io/guides/how-to-validate-saas-idea) (2026, 최신)

### 마이크로-SaaS 니치 선택
- [Indie Hackers: How to Identify a Micro-Niche](https://www.indiehackers.com/post/how-to-identify-a-micro-niche-that-s-perfect-for-saas-founders-19b7fab8aa) (날짜 미상) — 5대 기준(반복 고통/WTP/갭/솔로빌드/유통), 예산 권한, 500~5,000명, 개인 연결 필터, 지배자 불만 신호, "I wish there was a tool that…"
- [VibrantSnap: Micro SaaS Ideas 2026](https://www.vibrantsnap.com/blog/micro-saas-ideas-profitable-niches-2026) (2026, 최신)

### "Why Now" 타이밍
- [NFX: Why Startup Timing is Everything](https://www.nfx.com/post/why-startup-timing-is-everything) (날짜 미상, canonical) — 임계질량 이론 3힘(기반기술·경제적 동인·문화/규제 수용)

### 유행 vs 트렌드
- [Motive PR: Trend vs Fad Using Google Trends](https://www.motivepr.co.uk/blog/trend-vs-fad-using-google-trends) (날짜 미상) — 산악 피크=유행, 꾸준상승=트렌드, 2~3년 확장, 교차 카테고리·플랫폼 다양성
- [Spate: How to Interpret Trend Signals](https://www.spate.nyc/blog/how-to-interpret-trend-signals) (날짜 미상)

### 기회 점수 모델
- [Product-Frameworks: POEM](https://www.product-frameworks.com/Poem-Framework.html) (날짜 미상) — 고객·제품·타이밍·경쟁·재무 5힘
- [ProductPlan: Opportunity Scoring](https://www.productplan.com/glossary/opportunity-scoring) (날짜 미상)
- [Productboard: Prioritization Frameworks](https://www.productboard.com/glossary/product-prioritization-frameworks/) (날짜 미상) — RICE, Weighted Scoring

### 검색 의도 분류
- [GreatApe: Search Intent Explained](https://www.greatape.digital/articles/seo/search-intent-explained-informational-vs-commercial-vs-transactional/) (날짜 미상) — 정보/내비/상업/거래, 수식어 분류
- [Yoast: Search Intent](https://yoast.com/search-intent/) (날짜 미상)

### 시장 규모 신뢰 출처
- [Scalepath: Best Market Sizing Data Sources](https://www.scalepath.io/post/best-market-sizing-data-sources-to-determine-total-addressable-market) (날짜 미상) — Statista·IBISWorld·Census·Crunchbase·Gartner·SEC 10-K
- [Qubit: Bottom-Up Market Sizing](https://qubit.capital/blog/bottom-up-market-sizing) (날짜 미상) — 가격×ICP×빈도
- [Waveup: Top-down vs Bottom-up 2026](https://waveup.com/blog/top-down-and-bottom-up-market-size-calculation/) (2026, 최신) — 15% 교차검증

---

## 12. 리팩토링 대상 파일 + 다음 단계

### 수정 대상
1. `.claude/skills/exploding-topics/SKILL.md`
   - 신설 섹션: 발굴 독트린(개선 1·2), 함정 경보(3), 신호 해석(4), 깊이 사다리(8), ET 깊이 도구 활용법(9), 평가 기준=가중 점수표+의도+타이밍+유통+빈도+진입신호(11~16), 핸드오프+검증사다리+출처 화이트리스트(5·17)
2. `.claude/skills/exploding-topics/references/playwright-recipes.md`
   - 신설: 전수 스캔 레시피(개선 6), 깊이 단계별 클릭 경로(개선 8·9)

### 다음 단계 (순서)
1. **(현재 단계)** 이 백업 문서 — 완료
2. 사용자 승인
3. 스킬 리팩토링 실행 (17개 통합)
4. (선택) 개선된 스킬로 indie-opportunity-scan **재실행** → ✅ 후보 보충
5. 규칙 4 적대적 검증 + 규칙 5 백업/progress 적용

---

# 【v2 갱신】 딥 리서치 통합 + Playwright 전용 필터링 — 최종 리팩토링 명세

> **갱신일**: 2026-07-01 (`date +%F` 확인)
> **경위**: v1(위 1~12장, 개선 17개) 작성 후, 사용자가 "리팩토링 전 딥 리서치로 개선 여지 재조사"를 지시. 5개 에이전트 병렬 웹 리서치(109회+ 검색, raw 2,126줄)로 **추가 후보 37개**를 발굴(`deep-research-synthesis.md`). 이후 사용자가 **"ET는 기존처럼 Playwright MCP로만 이용한다. 무관한 부분은 미리 제거하라"**고 지시. 본 v2는 그 필터링을 반영한 최종 통합 명세다.
> **입력 문서**: (a) 위 v1 17개, (b) `deep-research-synthesis.md`의 37개, (c) `deep-research-raw/agent{1-5}-*.md` raw.

## v2-1. Playwright 전용 제약으로 제거/변경한 항목

우리는 ET를 오직 Playwright MCP로 브라우저를 몰아서 사용한다. **ET API·타 유료도구·유료 애드온·공개 마케팅 사이트는 쓰지 않는다.** URL 경계 = `ko.semrush.com/app/exploding-topics/...`.

### ❌ 완전 제거
| 딥리서치 항목 | 원 아이디어 | 제거 이유 |
|---|---|---|
| II-1 ET API + n8n 자동화 | API 키로 자동 수집→n8n→AI 브리프 | ET API 미사용. 우리 자동화 = Playwright 레시피 자체 |
| II-3 유료 툴 스태킹 | ET+Glimpse+TickerTrends+Jungle Scout | 해당 구독 없음 + URL 경계상 ET 밖 불가 |
| I-6 TikTok Insights 애드온($59/월) | 틱톡 상품 화제성 | 유료 애드온(보유 불확실) + 1인 SW 빌더 ICP에 물리상품 부적합 → 보류 |

### ⚠️ 방식 변경 (가치는 유지, 수단만 Playwright에 맞춤)
| 항목 | 원 방식 | v2 방식 |
|---|---|---|
| CSV 주력(v1 개선1·6, II-2) | Export CSV로 넓게 훑기 | **browser_snapshot 화면 읽기를 주력.** Playwright 다운로드→열람 불안정 → CSV는 "되면 보조". UI 필터로 행수 선축소 + 필요한 열만 판독 |
| Related Trends CSV(II-2) | CSV 내려받아 스프레드시트 | 토픽 상세 Related Trends 패널을 **snapshot으로 읽어** 클러스터 정리 |
| 외부 교차검증(V-1·3·5) | — | ET 밖이나 **무료 웹**이므로 ET(Playwright) 아닌 **WebSearch/서브에이전트**로 수행(CLAUDE.md 허용). "ET=Playwright, 그 외 무료조사=기존 도구" 역할 분리 |
| Forecast/시각전용 지표 | 데이터 추출 | 화면에 보이면 **screenshot→이미지 판독**. 플랜 등급상 미표시 가능 → "보이면 사용, 없으면 규칙1 갭 기록" |

**요지**: 실질 제거는 API·타유료도구·유료애드온 3종뿐. 나머지 34개는 ET 화면 판독(Playwright) 또는 ET 밖 무료 웹조사(기존 도구)로 커버. 평가 프레임워크(ODI·T점수·감점레이어 등)는 "읽어온 데이터 해석"이라 도구 제약 무관.

## v2-2. 최종 통합 구조 (v1 17개 + 딥리서치 34개)

파일 3개로 구현한다.

### 📄 `SKILL.md` — 판단 두뇌 (methodology 신설, 기존 map은 reference로 유지)
| 섹션 | v1 | + 딥리서치 |
|---|---|---|
| 1. 발굴 독트린(전수 스캔+구역 독트린) | 1·2 | — |
| 2. 함정 경보 | 3 | V-2 GT정규화 · V-4 AI가짜볼륨 · V-6 미디어착시 · V-7 지역/공급측 착시 |
| 3. 신호 해석(5지표 조합★) | 4 | I-1 5지표조합★ · I-2 Speed · I-3 Peaked역발상 · I-4 특허/팟캐스트 |
| 4. 깊이 사다리 4단계 | 8·9·10 | (snapshot 방식 조정) |
| 5. 가중 점수표(심장) | 11~16 | III-1 ODI · III-2 빈도×강도 · III-4 감점레이어★ · IV-1 PLG점수 · VI-1 T점수★ |
| 6. 리스크 게이트(신설) | — | VI-5 블랙스완게이트★ · VI-3 API의존성 · VI-4 규제분류 · VI-2 Motte-Bailey방어성 |
| 7. 수요 교차검증(신설) | 17 | V-1 DarkFunnel · V-3 채용공고 · V-5 G2/Capterra |
| 8. 핸드오프+출처 화이트리스트 | 5·17 | — |
| (심화 참고 링크) | — | III-3 4힘 · III-5 PMF · III-6 스프레드시트대체 · VI-6 버티컬선별 · VI-7 Freemium/Trial · VI-8 복합SLA |

### 📄 `references/opportunity-evaluation.md` (신설) — 상세 평가 루브릭
가중 점수표 전문, ODI 공식, 빈도×강도 매트릭스, 검색의도 분류, T-점수 7신호, 리스크 게이트 5항, 방어성 로드맵, 수요 검증 사다리, 신뢰 출처 화이트리스트, 심화 6프레임워크.

### 📄 `references/playwright-recipes.md` (추가) — 손발
전수 스캔 레시피(snapshot 기반, CSV 아님) · 깊이 단계별 클릭 경로 · 5지표 판독 경로 · 시각전용 스크린샷 절차 · 각 단계 규칙5 백업/progress 훅.

## v2-3. 딥페이크 사례 Before→After (개편 검증용)
| 단계 | 개편 전(실제) | 개편 후 |
|---|---|---|
| 발굴 | AI/Tech 한 구역 | 20카테고리×패스A/B 전수 |
| 신호 | Growth만 | 5지표 조합 — Sentiment '공포성 부정' 포착 |
| 평가 | "정확도 98%"로 ✅ | 감점레이어+"코드=해자 아님" 판정 |
| 리스크 | 미점검 | 블랙스완 게이트가 AWS번들·펀딩경쟁사 조기검토 |
| 수요 | 리포트밀+블로그1개 | G2·채용공고·커뮤니티 교차검증+바텀업 SOM |
| 결론 | ✅(부실) | **⚠️ 수요검증 필요 1순위 가설**로 정직히 강등 |

## v2-4. 다음 단계
1. **(완료)** 이 v2 백업
2. SKILL.md + opportunity-evaluation.md(신설) + playwright-recipes.md 리팩토링
3. 규칙 4 §4-2B 적대적 검증(새 general-purpose, fork 금지) → PASS까지 보강
4. 커밋

---

*— v1은 논의 전체 백업, v2는 Playwright 필터링된 최종 실행 명세. 리팩토링은 v2를 기준으로 수행한다.*
