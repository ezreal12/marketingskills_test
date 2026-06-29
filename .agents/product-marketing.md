# Product Marketing Context — NDT Field Reporting App

*Last updated: 2026-06-28*
*Source: Phase 1 market scan (11 adversarial verification rounds, PASS), deep-research (102 agents)*

---

## Product Overview

**One-liner:** 1인 NDT 현장 기술자를 위한 온디바이스 AI 보고서 자동화 앱 — 현장에서 즉시 보고서 완성, 인터넷 없이도 작동.

**What it does:** NDT(비파괴검사) 현장 기술자가 스마트폰/태블릿으로 검사 중에 즉시 보고서를 작성할 수 있게 한다. 음성 입력·사진 자동 첨부·PDF 원터치 생성, 오프라인(ATEX 구역 포함) 완전 작동. LLM 양자화 기반 온디바이스 AI가 핵심 차별점.

**Product category:** NDT Field Reporting / Inspection Software  
(How customers search: "NDT reporting app," "NDT inspection software," "field inspection report app," "TOFD UT report software")

**Product type:** B2C / B2SMB SaaS (1인 기술자 대상)

**Business model:** 개인 월정액 구독. 목표 가격: $10–49/월. 크로스플랫폼 (iOS + Android).

---

## Target Audience

**Target customers:**
- 1인 NDT 현장 기술자 (프리랜서·독립 계약자)
- 주 검사 방법: UT, MT, PT, RT, VT
- 지역: 미국 (초기), 영어권 확장
- 근무 형태: 독립 계약자 또는 소규모 팀 (2–5인)
- 현재 보고서 작성: 손메모 → 귀가 후 Word/Excel 재타이핑

**Decision-maker:** 기술자 본인 (구매 결정 = 사용자 = 지급자)

**Primary use case:** 현장에서 검사 완료 직후 보고서를 끝내고 귀가. 재타이핑 불필요.

**Jobs to be done:**
- "현장에서 바로 보고서를 완성하고 싶다"
- "사진을 기록과 자동으로 매칭해줬으면 좋겠다"
- "고객마다 다른 양식에 맞게 빠르게 채우고 싶다"
- "폭발 위험 구역(ATEX)에서도 쓸 수 있는 앱이 필요하다"

---

## Personas

| Persona | Role | Pain | Value we promise |
|---------|------|------|-----------------|
| **Mike** — 프리랜서 UT 기술자 | 사용자 + 구매자 | 매일 1–2시간 재타이핑, 손메모 + 사진 짝 맞추기 노가다 | "현장에서 보고서 끝냄. 귀가 후 재타이핑 0분." |
| **Dave** — ATEX 구역 검사관 | 사용자 + 구매자 | 일반 폰·클라우드 앱 반입 금지, 현장에서 기록 불가 | "인터넷 없는 Zone 1 구역에서도 작동하는 AI" |

---

## Problems & Pain Points

**Core problem:** 현장에서 손메모 → 사무실에서 동일 내용을 다시 타이핑. 같은 일을 두 번 함. 사진과 측정값을 수동으로 매칭. 고객마다 다른 양식을 별도 관리.

**Why alternatives fall short:**
- **FloodlightSoft**: $250–1,500/월 팀 플랜, 1인 기술자 전용 저가 요금제 없음, AI 없음
- **weld-done.io**: 파일럿 1곳, App Store 미등록, 가격 비공개, 사실상 존재 불명
- **NDT Vault**: iOS 전용, 무료 오프라인 도구, 리뷰 0건, AI 없음, 자동화 없음
- **Word/Excel**: 재타이핑 필요, 사진 수동 첨부, 오프라인 OK지만 자동화 0
- **회사 제공 시스템**: 계약 현장별 상이, 독립 기술자에게 미제공

**What it costs them (quantified):**
- 재타이핑: 1–2시간/일 (VOC 직접 확인)
- 사진 매칭 오류로 인한 보고서 수정 시간
- 고객 양식 변환 수작업

---

## Competitive Landscape

**Direct competitors:**
- **FloodlightSoft** (floodlightsoft.com) — NDT 보고서 소프트웨어, 팀용 B2B, 1인 솔로 플랜 없음
- **weld-done.io** — NDT AI 스타트업 (Antler 프리시드), 파일럿 1곳, 실제 제품 미공개
- **NDT Vault** — iOS 전용 무료 오프라인 앱, 리뷰 0건, 2026 신생

**Indirect competitors:**
- Microsoft Word/Excel (현재 사실상 표준)
- 회사 지급 보고서 시스템 (현장별 상이)

---

## Differentiation

**Key differentiators:**
1. **온디바이스 AI (오프라인 작동)** — ATEX/밀폐 공간에서도 AI 보고서 자동화. 개발자의 LLM 양자화 전공이 해자.
2. **1인 기술자 전용 가격** — $10–49/월. 팀 요금제 경쟁사 대비 1/10 이하.
3. **크로스플랫폼 (iOS + Android)** — NDT Vault는 iOS 전용.
4. **즉시 사용 가능** — 파일럿 대기 없이 앱스토어 다운로드 후 즉시 사용.

---

## Market Size

- 미국 NDT 인력: 67,300–89,800명 (BLS O*NET, 2025)
- 독립 계약자 추정: ~10% = 6,700–9,000명 (txndt.com 2020, 오래됨)
- NDT 소프트웨어 시장 CAGR: 11.71% (Mordor Intelligence)
- NDT 검사 시장 전체: $14.99B–$22.86B (2025)

---

## ATEX Moat

- NDT 작업의 약 30–38%가 ATEX 구역 또는 밀폐 공간
- 일반 스마트폰·클라우드 AI 반입 불가 → 온디바이스 LLM 필수
- ATEX 인증 Android 기기 존재 ($1,100–4,600), 표준 앱 실행 가능
- 개발자의 LLM 양자화/파인튜닝 전문성 = 유일한 기술적 해자

---

## Verified VOC (5 independent data points)

1. ColossalDev — MT/PT/turbine 검사관: "MT powder in my hair... us call out guys" — 재타이핑 고통 직접 증언
2. 1muqdbm 스레드 N2-N7 응답자들 — "exactly what I've been looking for"
3. T1 — 양식 노가다 불만
4. T3 — 사진 짝 맞추기 불만
5. T4 — 재타이핑 불만

---

## Goals

**Business goal:** 독립 NDT 기술자 대상 $10–49/월 구독 SaaS. 초기 100 유저 → PMF 확인.

**Key conversion action:** 앱스토어 다운로드 → 7일 무료 체험 → 유료 전환.

**Current status:** 시장 조사(Phase 1 PASS 완료). Phase 2: 고객 발견 인터뷰 또는 경쟁사 심층 분석.
