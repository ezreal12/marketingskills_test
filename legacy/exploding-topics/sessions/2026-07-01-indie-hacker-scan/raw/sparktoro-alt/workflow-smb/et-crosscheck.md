# Workflow Automation SMB 셀프호스팅 — ET 역검증

조사일: 2026-07-02. 도구: Playwright MCP, https://ko.semrush.com/app/exploding-topics/pro/database + /pro/(topic 상세). URL 경계 준수(공개 explodingtopics.com 미사용).

## 1. "n8n self hosted" (복합쿼리) — 결과 0건
- Trends Database 검색창에 "n8n self hosted" 입력 → **"No results found for n8n self hosted in the trends database. Please try a more broad, less specific keyword."**
- Rule1 등재 대상(복합쿼리 실패, synthesis.md에 반영 필요).

## 2. "n8n" (단순쿼리) — 결과 확보
- **N8n: Volume 1.83M, Growth +3700%(5년)** — https://semrush.com/app/exploding-topics/topic/n8n
- 토픽 상세 페이지 "About the Topic" 자동생성 설명(ET 자체 서술): **"Secure and AI-native workflow automation tool designed for technical users. It enables users to connect various applications, automate tasks, and insert custom code when necessary, with the option to host the tool on their own infrastructure, providing flexibility and control. N8n is particularly beneficial for developers and IT professionals seeking to streamline processes and enhance productivity through automation."**
  → ET 자체가 n8n의 핵심 포지셔닝으로 "self-host on own infrastructure"를 명시적으로 인지하고 있음 — 셀프호스팅이 n8n 브랜드 검색수요의 본질적 일부임을 뒷받침.
- 스크린샷: `screenshot-n8n-topic.png` (본 폴더)
- Related Trends 중 "n8n tutorial for beginners +51%" 확인(초심자 학습수요 존재, 즉 신규 유입 지속).

## 3. "self hosted automation" (복합쿼리) — 결과 0건
- **"No results found for self hosted automation in the trends database."** — Rule1 등재 대상.

## 4. "zapier alternative" — Activepieces 발견
- **Activepieces: Volume 22.2K, Growth +6200%(5년)** — n8n과 동일 니치(오픈소스/셀프호스팅 가능 워크플로 자동화)의 소규모 경쟁자가 별도로 존재·성장 중임을 확인. n8n(1.83M)과 볼륨 격차가 커 n8n이 압도적 카테고리 리더이나, 셀프호스팅 니치 자체의 성장은 n8n 단독 현상이 아님을 시사(카테고리 성장 신호).

## 정량 교차검증 판정 (규칙4 §6-3 기준)
- (a) SparkToro발 관련 키워드(셀프호스팅 관련 검색어)가 ET에서 검색량 데이터로 존재/추적 가능한가 → **부분 충족.** 복합쿼리("n8n self hosted", "self hosted automation")는 ET DB에 없으나, 핵심 브랜드 키워드 "n8n" 자체는 1.83M/+3700%로 압도적 존재. Activepieces도 22.2K/+6200%로 확인.
- (b) SparkToro get_tam으로 잠재고객 수 추정 → **본 세션에서는 SparkToro 리포트 신규생성 금지 원칙(CLAUDE.md §6-2) 및 무료 예시 리포트 6개 중 이 세그먼트에 정확히 매칭되는 리포트가 없어 미실행.** ⚠️갭.
- **종합: "부분 확인"** — (a) 충족, (b) 미확인.
