# airgradient — Method E 청중 프로파일링

조사일: 2026-07-02

## (a) 실제로 파는 것 / 타깃 고객
- AirGradient: 오픈소스 하드웨어+소프트웨어 대기질(공기질) 모니터링 시스템(PM2.5, CO2, 온습도 측정). MIT 라이선스, DIY 조립형(무납땜)과 완제품(assembled) 둘 다 판매.
- 타깃: 3만명 이상의 참여 시민 커뮤니티(80개국 이상), 학생/교육자(교실 워크숍), 예산 민감 사용자(DIY가 완제품보다 ~50% 저렴), 소외지역 커뮤니티(오픈소스 하드웨어로 신뢰 가능한 설계 활용).
- 데이터는 AirGradient 플랫폼 또는 임의의 클라우드 백엔드로 전송 가능(옵션).
- 출처: https://www.airgradient.com/ , https://www.airgradient.com/blog/open-source-vision/ , https://www.airgradient.com/documentation/kb/kb-diy-the-airgradient-builds-overview (확인일 2026-07-02)

## 인용문
> "AirGradient has a community of more than 30,000 engaged citizens who have already deployed an AirGradient monitor... in more than 80 countries." (검색결과 요약, airgradient.com, 2026-07-02 확인)
> "The monitor displays PM2.5, CO2, temperature and humidity and can optionally send the data to the AirGradient platform or any other cloud backend for data logging." (검색결과 요약, 2026-07-02 확인)

## 발견한 인접 니즈 / 안 챙기는 불편함
- Reddit/포럼 검색은 결과 0건 — 접근 실패로 gaps.md 기록.
- 공식 자료상 AirGradient는 **하드웨어+원시 데이터 로깅**에 집중하고, "데이터를 행동으로 전환"하는 상위 레이어(예: 학교 교실 환기 타이밍 알림, 천식/알레르기 환자용 개인 맞춤 경보, 다지점 센서 데이터를 종합한 지역 커뮤니티 리포트/정책자료 생성)는 플랫폼이 기본 대시보드 수준으로만 지원하는 것으로 보임(공식 소개에 "optionally send to cloud backend"까지만 언급, 그 이상의 분석·알림 기능 설명은 확인되지 않음). 이는 직접 불만 인용이 아닌 제품 범위 설명에서의 추론.

## 도출된 인접 틈새 후보
1. **AirGradient(및 유사 오픈소스 센서) 데이터용 액션형 분석/알림 앱**: 학교·소규모 조직이 이미 보유한 raw 센서 데이터(PM2.5/CO2)를 받아 "환기 타이밍 알림", "교실별 리포트 카드", "학부모용 주간 요약" 같은 액션 가능한 형태로 가공해주는 경량 SaaS. 오픈소스 하드웨어 커뮤니티가 이미 존재(3만명+)하지만 데이터 활용 레이어가 얕다는 점에 근거. (근거: airgradient.com 공식 소개 자료의 기능 범위, 2026-07-02 확인 — 직접 사용자 불만 인용은 미확보, 논리적 추론 수준)
