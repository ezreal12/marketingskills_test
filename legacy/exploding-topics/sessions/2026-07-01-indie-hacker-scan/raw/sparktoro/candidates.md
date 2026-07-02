# SparkToro 오디언스 후보 목록 (유일 출처)

> 이 파일은 SparkToro 오디언스 후보 17개의 **유일한 정본(single source of truth)**이다. 후보 관련 서술은 이 파일에서만 관리한다 — 다른 파일(phase-plan-and-candidates.md 등)에 후보 목록을 중복 서술하지 않는다.
>
> 이 파일은 규칙4 검증 라운드1~2에서 지적된 결함(인용 오귀속, 원문 왜곡, 확증편향)을 전부 반영한 최신본이다. 편집 시 새 후보/정정을 추가하려면 그 시점의 날짜와 근거를 함께 남긴다. **진행상태(pending/in_progress/completed, "~할 예정" 등 미래형 서술)는 이 파일에 적지 않는다** — 그런 정보는 `progress.md`에서만 관리한다. 이 파일이 다루는 것은 오직 "각 후보의 내용·근거가 무엇인가"이다.

## 총 17개 구성

1차 심층 재검토 9개(6개 번호 + 3개 무번호 배제후보) + 2차 비판적 검토 6개 활성(원 7개 제시 중 15번 완전제외) + 원래 제안 2개 = 9+6+2 = 17.

## 1차 심층 재검토에서 나온 후보

**원문과 일치 확인됨(4개):**
1. r/LocalLLaMA 로컬 LLM 취미·셀프호스팅 커뮤니티(762K 회원 실측, "구독료 없음"을 선호 이유로 명시) — synthesis.md 1355-1356행, 1392행.
2. Workflow automation SMB/기술팀 셀프호스팅 사용자(Zapier 고객 55%가 50인 미만, NO-GO는 세그먼트 반증이 아니라 순수 점수 문제) — synthesis.md 1157-1158행.
4. Obsidian PKM 파워유저("obsidian ai note taking" +4900%, 최고성장 파생어, 미승격 서브니치) — synthesis.md 937행.
8. LLM 양자화·모델 압축 연구 학계/ML 연구자(Private llm에 인접 세그먼트, 물리/화학 다의어 오염 주의) — synthesis.md 946행 부근.

**원문과 대체로 일치, 단 해석적 부가 서술 있음(1개):**
7. 기업 AI 거버넌스/컴플라이언스 담당자 — raw/db/finance-passB.md:77("AI-governance/AI-compliance... low apparent brand saturation"), synthesis.md:260 확인됨. 단 "4대 사망 후보와 완전 무관"이라는 강한 표현은 해석 부가이며 원문이 직접 주장한 문장은 아님 — Stage1 스코프 제외 자체는 사실.

**인용 오귀속으로 확인된 후보(1개, "확인됨"에서 제외):**
3. 인디해커/솔로 SaaS 창업자 — synthesis.md 1251행은 "인디해커를 오디언스로 검증한 근거"가 아니라, IndieHackers.com 포럼 게시물을 Programmatic SEO의 수요 크로스체크 다크퍼널 출처로 쓴 것이다(Programmatic seo Stage3 §6). 오디언스 자체를 직접 검증한 원문 근거는 없음 — 유통채널 성격의 부차적 관찰에 불과. 우선순위 최하.

**과장됨 재검토(3개) — 2개는 원문과 일치, 1개는 원문 왜곡:**
- Neovim/터미널 로컬 AI 코딩 개발자 — raw/topics/ai-code-assistant.md:50 "미개척 단정 근거 없음+빅테크 3사 겹침"과 일치, 타당한 배제.
- 기밀 회의에 봇을 못 쓰는 컨설턴트/변호사/의료진 — synthesis.md 938행에 "변호사/의사"라는 구체 직업군 없음, 일치, 타당한 배제.
- AI 채용툴 편향·규제 준수 감사 HR/법무 담당자 — raw/topics/ai-recruitment-tools.md는 실제로 "→'tools/free/best/powered' 등 상업성(툴 쇼핑) 검색의도 우세"라고 명시한다(이전 "일반 정보성 검색일 뿐"이라는 서술은 원문 왜곡이었음, 정정). 실제 배제 근거는 "빅테크(LinkedIn/Workday) 겹침 + 편향/규제 검색어 4건 raw 확인(컴플라이언스 리스크)"이며, 최종 배제 판정(우선순위 낮음) 자체는 유지.

## 2차 비판적 검토에서 나온 후보 (7개 제시, 15번 완전제외로 활성 6개)

