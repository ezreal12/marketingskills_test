# wokwi — Method E 청중 프로파일링

조사일: 2026-07-02

## (a) 실제로 파는 것 / 타깃 고객
- Wokwi는 브라우저 기반 온라인 임베디드 시스템/IoT 시뮬레이터. Arduino, ESP32, STM32, Raspberry Pi Pico 등 마이크로컨트롤러와 센서·디스플레이·모터·WiFi를 가상으로 시뮬레이션.
- 타깃: 메이커/취미개발자(개인·교육자에게 100% 무료), 학습자(브라우저만 있으면 IoT 프로젝트 시작 가능), 전문 개발자(하드웨어 없이 프로토타입·디버깅), 교육기관(Classroom 플랜, 최소 5명, 커스텀 견적).
- VS Code 확장 연동 지원. HTTP/MQTT/JSON 등 실제 IoT 시나리오 지원.
- 출처: https://wokwi.com/ , https://docs.wokwi.com/guides/esp32 , https://wokwi.com/classroom , https://wokwi.com/pricing (확인일 2026-07-02)

## 인용문
> "Wokwi Classroom plans require a minimum of 5 students... custom quotation." (https://wokwi.com/classroom, 2026-07-02 확인)
> "instant, browser-based simulations let undergraduate engineering students experiment with real-world microcontrollers from day one, without wrestling with tool-chain installs or hardware shipping." (검색결과 요약, 출처: wokwi.com 관련 서드파티 기사, 2026-07-02 확인)

## 발견한 인접 니즈 / 안 챙기는 불편함
- Wokwi는 **시뮬레이션 전용**이다 — 시뮬레이션에서 실제 물리 하드웨어로 넘어가는 전환 단계(부품 구매 가이드, 실제 배선 시 발생하는 오류 디버깅, 시뮬레이터와 실물 간 동작 차이)는 커버하지 않는다. 문서에도 "prototype... before working with real hardware"라는 표현이 있어 실물 이관은 사용자 책임으로 남아있음을 시사.
- Classroom 플랜은 최소 5명·커스텀 견적 구조라 개인 튜터·소규모 부트캠프(5명 미만)·홈스쿨링 등은 사각지대일 가능성. (단, 이 부분은 가격표 최소인원 조건에서 추론한 것으로 직접 불만 인용은 확보하지 못함 — 정성적 추정)
- GitHub 이슈 리포지토리(wokwi/wokwi-features)는 확인했으나 구체적 이슈 본문까지는 이번 검색에서 확보하지 못함(제목 목록만 노출). 상세 불만 내용은 gaps.md에 기록.

## 도출된 인접 틈새 후보
1. **"시뮬레이터→실물 전환" 디버깅/구매 가이드 툴**: Wokwi로 설계 검증 후 실제 부품 구매·배선·실물 디버깅 단계에서 초보 메이커가 겪는 마찰을 줄여주는 체크리스트/AI 어시스턴트형 서비스. (근거: Wokwi 공식 문서가 "시뮬레이션 후 실물 작업"을 별개 단계로 명시하지만 그 전환 자체를 지원하는 기능은 없음)
