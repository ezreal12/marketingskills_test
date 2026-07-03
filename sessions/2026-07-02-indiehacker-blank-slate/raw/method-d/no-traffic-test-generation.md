# Method D — 트래픽 없는 프로젝트용 AI 테스트 생성 보조 (Keploy 기반)

- 확인일: 2026-07-02
- 판정: **KILL**

## 경쟁사 펀딩
- Qodo(구 CodiumAI) 총펀딩 $51M(Seed $11M 2023 + Series A $40M 2024, Susa Ventures·Square Peg 등). https://techcrunch.com/2024/09/30/qodo-raises-40m-series-a-to-bring-quality-first-code-generation-to-the-enterprise/

## 빅테크 로드맵 겹침
- 확인 안 됨(단, GitHub Copilot의 테스트 생성 기능도 인접 리스크 — 별도 검증 권장).

## 판정 근거
Qodo는 명시적으로 "소스코드 정적분석 기반 테스트 생성"(트래픽 캡처 아님) 방식으로 IDE 플러그인(VS Code·JetBrains)을 제공 — 정확히 이 후보가 겨냥한 "트래픽 없는 프로젝트용 AI 테스트 생성" 각도와 100% 일치. 총펀딩 $51M로 킬조건 충족.

## 다른 각도 검토
Qodo는 범용 코드베이스 대상 — 특정 언어/프레임워크(예: 임베디드 C, 레거시 COBOL 등) 특화는 카브아웃 가능성이나 명확히 다른 세그먼트는 아니라 이 각도는 전체 킬로 판정.
