# Raw — 경쟁사/플랫폼리스크/TAM 근거 (2026-07-04, WebSearch)

## 경쟁사 확인
- **dontkillmyapp.com / GitHub urbandroid-team/dont-kill-my-app**: 1.7k stars, 10k forks, 181 open issues, 871 commits(WebFetch 2026-07-04). 완전 무료/오픈소스(CC-BY-4.0), 상용화 흔적 없음. 최근 오픈이슈(2026-06~07)는 벤더 페이지 피드백류이며 AI/LLM/체크포인트 관련 이슈는 검색상 발견 안 됨(체크리스트 대상).
- **RunAnywhere.ai (YC W26)**: Android/iOS/Flutter/RN 크로스플랫폼 온디바이스 AI SDK. "SDK license + model hosting: varies" 문구로 유료화 시사하나 구체 가격/펀딩액 비공개(WebSearch로 미확인). **체크포인트/재개 또는 OEM 백그라운드킬 회피 기능은 명시적으로 다루지 않음**(모델 다운로드 재개는 있으나 추론 중단 재개와 다른 기능). Method D 관점에서 이 각도의 직접 경쟁사는 아님, 단 인접시장 경쟁자로 감시 필요.
- **Nexa AI (Qualcomm 파트너, Series A $16.5M — C07 킬근거로 이미 확인됨)**: Android SDK 문서/릴리스노트에 "resume download" 기능만 확인, 백그라운드킬 대응/체크포인트 재개 기능 명시 안 됨. C09 각도 직접 경쟁 아님(재확인).
- **결론**: Method D 재확인 결과 이 좁은 각도(OEM킬회피+체크포인트재개)에 펀딩$10M+ 직접경쟁사 없음 — Stage3에서도 PASS 유지. 단 WTP 직접증거(유료 상용 SDK)가 이 각도엔 전혀 없음 — 전부 무료 OSS/블로그 가이드.

## 플랫폼 리스크 (§5A)
- Samsung 공식: One UI 6.0부터 Android 14 타겟 앱의 foreground service는 정책 준수 시 정상 동작 보장한다고 공식 발표(→ OEM 비표준 최적화가 자체적으로 축소되는 방향).
- **Android 15**: dataSync/mediaProcessing 유형 FGS는 24시간 내 총 6시간 제한, 초과 시 `onTimeout()` 콜백 — Google 자체가 "6시간 지나면 앱이 스스로 정리해야 한다"는 새 네이티브 제약을 도입.
- **Android 16**: FGS에서 시작된 백그라운드 잡도 JobScheduler/WorkManager 쿼터 적용 강화.
- **Google Play 정책**: FGS 타입 선언 의무화 + "사용자 인지 가능한 핵심 기능" 근거·데모영상 제출 요구 — SDK가 정당화 안 되는 FGS 남용으로 오인되면 정책 위반 리스크.
- **해석 — §5A 부분히트로 분류**: OEM 비표준 킬 회피라는 "낡은" 각도는 Samsung 공식 정책 개선으로 점진 축소될 세그먼트(부분 노출). 반면 Android 자체의 신규 네이티브 타임아웃(6시간)에 맞춘 "체크포인트 저장 후 정상적으로 재개"라는 각도는 Google 로드맵과 **오히려 정합**(자기잠식 아님, Google이 만든 새 제약에 대응하는 정식 기능) — 이 각도는 리스크가 아니라 오히려 신규 수요 창출(Why-now) 신호. 두 각도를 구분해 카브아웃 문서화함(§5A 부분히트 원칙).
- 전체 auto-reject 사유는 없음(≥70% 단일플랫폼 의존은 맞으나 이는 이 니치의 본질적 특성이지 5A 나열 리스트의 "곧 무료로 번들링될 빅테크 로드맵" 조건과는 다름 — 부분 정합/부분 상충으로 캐스팅).

## TAM 데스크추정 (바텀업, §7)
- Android 개발자 전세계 약 630만명(2026, SQ Magazine/expandedramblings 등 — 출처 신뢰도 중간, report-mill류라 화이트리스트 미포함, 방향성 참고용).
- 이 중 온디바이스 LLM/엣지AI 추론 앱을 실제로 빌드하는 개발자/팀은 훨씬 작은 서브셋 — 신생 시장(Gemini Nano/MediaPipe 2025~2026 본격화)이라 자릿수 추정만 가능: 대략 수천~수만 팀 규모로 추정(⚠️ ASSUMPTION — 정밀 수치 출처 없음, 화이트리스트 소스 미확인 갭).
- 바텀업 가정: SDK 월 $49~99(distribution failure checklist 기준 최소가) × 유료고객 300~1,000팀 = 연 $18만~$120만 ARR. 1인 개발자 솔로경제성 기준(§2 SOM)으로는 성립 가능하나 스케일은 작음.
- Top-down 대조: On-device AI 시장 전체 2024년 $213억→2034년 $2,512억(CAGR 28%, Grand View Research/SkyQuest 등 report-mill류, 화이트리스트 미포함 — 참고용). 이 총 시장 대비 우리 니치(Android OEM킬회피 SDK)는 극히 작은 파편 — top-down 15% 대조는 사실상 무의미(전체 시장이 너무 넓어 15% 오차대조 자체가 성립 안 함). **갭으로 기록**: 정밀 top-down 수치 없음.

## 수요크로스체크 (§6)
- 구인공고: "Android 백그라운드서비스+배터리최적화 전문성"이 실제 채용 시장에서 명시적으로 가치있게 평가됨(KORE1/SecondTalent 등 채용가이드에서 별도 언급) — 회사들이 이 스킬에 예산 배정 중이라는 간접 증거. 단 "온디바이스 LLM 체크포인트 재개" 특화 채용공고는 발견 못함(일반 백그라운드서비스 스킬 수요만 확인).
- GitHub 활동도: dont-kill-my-app 181 open issues, 10k forks — 커뮤니티 크라우드소싱 활발, 실제 반복 고통의 강한 신호(집계지표). 단 §4-2-4가 요구하는 "5개 이상 독립 DP(개별 인용문)"는 이번 조사에서 개별 이슈 원문을 다수 열람하지 못해 미충족 — 체크리스트 등록.
- Dark Funnel: Reddit(r/androiddev) 실회원수 WebSearch로 확인 불가(구조적 한계, CLAUDE.md 규칙2 각주) — browsermcp 재조사 필요(도구 제약으로 이번 세션 미실행, gaps 등록).
