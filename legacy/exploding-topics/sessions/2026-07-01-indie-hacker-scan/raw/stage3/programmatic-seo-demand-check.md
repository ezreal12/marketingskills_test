# Programmatic SEO — Stage 3 수요 크로스체크 (WebSearch, ET 밖)

접근일: 2026-07-02 (세션 오늘 날짜 기준)
조사자: Stage 3 deep-dive agent (programmatic-seo 담당)

## 1. G2/Capterra 리뷰 — 벤더 비교 중인 구매자 신호

### Alli AI (programmatic SEO 자동화 툴, WYSIWYG 방식)
- G2: **3.6/5, 9개 리뷰** (https://www.g2.com/products/alli-ai/reviews, 접근 2026-07-02)
- 타 소스(Capterra/Trustpilot 종합)는 4.3-4.6/5로 보고 — 플랫폼 간 괴리 있음, G2 원 소스가 더 보수적/신뢰 우선.
- 부정 피드백: "취소 시 변경사항 자동 삭제", "$250/mo에 대부분 추천사항이 사소하고 쓸모없음", "지원팀 부실, 계정삭제 거부"
- 출처: [Alli AI Reviews 2026 | G2](https://www.g2.com/products/alli-ai/reviews), [Alli AI for SEO Reviews 2026 | Capterra](https://www.capterra.com/p/172874/alli/reviews/)
- **판정**: 리뷰 수 9개는 매우 적음(카테고리 성숙도 낮음의 신호) — "적극적으로 벤더를 비교 중인 구매자층"이 존재하긴 하나 규모는 작음.

### Byword AI (프로그래매틱 SEO 콘텐츠 생성 전용 기능 보유)
- 가격: $99/mo(25 articles) ~ $999/mo(300 articles) — 확인 (https://byword.ai/programmatic_seo, 접근 2026-07-02)
- Capterra: 페이지 존재 확인(https://www.capterra.com/p/10019325/Byword/) — 정확한 리뷰 개수/평점 텍스트 미확보(검색 요약에 숫자 미제공) → **⚠️ASSUMPTION: 정확 리뷰 건수 미확인, 재조사 필요(Rule1 등록)**
- 정성 피드백: 콘텐츠 반복적, WordPress 포맷팅 깨짐, 인터링킹 부정확 — "초안 도구"로만 이해하는 사용자 사이에서는 대체로 긍정적.
- 출처: [SEOmatic vs Byword AI 2026](https://seomatic.ai/vs/byword), [Byword Programmatic SEO Generator](https://byword.ai/programmatic_seo)

## 2. 구인공고 트렌드 — 예산 배정 신호
- Indeed: **894건**의 "SEO Programmatic" 관련 채용공고 확인(접근 2026-07-02) — 출처: [SEO Programmatic Jobs | Indeed](https://www.indeed.com/q-seo-programmatic-jobs.html)
- ZipRecruiter: "$102k-$74k Seo Programmatic Jobs (NOW HIRING) May 2026" 페이지 존재, 활성 채용 확인 — [ZipRecruiter](https://www.ziprecruiter.com/Jobs/Seo-Programmatic)
- 평균 연봉(SEO Programmatic 역할, 2026-05-09 기준): **$113,333/yr**, 대다수 $102,500-$121,500 범위 — 출처 동일 ZipRecruiter 요약.
- 직무 요구 스킬: Python/SQL 스크립팅 + SEO + GSC/Screaming Frog/자동화 플랫폼 — **인디 해커의 풀스택+LLM에이전트 스킬셋과 정확히 겹침** (채용 시장에서 "프로그래매틱 SEO 담당자"를 뽑을 여력이 없는 중소업체가 SaaS 툴로 대체 수요를 가질 가능성 시사, ⚠️ASSUMPTION 추론).
- **판정**: 구인공고 존재는 확인되나 894건이 "programmatic SEO" 전용 role인지 "SEO"+"programmatic"(광고 프로그래매틱 포함 가능성)이 섞인 수치인지 검색 요약만으로는 완전히 분리 확인 불가 → ⚠️ASSUMPTION(과대추정 가능성), 다만 기업이 이 스킬에 급여를 지불한다는 방향성 자체는 신뢰 가능.

## 3. 다크퍼널 — 커뮤니티 자발적 논의
- WebSearch로 "reddit r/SEO programmatic SEO discussion 2026" 쿼리 → **검색 결과 0건**(Reddit 콘텐츠가 표준 웹 검색에 잘 인덱싱되지 않음, WebSearch 도구 자체의 한계) — Rule1 체크리스트 등록 필요.
- 재시도 필요: `site:reddit.com programmatic SEO` 형태로 재검색 예정(아래 계속).

## 4. 경쟁 툴 추가 조사 (raw 파일 언급 PageFactory, Sheet2Site 등)

### PageFactory
- 가격: **$39/mo**(월간, 14일 무료체험) 또는 **$299/yr**(연간) — 단일 플랜, 무제한 콘텐츠 생성, 최대 50MB 데이터 처리, WordPress/Webflow 직접 배포.
- 포지셔닝: 코딩 불필요, 템플릿+스프레드시트 업로드 방식 — 초보자 친화적, 단 중복콘텐츠·낮은 콘텐츠 고유성 리스크 명시적으로 지적됨(위 §5 Google 크랙다운과 직결되는 구조적 약점).
- 출처: [PageFactory 공식](https://pagefactory.app/), [3 Best PageFactory Alternatives](https://seomatic.ai/blog/pagefactory-alternatives) (접근 2026-07-02)

### Sheet2Site
- 가격: Basic $29/mo, Premium $49/mo, Enterprise $349/mo(맞춤 도메인 10개, "enhanced programmatic SEO" 기능은 Enterprise 등급에만 포함) — 30일 환불보장.
- 트랙션: 창업자(Andrey)의 응대가 빠르고 우호적이라는 긍정 리뷰 다수, 그러나 정량적 리뷰 건수·평점 수치는 검색 요약에서 확보 못함(⚠️ 추가확인 필요).
- 출처: [Sheet2Site Pricing](https://www.sheet2site.com/pricing/), [Sheet2Site reviews | FitGap](https://us.fitgap.com/products/007942/sheet2site) (접근 2026-07-02)

### 가격대 종합
Alli AI(~$250/mo, 리뷰상 불만 소스) / Byword AI($99-999/mo) / PageFactory($39/mo) / Sheet2Site($29-349/mo) — **소형 pSEO 전용 툴의 실제 가격대는 대략 $29~$349/mo, 중간값 약 $49-99/mo**로 수렴. 이는 opportunity-evaluation.md §4D의 "$9/mo 가격트랩" 기준선(≥$49-99/mo 필요)과 부합 — 가격 자체는 솔로 이코노믹스에 적합한 범위.

## 5. 🚨 반증 신호 (규칙4 §4-2 8번 — 확증편향 검증을 위한 능동적 반대신호 탐색) — 핵심 발견

**Google이 2026년 한 해 동안 "scaled content abuse"(대량 템플릿 콘텐츠 남용)를 3차례 연속 핵심 업데이트에서 명시적 타깃으로 삼음:**

- **2026년 3월 코어 업데이트**: "scaled content abuse"를 스팸 정책 위반으로 명시적으로 지목. 수천 개의 근-중복 AI/템플릿 페이지를 생성한 사이트가 순위 60-90% 급락.
  - 출처: [Programmatic SEO After March 2026: Scaled Content Survival](https://www.digitalapplied.com/blog/programmatic-seo-after-march-2026-surviving-scaled-content-ban), [Google March 2026 Spam Update Explained](https://orangemonke.com/blogs/google-march-2026-spam-update/) (접근 2026-07-02)
- **2026년 5월 21일~6월 2일 코어 업데이트**: 자동화·광고도배형 콘텐츠를 직접 타깃. "프로그래매틱 페이지들이 며칠 내 디인덱싱." r/SEO에서 업데이트 후 72시간 내 -40%~-90% 트래픽 급락 보고 다수.
  - 출처: [May 2026 Core Update: Why Programmatic SEO Just Died](https://www.1clickreport.com/blog/google-may-2026-core-update-programmatic-seo-dead), [Core Roars Back — GSQi(Glenn Gabe, 업계 저명 SEO 분석가)](https://www.gsqi.com/marketing-blog/core-roars-back-google-may-2026-core-update-analysis/) (접근 2026-07-02)
- **2026년 6월 24-26일 스팸 업데이트**: 전 세계·전 언어 대상, scaled content abuse/scraped pages/doorway pages/AI-manipulation 명시적 타깃.
  - 출처: [Google June 2026 Spam Update — Semrush 블로그](https://www.semrush.com/blog/google-completes-spam-update-rollout/) (접근 2026-07-02)
- **업계 저명 분석가 Glenn Gabe(GSQi)**가 "Mt. AI" 용어를 만들어 이 패턴(AI콘텐츠로 급성장 후 Google 시스템이 감지·수동조치로 급락)을 반복 문서화.
- **결정적 교차검증**: pSEO의 대표 성공사례로 흔히 인용되는 **G2 자체가 프로그래매틱 페이지에서 852,000 방문(-85%) 손실**을 입음 — 업계 최고 수준 실행력을 가진 기업조차 타격.
  - 출처: [The downfall of G2's SEO has to be studied](https://marketingadvice.substack.com/p/the-downfall-of-g2s-seo-has-to-be) (접근 2026-07-02)

**해석**: "정교하게 실행하면(페이지당 고유 데이터·60%+ 차별화 콘텐츠) 여전히 작동한다"는 완화된 서술도 존재하나(예: [Rank Me Higher 2026 가이드](https://rankmehigher.co/learn/programmatic-seo-guide/)), **"단순 템플릿+AI로 대량생산" 방식(초기 pSEO 툴 대부분의 핵심 가치제안)은 2026년 한 해에만 3차례 연속 빅테크 알고리즘 업데이트의 명시적 타깃이 되어 실질적으로 파괴됨**. 이는 §5 리스크게이트 "빅테크 로드맵과 겹침"의 정신(비록 문자 그대로 "무료 번들링"은 아니나, "빅테크가 이 정확한 기법을 지속적·반복적으로 무력화하는 로드맵을 실행 중")과 사실상 동일한 위험 패턴이다.

## 6. G2 카테고리 성숙도
- G2에 "Programmatic SEO Software"라는 독립 카테고리 자체가 확인되지 않음(검색 결과는 전부 "G2가 pSEO로 트래픽을 얻는 사례"에 관한 것 — G2가 벤더 카테고리로 프로그래매틱 SEO 툴을 분류하고 있지 않음). Alli AI는 G2에서 일반 "SEO Software" 카테고리에 속한 것으로 보임 → **카테고리 자체의 시장 성숙도가 낮음**(독립 G2 카테고리가 없다는 것은 구매자 비교 프로세스가 아직 정형화되지 않았다는 신호).

## 7. Rule 1 — 접근 실패 체크리스트
- [ ] `reddit r/SEO "programmatic SEO" discussion 2026` (WebSearch) — Reddit r/SEO/r/bigseo 자발적 논의 확인 목적 — WebSearch 결과 0건(Reddit 콘텐츠 인덱싱 한계, site: 연산자 미지원) — 2026-07-02
- [ ] `site:reddit.com programmatic SEO worth it 2026` — 동일 목적 — WebSearch 도구가 site: 연산자 미지원 확인, 대체 쿼리로 우회했으나 직접 Reddit 스레드 URL은 확보 못함 — 2026-07-02
- [ ] Byword AI Capterra 정확 리뷰 건수·평점 — 검색 요약이 페이지 존재만 확인, 숫자 텍스트 미제공 — 2026-07-02
→ 규칙2(browsermcp 재조사 대상)로 이관 필요. 단, 위 5번 항목(Google 알고리즘 업데이트 반증신호)은 신뢰할 수 있는 복수 독립 출처로 이미 충분히 교차검증되어 반증신호 자체의 신뢰도에는 문제 없음.
