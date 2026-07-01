# B3 Market Research: Resume AI + Meeting AI
Date: 2026-06-30
Agent: adversarial market research agent
Sources: WebSearch + WebFetch (Rezi, Resume.io, Otter.ai, Fireflies.ai, Fathom.ai pricing pages fetched directly)

---

## 기회 1: AI 레주메 빌더

### 시장 규모

- AI 레주메 빌더 앱 시장: 2025년 **$1.4B**, CAGR 17.2%, 2034년 $5.8B 전망
  (출처: https://dataintelo.com/report/resume-builder-ai-app-market, 날짜 미상, 최신)
- 전반적 레주메 빌더 시장: 2025년 **$8.86B** → 2026년 **$9.52B** (CAGR 7.4%)
  (출처: https://www.thebusinessresearchcompany.com/report/resume-builder-global-market-report, 최신)
- AI 레주메 도구 세부 수치: 2025년 **$470M**, CAGR 8%
  (출처: https://localaimaster.com/blog/resume-builder-market-analysis, 최신)
- ⚠️ 주의: 시장 조사 기관별 범위 정의 차이로 $470M~$8.86B까지 편차 큼. AI 특화 기준으로는 $1.4B이 가장 신뢰할 수 있는 수치.

### 경쟁사 가격

실제 가격 페이지 직접 WebFetch 확인 결과:

| 경쟁사 | 무료 | 유료 최저 | 최고 |
|--------|------|-----------|------|
| **Rezi AI** | O (레주메 1개, PDF 3회) | $29/월 (Pro) | $149 일시불 (Lifetime) |
| **Resume.io** | O (TXT 다운만 가능) | $2.95 (7일 트라이얼) → 이후 $29.95/4주 자동갱신 | $49.95/분기 |
| **Enhancv** | O (7일 한정) | 분기 요금제 (가격 페이지 렌더링 오류로 정확 금액 미확인) | 미확인 |

(Rezi 출처: https://rezi.ai/pricing, 2026-06-30 확인, 최신)
(Resume.io 출처: https://resume.io/pricing, 2026-06-30 확인, 최신)
(Enhancv 출처: https://enhancv.com/pricing/, 2026-06-30 확인, 가격 렌더링 오류)

실효 가격대: 월 **$10~$30** 범위. 무료 플랜 제공이 사실상 필수.

### 반증 신호

1. **시장 포화 극심 (가장 강력한 반증)**
   - 주요 리뷰 기사들이 "7 best", "10 best", "19 best" AI 레주메 빌더를 나열 중. 수십 개 이상의 완성도 높은 경쟁 제품 존재.
   - IndieHackers에서 직접 언급: "There's a lot of competition now." Matcha Resume 등 후발 주자 대부분 돌파 실패.
   - 상위 3개 플레이어가 시장 매출의 ~30%만 점유 — 나머지 70%를 수백 개 소규모 툴이 나눠 가짐 → 개별 단위 수익이 매우 낮음.
   - (출처: https://www.indiehackers.com/post/every-ai-resume-tool-gets-the-core-problem-wrong..., 최신)

2. **ATS AI 감지·고용주 거부 리스크**
   - KraftCV 2026 조사: **49%의 고용주**가 AI 작성 레주메를 거부할 것이라 응답.
   - Glassdoor 예측: 2025년 Fortune 500 50% 이상이 AI 감지 도구 도입 예정.
   - 역설: "AI 레주메 빌더"는 그 자체가 고용주 거부 대상이 되어 시장 수요를 스스로 위축시키는 구조.
   - (출처: https://nonairesumes.com/ai-detectors-in-ats-systems-2/, https://www.jobscan.co/blog/can-ats-detect-ai-resume/, 최신)

3. **IndieHackers 피로 + 차별화 불가**
   - "Dozens of AI resume builders... many acting like copies of one another" (Kickresume 리뷰)
   - 핵심 기능(ATS 최적화, 커버레터 자동생성, 템플릿)이 이미 상품화됨. 신규 진입자가 낼 수 있는 기술적 차별점 거의 소진됨.
   - (출처: https://www.kickresume.com/en/help-center/best-ai-resume-builders/, 최신)

---

## 기회 2: AI 미팅 노트 테이킹

### 시장 규모

- AI 노트 테이킹 시장: 2025년 **$623.5M** → 2026년 **$740.4M**, 2035년 **$3.48B** (CAGR 18.75%)
  (출처: https://www.precedenceresearch.com/ai-note-taking-market, 최신)
- AI 미팅 어시스턴트 시장(광의): 2025년 **$1.20B** → 2026년 **$1.42B**
  (출처: https://www.databridgemarketresearch.com/reports/global-ai-meeting-assistants-market, 최신)
- AI Meeting Assistants Market: 2035년까지 **$6.28B** 도달 예측 (Precedence Research)
  (출처: https://www.precedenceresearch.com/ai-in-meeting-assistants-market, 최신)
- ⚠️ 주의: 시장 성장률은 높으나, 플랫폼 내장 추세가 독립 SaaS 수요를 잠식 중 (아래 반증 참고).

### 경쟁사 가격

실제 가격 페이지 직접 WebFetch 확인 결과:

| 경쟁사 | 무료 | 유료 최저 | 비고 |
|--------|------|-----------|------|
| **Otter.ai** | O (300분/월, 3개 플랫폼 연동) | $8.33/월(연간) / $16.99/월(월간) | Business $19.99/월(연간) |
| **Fireflies.ai** | O (400분 팀 스토리지, 무제한 트랜스크립션) | $10/월(연간) / $18/월(월간) | Enterprise $39/월(연간) |
| **Fathom** | O (**무제한 녹음 + AI 요약** 무료) | $16/월(연간) / $20/월(월간) | Team $15/user(연간) |

(Otter.ai 출처: https://otter.ai/pricing, 2026-06-30 확인, 최신)
(Fireflies 출처: https://fireflies.ai/pricing, 2026-06-30 확인, 최신)
(Fathom 출처: https://fathom.ai/pricing, 2026-06-30 확인, 최신)

**핵심 문제: Fathom이 무제한 녹음+AI 요약을 무료로 제공** — 신규 진입자가 무료 플랜으로 경쟁하면 무조건 패배.

### 반증 신호

1. **플랫폼 네이티브 AI 내장 (가장 강력한 구조적 위협)**
   - **Zoom AI Companion**: 유료 Workplace 플랜(Pro 이상) 전체에 AI 요약 무료 포함. 추가 비용 없음. 2025년 Zoom AI Companion 3.0 출시(에이전틱 워크플로우 포함).
   - **Microsoft Teams Copilot**: Custom AI Summary 기능 2025년 12월~2026년 1월 롤아웃. Speaker Summary, Executive Summary 템플릿 내장.
   - **Google Meet Gemini**: Workspace Gemini Enterprise 추가 옵션($30)으로 AI 요약 제공.
   - → 기업 사용자 대다수가 이미 사용 중인 화상회의 플랫폼에서 AI 요약을 무료/저렴하게 받게 됨.
   - (출처: https://support.zoom.com/hc/en/article?id=zm_kb&sysparm_article=KB0058013, https://support.microsoft.com/en-us/teams/copilot/catch-up-on-meetings-with-microsoft-365-copilot-in-teams, 최신)

2. **시장 상품화(Commoditization) 가속**
   - HackerNews 스레드(2026): "AI note takers are flooding Zoom calls as workers opt to skip meetings" — 이미 novelty가 아닌 범용재로 인식됨.
   - 12개 이상 주요 플레이어: Otter, Fireflies, Fathom, tl;dv, Granola, Fellow, Jamie, Krisp, Read.ai, Notion AI, Grain, Avoma.
   - Fireflies: "75% Fortune 500 adoption" 주장. Fathom: G2 5.0점 6,000+ 리뷰.
   - (출처: https://news.ycombinator.com/item?id=44446916, 최신)

3. **Fathom 무료 플랜이 시장 하단을 잠금**
   - Fathom의 무제한 무료 티어(녹음+트랜스크립션+AI 요약)는 신규 진입자가 "충분히 좋은 무료 제품"으로 사용자 획득하는 경로를 원천 차단.
   - 유료화를 위해선 Fathom Free보다 훨씬 나은 가치를 제공해야 함 → 1인 팀이 감당하기 어려운 차별화 요구.
   - (출처: https://fathom.ai/pricing, 2026-06-30 확인)

---

## 종합 판단

| 항목 | 기회 1 (AI 레주메) | 기회 2 (AI 미팅) |
|------|------------------|-----------------|
| 시장 규모 (AI 특화) | $1.4B (2025) | $0.62B (2025) |
| 경쟁사 수 | 20개+ 주요 플레이어 | 12개+ 주요 플레이어 |
| 가격 하한 | $0 (Rezi 무료) | $0 (Fathom 무제한 무료) |
| 플랫폼 내장 위협 | 낮음 (LinkedIn 제외) | 높음 (Zoom/Teams/Google 모두) |
| 1인 빌더 진입 매력도 | 낮음 | 매우 낮음 |

**AI 레주메 빌더**: 1인 빌더에게 매력이 낮음 — 수십 개의 완성도 높은 경쟁 제품과 AI 감지 역풍이 겹쳐 차별화 포인트 확보가 매우 어렵다.

**AI 미팅 노트 테이킹**: 1인 빌더에게 더 매력이 낮음 — Fathom의 무제한 무료 플랜이 시장 하단을 잠근 데다 Zoom·Teams·Google Meet이 플랫폼 내장으로 빠르게 흡수 중이어서, 독립 SaaS가 생존할 여지가 두 기회 중 더 좁다.
