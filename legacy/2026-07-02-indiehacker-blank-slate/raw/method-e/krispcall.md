# Krispcall — Method E 청중 프로파일링

조사일: 2026-07-02

## (a) 실제로 파는 것 / 타깃 고객
- KrispCall: 클라우드 기반 통신(전화/SMS/음성메일) 플랫폼, 브라우저·모바일 앱에서 사용. 린(lean)한 중소규모 세일즈/서포트팀 대상.
- 타깃: 세일즈팀, 고객지원팀, CRM 연동·콜 분석이 필요한 중소기업.
- G2 4.5/5(리뷰 350+건). 출처: https://www.g2.com/products/krispcall/reviews , https://www.cloudtalk.io/phone-system-reviews/krispcall/ (확인일 2026-07-02)

## 인용문
> "Common complaints include limited Analytics, mobile app issues, and slow support during technical problems." (검색결과 요약, cloudtalk.io 리뷰 비교, 2026-07-02 확인)
> "'Number Issues' appears 22 times, 'Missing Features' 20 times, and 'Mobile App Issues' 18 times." (G2 리뷰 데이터셋 요약, 2026-07-02 확인)
> "dropped calls becoming a regular occurrence, number porting taking 3 days with complete communication blackout, re-verification requirements every two weeks on some accounts, inability to bulk-delete messages, and hidden fees not disclosed upfront." (검색결과 요약, 2026-07-02 확인)
> "The r/VOIP subreddit flagged KrispCall after multiple brand-new accounts posted nearly identical glowing reviews in a short period, and the moderators put KrispCall on a blacklist..." (검색결과 요약, r/VOIP 관련, 2026-07-02 확인 — ⚠️ 이 항목은 KrispCall 자체의 마케팅 신뢰성 이슈이며 이번 조사의 "인접 틈새 후보" 근거로는 사용하지 않음, 참고용으로만 기록)

## 발견한 인접 니즈 / 안 챙기는 불편함
- **콜 분석(Analytics) 기능이 제한적**이라는 반복 불만 — CRM 연동이 필요한 세일즈팀에게는 핵심 니즈인데 네이티브 분석이 얕음.
- **번호 포팅(number porting) 시 3일간 완전 통신 블랙아웃**, 격주 재인증 요구 등 운영 마찰이 반복적으로 언급됨.

## 도출된 인접 틈새 후보
1. **VoIP 콜 분석/리포팅 레이어 (멀티 프로바이더 API 연동)**: KrispCall 등 저가 VoIP 툴의 네이티브 분석이 얕다는 반복 불만에 착안해, 여러 VoIP 프로바이더의 API에 연동해 세일즈팀에 필요한 콜 분석·리포팅·CRM 연동을 대신 채워주는 별도 SaaS 레이어. (근거: G2 리뷰 데이터셋 "Missing Features 20회, 제한적 Analytics" 반복 언급, https://www.g2.com/products/krispcall/reviews, 2026-07-02 확인)
