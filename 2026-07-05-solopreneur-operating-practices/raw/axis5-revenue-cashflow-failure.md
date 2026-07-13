# 축5 — 매출·캐시플로우 & 실패 사례 (deep-research 결과)

- runId: wf_35d8b63c-baf / taskId: w9sy4zlod
- 완료: 2026-07-05
- 통계: 5개 search angle, 17개 소스 fetch, 54개 클레임 추출, 25개 검증, 5개 confirmed / 20개 refuted, agent 99개(에러 4건, rate limit 재시도)

## 핵심 요약
검증 통과 클레임 5개 중 가격책정 전략·캐시플로우 버퍼·세금 처리에 대한 실질적 근거는 전무했다(관련 정량 클레임은 전부 3-vote에서 기각). 대신 확인된 것:
1. 수익 다각화의 실제 사례(Pieter Levels, 40개+ 프로젝트 포트폴리오) — high confidence
2. 개별 실패/피벗 서사 2건 — 수요 미검증으로 반복 실패(Marc Lou, medium confidence), 가치관 기반 이탈(익명 저자, low confidence)
3. 솔로프레너 통계 자체의 신뢰성 문제 2건 — 번아웃 87% 통계 오독(high confidence), Starter Story 평균수익의 생존자편향(high confidence)

**역설적 핵심 결론**: 이번 조사에서 유통되던 정량 통계(가격인상 92%/77%, 실행붕괴 72%, 언더프라이싱 58%, 번아웃률 54~87% 등)가 전부 3-vote 검증에서 기각됐다. 즉 "솔로프레너가 어떻게 가격을 매기고 세금을 처리하는지"에 대해 신뢰 가능한 근거는 사실상 없고, 있는 건 개별 서사와 "통계가 어떻게 왜곡·오독되는지"에 대한 경고뿐이다.

## Confirmed Findings

1. **수익원 다각화: 포트폴리오형 다중 프로젝트 (Pieter Levels)** [high]
   - 출처: solobusinesshub.com/success-stories/one-person-company-examples/, levels.io/projects(1차)
   - Nomad List, Remote OK, Photo AI 등 40개+ 독립 프로젝트 동시 운영. 특정 개인의 유명 사례이지 일반 관행이라는 통계적 근거는 아님.

2. **실패 사례 — 수요 검증 없는 반복 실패 (Marc Lou)** [medium — 1차 출처 hustleheads.net은 저품질/AI생성 추정]
   - 출처: newsletter.marclou.com(1차), hustleheads.net, IBTimes UK
   - 거의 30개 스타트업에서 "멋지다고 생각한" 아이디어 우선 → 실패 반복(스포츠팬 데이팅 앱, 고객 0명 서울 AI 스타트업, 커플장갑 이커머스 등) → 이후 "sell before you build"로 전환. **후속 클레임(전략 전환 후 $1.5M 매출 달성)은 검증에서 기각됨.**

3. **실패/이탈 사례 — 가치관 기반 거부** [low, 단일 블로그 자기보고]
   - 출처: medium.com/@panosangel1
   - "유해한 마인드셋/약탈적 마케팅 관행"에 동조 안 하겠다며 솔로프레너 모델 포기, 오픈소스 기반 모델로 전환.

4. **통계 신뢰성 문제 — 번아웃 87% 통계 오독** [high]
   - 출처: lonelyentrepreneur.com, Fortune/UCSF 2025 원 연구
   - "87%가 번아웃으로 실패"로 유통되나 원 연구는 "창업자의 87%가 불안/우울/번아웃을 **경험**했다"는 정신건강 유병률 통계일 뿐 실패 원인 통계가 아님. 번아웃-실패 인과 클레임(54%, 72% 등)은 전부 기각.

5. **통계 신뢰성 문제 — 수익 데이터 생존자/이상치 편향** [high]
   - 출처: starterstory.com/ideas/solopreneur/profitability
   - Stardew Valley($300M/년)와 Sync2Sheets($108K/년)를 같은 데이터셋에 놓고 "평균 연매출 $345만" 제시 — 극단적 이상치로 왜곡된 대표성 없는 평균.

## Refuted (기각된 클레임 — 인용 금지)
- 가격 인상 희망 92%/실행 77%, 리테이너 언더프라이싱 65%, 추천 의존 72% (전부 kenyarmosh.com, 0-3 기각)
- DesignJoy $200K/월, Photopea $2.8M/년 다각화 (solobusinesshub.com, 기각)
- 세금 25-30% 적립 권고, 수익다각화 일반 권고 (invoicefly.com, 기각)
- "실행붕괴가 실패 1위 원인" 72%, 언더프라이싱 58% (indiehackers.com 50개 분석 게시물, 기각 — 방법론 자체가 근거박약/추정치일 가능성)
- 번아웃률 54~87%대 각종 통계 (foundra.ai, cerevity.com, lonelyentrepreneur.com — 전부 기각)
- HN 댓글 1건(jlalkaka) — 1-2 기각

## 미확인/재조사 필요 (규칙1 연동 — gaps.md에도 기록)
- 세금 처리 방식(분기별 예납, 사업체 형태) — 검증 통과 근거 전무. IRS 공식 가이드/CPA 인터뷰 등 1차 출처로 재조사 필요.
- 캐시플로우 버퍼 구체 기법(N개월 운영비 적립 등) — 검증된 사례 없음. Indie Hackers/Reddit 원문 재조사 필요.
- 가격책정 정량 통계 — kenyarmosh.com 단일 출처 의존, 전부 기각. 대체 1차 출처(프리랜서 협회 설문 등) 필요.
- 실패 원인 정량 표본(indiehackers.com 50개 분석) — 원문 방법론 직접 확인 필요.
