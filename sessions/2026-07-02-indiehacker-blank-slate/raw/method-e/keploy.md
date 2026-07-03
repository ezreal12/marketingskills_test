# Keploy — Method E 청중 프로파일링

조사일: 2026-07-02

## (a) 실제로 파는 것 / 타깃 고객
- Keploy: 오픈소스, AI기반 API/통합/E2E 테스트 자동생성 툴. 실제 API 트래픽을 캡처해 테스트케이스+mock/stub을 자동 생성(요구사항이나 프롬프트 기반이 아님). Go/Java/Node.js/Python 지원.
- 타깃: 백엔드 개발자, QA팀, 조직(소프트웨어 품질·출시속도 개선). CI/CD 파이프라인 통합.
- 출처: https://keploy.io/ , https://github.com/keploy/keploy , https://keploy.io/test-case-generator (확인일 2026-07-02)

## 인용문
> "Instead of generating tests from requirements or prompts, it captures real API traffic from your application and converts it into test cases with automatic mock/stub generation." (keploy.io 관련 검색결과 요약, 2026-07-02 확인)
> "Some users note a common challenge with the learning curve during initial setup and integration... 'Insufficient Information,' 'Editing Difficulties,' and 'Bug Issues'..." (G2 리뷰 요약, https://www.g2.com/products/keploy/reviews, 2026-07-02 확인)

## 발견한 인접 니즈 / 안 챙기는 불편함
- Keploy는 명시적으로 **백엔드 API 트래픽 기반** 테스트 생성에 특화 — 프론트엔드 UI/모바일 앱 E2E 테스트나 "아직 프로덕션 트래픽이 없는 신규 프로젝트/레거시 코드베이스"(트래픽 캡처 불가능한 상황)는 이 방식으로 커버되지 않는다.
- G2 리뷰에서 "초기 설정·통합 시 러닝커브"가 공통 챌린지로 언급됨 — 온보딩/셋업 난이도가 실제 불만으로 확인됨.
- Reddit 직접 인용은 확보하지 못함(검색 결과 없음) — 후속 재조사 필요, gaps.md에 기록.

## 도출된 인접 틈새 후보
1. **레거시/트래픽 없는 프로젝트 전용 테스트 생성 보조 서비스**: Keploy는 "실제 트래픽 캡처" 방식이라 신규 프로젝트·트래픽이 적은 내부 툴·레거시 시스템에는 적용이 어려움. 이런 프로젝트를 위한 코드 정적분석+AI 기반 테스트 생성(트래픽 무관) 틈새가 존재. (근거: Keploy 공식 문서가 트래픽 캡처 방식임을 명시, https://keploy.io/test-case-generator, 2026-07-02 확인 — 단, 이 갭에 대한 직접적 사용자 불만 인용은 확보하지 못해 근거가 제품 설계 설명에서의 논리적 추론 수준임을 명시)