9. MLOps/벡터DB ML 엔지니어 — 도구 장애로 검색 자체가 안 돼 판정불가로 방치됨(내용이 나빠서가 아니라 프로세스 이유) — synthesis.md 22행 확인.
10. 헤드리스CMS+Supabase 풀스택 개발자 — raw/topics/headless-cms.md:41은 실제로 "Related Trends 3페이지 전체 소진 결과 8개 경쟁 CMS(Strapi/Payload/Contentstack/DatoCMS/Directus/Storyblok/Wagtail+Sanity)가 raw로 직접 확인됨"이라는 **근거가 탄탄한 HOLD**였다(이전 "raw 미확인 추정일 뿐"이라는 서술은 반대방향 왜곡이었음, 정정). 근거가 약해서가 아니라 강해서(경쟁 이미 8개 확인) HOLD였던 것이므로, 부활시킬 논리 자체가 약함 — 3순위 배치에서 제외 검토 대상.
11. 전사(transcription) API 통합 개발자 — 브랜드만 존재, 제너릭 카테고리 자체가 없는 파편화 시장.
12. 디지털 노마드(원격근무 보험/서비스) — synthesis.md 272행("2개 독립 카테고리")·415행("3개 이상 카테고리 교차") 둘 다 존재하나 숫자가 서로 다름(약한 내부 불일치) — 정확한 카운트는 "2개 이상"으로 보수적 표기. 스킬셋 부적합으로 저평가.
13. 로컬 LLM 추론 인프라 개발자 — ET DB에 검색 0건, 카테고리 미형성 신생 니치일 가능성(수요 없음과 구분 필요) — synthesis.md:23 확인.
14. AEO/GEO(AI 검색 최적화) 실무자 — 이전 KILL 사유("Semrush 자사 제품과 경쟁")는 실제로는 **"Ai visibility tool"의 KILL 사유**(synthesis.md 449행)였다. AEO 자신의 실제 KILL 사유는 synthesis.md 451행 "Forecast=Declining, Volatility High(미디어 스파이크 의심)"로, **일반적인 시장성 리스크**다. "3개 카테고리 교차"라는 표현도 synthesis.md 자체 정정(45·64·104·177·312·367행)으로 이미 "Technology+Marketing 2개"로 정정된 옛 수치였다(정정 반영). **재평가: "2개 카테고리 교차 + 실측 미디어 스파이크 우려"로, 1순위에서 3순위로 하향.**
15. **완전 제외됨**: 소형 로펌 Legal AI — raw/topics/legal-ai.md:28,31 확인 결과 "Harvey AI 등 유니콘 지배"는 원문과 일치하나 "소형 로펌은 비어있다"는 원문 어디에도 없는 추론. 근거없는 추론이므로 별도 WebSearch로 소형 로펌 AI 채택률을 먼저 확인하기 전까지 후보 목록에서 제외.

## 원래 제안된 2개 (별도 트랙)

- 규제산업 사내망 AI 개발자/IT담당자 — Private llm 니어미스(49.0/100, 커트라인 50점에 1점 부족) 파생, 세그먼트 한정적 리스크(Apple 온디바이스는 B2C만 위협)와 Quantization/Offline ai/Ai framework HOLD 후보를 종합해 도출.
- 안드로이드/모바일 저사양 AI 개발자 — 스킬셋 직결이나 ET 근거는 약함, SparkToro로 먼저 검증 필요. (인디해커 4대 스킬셋 중 안드로이드가 후보 목록에서 상대적으로 저활용됨 — synthesis.md "양자화" 계열 언급 89건 vs "안드로이드" 12건.)

## 최종 우선순위 (규칙4 검증 라운드1 반영)

- **1순위 유지**: r/LocalLLaMA(1), Workflow automation SMB(2), Obsidian(4).
- **1순위→3순위 강등**: AEO/GEO(14) — KILL사유 오귀속 정정, 카테고리교차 2개로 정정.
- **3순위, 제외검토**: 헤드리스CMS(10) — 근거탄탄한 HOLD로 재확인돼 부활 논리 약함.
- **완전 제외**: 소형 로펌 Legal AI(15).
- **4순위(최하)**: 인디해커(3), 디지털노마드(12), AI채용툴.

## Pass A/B 원류 분석

CLAUDE.md 6-3 입구A-1의 "Pass B 최소 40%" 기준에 대한 부분 계산(추적 가능한 3건만): r/LocalLLaMA→Private llm(Cybersecurity **Pass B**), Obsidian→Ai note taking(Productivity **Pass B**), 기업AI거버넌스→Finance **Pass B** — 이 3건은 전부 Pass B. 나머지 14건(Workflow automation·양자화·디지털노마드 등)은 Meta Trends·Batch D 신규검색 등 Pass A/B 이분법 바깥 트랙에서 나와 원류 자체가 분류 불가능하다 — 3건만으로 전체 모수(17개) 대비 "40% 이상"을 계산하는 것은 나머지 14개를 임의로 Pass A 취급하는 오류이므로 하지 않는다. 확정 분류 가능한 3건은 전부 Pass B라는 긍정적 신호는 있으나 전체 기준 충족 여부는 확정할 수 없다. (⚠️ASSUMPTION, 규칙4 라운드13 지적 반영 — 헤지: 이 공백과 "방법B/ET Pass B 재스윕 미실행"이 실제로 같은 인과 사슬인지는 검증되지 않았다. 확실한 것은 둘 다 "17개 후보 중 다수의 ET Pass A/B 원류 정보가 애초에 기록되지 않았다"는 같은 데이터 부재에서 파생된 별개의 두 증상이라는 관찰뿐이다. 해소상태·담당 태스크는 gaps.md 항목2가 유일 정본, 여기서 재서술하지 않는다.)

## 방법E(경쟁사 인접 틈새) 드롭 관련 사실

방법E는 초기 논의에서 제안된 후 후보 발굴 과정에 반영되지 않았다. 추정 사유: CLAUDE.md 규칙6-3이 이 세션 후반부(SparkToro 전환 이후)에 신설되어, 그 이전에 발굴된 17개 후보에는 반영될 기회가 없었다는 것이나, **이 설명 자체는 독립적으로 검증 불가능하다** — SparkToro 전환 논의 전체가 실시간 기록 없이 사후 재구성된 것(규칙5 위반 인정, phase-plan-and-candidates.md 참조)이라 시간순서를 검증할 로그가 없다. 확정적 사실이 아니라 정황상 추정으로만 취급한다. (이 드롭의 해소상태·담당 태스크는 gaps.md 항목4가 유일 정본 — 여기서 재서술하지 않는다.)
