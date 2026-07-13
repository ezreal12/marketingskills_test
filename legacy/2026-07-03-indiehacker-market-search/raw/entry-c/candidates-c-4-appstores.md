# 후보 요약 — Entry C 하위 태스크: 앱스토어 리뷰마이닝 (Chrome Web Store · Shopify App Store · Zapier 디렉터리)

확인일: 2026-07-03 (`date +%F`로 확인). 순수 소싱 단계 — 스코어링/시장규모/킬러게이트/Go-No-Go 판단 없음. 모든 후보는 §4-2B 최소 깊이 기준(10개 이상 저평점 원문 실독, 동일 패턴 3건 이상 독립 반복)을 통과한 것만 "확정 후보"로 표기하고, 미달분은 "개별 신호(미확정)"로 별도 표기했다.

원본 근거(원문 전체 인용 포함): `raw/entry-c/chrome-webstore.md`, `raw/entry-c/shopify-appstore.md`, `raw/entry-c/zapier-directory.md`

---

## 총괄 요약

| 스토어 | 조사 앱 수 | 10+ 리뷰 기준 충족 | 확정 후보(3+ 독립 DP) | narrow-skill 매핑 |
|---|---|---|---|---|
| Chrome Web Store | 2 (+1 대체) | Monica Y / Page Assist **N** / Sider Y | 2 (Monica, Sider) | 둘 다 broad-skill (과금/구독 UX) |
| Shopify App Store | 2 (+3 대체) | Chatty Y / SmartBot Y | 2 (Chatty, SmartBot) | Chatty=broad, SmartBot=부분적 narrow(그라운딩 품질) |
| Zapier 디렉터리 (→Capterra 피벗) | 2 | Fireflies 부분(Cons기반) / Otter Y | 2 (오토조인 프라이버시, Otter 전사정확도) | 오토조인 프라이버시=**강한 narrow-skill 매치**, 전사정확도=broad |

**핵심 발견**: 6개 앱, 3개 스토어에 걸쳐 narrow-skill(온디바이스/양자화/엣지서빙/프라이버시) 앵커에 강하게 부합하는 확정 후보는 **Zapier 경유 Fireflies+Otter의 "오토조인 클라우드 봇 프라이버시 마찰"(18개 독립 DP) 단 1개**다. Chrome의 Page Assist(로컬 AI UI, 가장 직접적인 narrow 앵커)와 Shopify의 SmartBot 프라이버시 신호(Clovermead)는 둘 다 표본 부족으로 미확정에 그쳤다 — 이는 "니치가 조용해서"라기보다 "이번 조사 범위(스토어당 2개 앱)가 좁아서"일 가능성이 있어 갭으로 명시했다(gaps-c-4-appstores.md 참조).

---

# Chrome Web Store

## 확정 후보 1 — Monica: All-In-One AI Assist

- **출처**: https://chromewebstore.google.com/detail/monica-your-ai-assistant/ofpnmcalabcbjgholdjcjblkibolbppb/reviews (4.9/5, 32,096개 리뷰, 사용자 300만 명)
- **narrow vs broad**: **broad-skill**. 클라우드 멀티모델(GPT/Claude/Gemini) 래퍼의 결제/구독 투명성 문제로, 온디바이스 처리·양자화 전문성과 직접 관련 없음. (사고실험: "워터마크 제거가 로컬 모델로 무료 가능해진다면?"은 검증 없이 채택 안 함)
- **반복 불만 패턴**: 광고상 무료/포함처럼 보이는 기능(워터마크 제거·동영상 생성·상위 모델 접근)이 실제로는 결제벽 뒤에 숨겨져 있거나 크레딧이 급격히 소진돼 "속았다(scam/rip-off)"고 느낌
- **verbatim 근거 (5건, 서로 다른 언어·사용자·시기)**:
  1. pierson peng (영어, 2026-06-24, 1★): "This is a scam!!! I was supposed to get an image without any watermarks, but you stuck another watermark on it anyway!"
  2. Leandro Rocha (포르투갈어, 2026-07-02, 1★): "vocês, de forma discreta, forçam o login social do Google para capturar o nosso email ... Quando a gente faz o upload da imagem, vocês nos forçam a baixar a extensão!!!"
  3. Sebastien Drure (프랑스어, 2026-05-14, 1★): "J'ai essayé la génération de vidéo. Impossible, il faut payer."
  4. Michael (독일어, 2026-02-11, 1★): "vorsicht das rein abzocke die nemen mit absicht kosten version zb gemini 3 pro..."
  5. Alex de Souza1370 (터키어 hl, 2026-06-05, 1★): "even 1 star is too much"
- **10+ 리뷰 기준 충족**: **Y** — 약 111개 열람 (14개 언어 배치)
- **접근일**: 2026-07-03

## 확정 후보 2 — Sider: ChatGPT Sidebar + GPT-4o, Claude 3.5, DeepSeek & AI Tools

- **출처**: https://chromewebstore.google.com/detail/sider-chatgpt-sidebar-+-g/difoiogjjojoaoomphldepapgpbgkhkb/reviews (4.9/5, 113,100개 리뷰, 사용자 500만+)
  - **대체 배경**: 원 지시 후보 "Page Assist"(로컬 AI UI, narrow-skill 관련성 최고)를 먼저 조사했으나 235개 전체 리뷰 중 확정 저평점 2개뿐이라 10개 기준 미달 → Sider로 대체(아래 "미확정" 섹션 참조)
- **narrow vs broad**: **broad-skill**. 구독 해지 마찰·크레딧 소진·몰래 모델 다운그레이드는 broad 과금 설계 문제.
- **반복 불만 패턴**: 유료/프리미엄 구독이 약속한 가치를 온전히 주지 않음 — 크레딧 급속 소진, 고성능 모델 선택해도 몰래 저사양 전환, 유료/무료 경계 혼란, 기기 제한, 해지 자체가 막힘
- **verbatim 근거 (7건, 4개 언어)**:
  1. Tristan PhotoTris (프랑스어, 2026-06-25): "Impossible de me désabonner de leurs spams... détestable et illégale"
  2. Elisa B (프랑스어, 2026-05-25): "J'ai désinstallé Sider qui ne propose pas les IA de base gratuites"
  3. K T (일본어, 2026-02-11): 고성능 모델(GPT-5.2)이 "말없이 저성능 모델로 전환된다"("信用して使うことができない")
  4. Merdan Dowletow (터키어, 2026-05-25): "kredi tukeniyor"
  5. Uras Küçük (터키어, 2026-05-19): "credits deplete quickly during long conversations"
  6. Edward Lee (한국어, 2026-06-14): 기기별 등록 제한, "매우 단편적인 부족한 답변"
  7. May Day (한국어, 2026-04-24): "유료 써야지만 되는거였나?" — 헷갈리는 페이월
- **10+ 리뷰 기준 충족**: **Y** — 약 136개 열람 (14개 언어)
- **접근일**: 2026-07-03

## 미확정 — Page Assist - A Web UI for Local AI Models

- URL: https://chromewebstore.google.com/detail/page-assist-a-web-ui-for/jfgfiigpkhlkbnfnbobbkinehhfdhndo/reviews (4.8/5, 235개 리뷰)
- **narrow-skill 관련성 최고**(로컬 Ollama/WebLLM UI) — 그러나 확정 저평점 2건뿐이라 표본 미달, "확정 후보" 승격 불가
- 참고 인용: Sanjar Afaq (1★): "very bad onboarding... too complex" / Vasily (1★): "no clicking elements, no following links... effectively useless"
- **10+ 리뷰 기준 충족**: **N** (약 40개 열람, 확정 저평점 2건)

---

# Shopify App Store

## 확정 후보 3 — 앱 기술적 결함(버그/글리치/빈 화면)으로 고객 응대 유실

- **출처**: Chatty AI Chatbot & Live Chat — https://apps.shopify.com/chatty (1,807개 리뷰, 4.9/5)
- **narrow vs broad**: **broad-skill**. 일반 버그수정/안정성 엔지니어링 문제. (단, 원인이 "3rd-party AI API 지연→UI 프리징"이라면 온디바이스 서빙이 구조적으로 회피 가능한 실패모드일 수 있음 — 리뷰만으로 확정 불가, 추정으로만 남김)
- **반복 불만 패턴 + verbatim (6건 독립)**:
  1. Chic Marine (Canada, 2026-06-12): "App bugging. We lost 1 day of customer support... we cannot afford to lose customer trust."
  2. Nyche Hair (US, 2025-11-10): "it will be a blank white screen or it will say my website is blocked??? The AI is very unhelpful"
  3. AquaDoc (US, 2025-05-12): "It has so many glitches... It glitches when you're trying to talk to anyone."
  4. The Golden Bros (US, 2024-09-02, 12개월 초과·오래됨): "I had a page on my website and then it was gone because the app wasn't working properly."
  5. Majos (India, 2025-11-01): "Hi Null" 오류 메시지 및 채팅기록 로딩 이슈
  6. Nova Pets Store (Canada, 2025-08-06): "lots of issues with performance, AI response, assigning, etc."
- **10+ 리뷰 기준 충족**: **Y** (18개 원문 중 6개가 이 패턴)
- **접근일**: 2026-07-03

## 확정 후보 4 — AI가 매장 데이터 기반으로 부정확한 답변/추천 제공

- **출처**: SmartBot: Leading AI Chatbot — https://apps.shopify.com/smartbot (410개 리뷰, 4.7/5)
- **narrow vs broad**: **부분적으로 narrow 방향**(모델 그라운딩/파인튜닝 품질과 연결 가능)이나 반드시 온디바이스여야 해결되는 문제는 아님 — 클라우드 경쟁사도 동일하게 풀 수 있는 영역이라 narrow anchor와 과도하게 동일시하지 않도록 주의.
- **반복 불만 패턴 + verbatim (3건 독립)**:
  1. Kinkly Shop (Canada, 2025-04-30): "the bot is not very smart. It gave wrong answers regarding our Shipping Cost even though it's stated in the Shipping Policy."
  2. War Battle Games (US, 2024-11-16, 12개월 초과·오래됨): "LIMITED. GIVES WRONG RECOMENDATIONS"
  3. Mori Film Lab (Belgium, 2024-08-27, 12개월 초과·오래됨): "making very basic (and often wrong) suggestions"
- **10+ 리뷰 기준 충족**: **Y** (12개 원문 중 3개가 이 패턴)
- **접근일**: 2026-07-03

## 개별 신호 (미확정, narrow-skill 앵커와 가장 직접 연결되나 표본 1건)

- **SmartBot — 프라이버시/데이터 접근 우려**: Clovermead (Canada, 2024-07-27): "This SmartBot demonstrates impressive intelligence, as it was able to access and share internal information from our Shopify account. While this showcases its capabilities, it also raises significant privacy concerns." — 온디바이스 처리(매장 인프라 밖으로 데이터가 안 나감)를 마케팅 앵글로 쓸 수 있는 방향과 정확히 일치하나 **1건뿐**이라 확정 불가. 정확한 별점도 미확정(gaps 참조). 개발사 답변: "all data interactions are encrypted" — 역으로 고객이 접근범위/암호화를 스스로 검증할 길이 없어 불안해한다는 근본 문제 시사.
- **Rep AI — AI가 confident하지만 부정확**: Unicorn Snot (US, 2026-01-27): "Lots of confident-sounding answers that often don't actually address the question... I'm pulling the plug for now." — 앱 자체가 저평점 볼륨 부족으로 후보 제외됐던 앱이라 1건뿐.
- **과금/환불 불만** (Chatty 2건 + SmartBot 2건, 서로 다른 앱이라 "동일 앱 반복"으로 인정 불가, narrow-skill 매핑 없음)

---

# Zapier App 디렉터리 (→ Capterra 피벗)

**방법론 노트**: Zapier 자체 앱 페이지(zapier.com/apps/*)는 네이티브 별점 리뷰가 없는 순수 기술문서임을 재확인(recon 검증 완료). Zapier 디렉터리로 AI 앱을 식별한 뒤, 실제 리뷰는 Capterra에서 확보(G2/TrustRadius/Trustpilot은 전부 403 차단).

## 확정 후보 5 — "오토조인 클라우드 전사봇" 동의/프라이버시 마찰 (Fireflies.ai + Otter.ai 교차앱 확인)

- **출처**: Fireflies.ai (zapier.com/apps/fireflies/integrations; 리뷰 capterra.com/p/197037/Fireflies/reviews/) + Otter.ai (zapier.com/apps/otterai/integrations; 리뷰 capterra.com/p/202799/Otter/reviews/)
- **narrow vs broad**: **강한 narrow-skill 매치**. 클라우드 SaaS 봇이 참석자로 회의에 들어가 오디오를 제3자 서버로 전송해야 하는 구조 자체가 "intrusive," "auto-joins without asking," "privacy practices unclear," "not HIPAA compliant," "German clients [GDPR] 컴플라이언스 우려" 불만을 유발함. 온디바이스/로컬 전사(양자화된 로컬 ASR/LLM으로 사용자 기기 내에서만 처리)는 봇 계정이 통화에 들어가거나 오디오를 기기 밖으로 보낼 필요 자체를 구조적으로 제거 — 클라우드 사업모델에 묶인 Fireflies/Otter가 구조적으로 못 따라오는 진짜 moat 각도.
- **반복 불만 패턴 + verbatim (18개 독립 DP, Fireflies 13 + Otter 5)**:
  - Fireflies — Sarah P. (2★): "Mildly intrusive attendance in meeetings"
  - Fireflies — VR Communications Executive (5★, Cons): "aggressive default settings (e.g., auto-joining meetings)"
  - Fireflies — Patrik G. (5★, Cons): "the bot joining the meeting might feel slightly intrusive to some participants"
  - Fireflies — Andy B. (5★, Cons): "every single meeting had Fireflies automatically added"
  - Fireflies — Nisha H. (5★, Cons): "the bot physically joins the meeting as a guest, which can be distracting for clients"
  - Fireflies — Ellen W. (5★, Cons): "auto-join settings caused client complaints"
  - Fireflies — Jeroen V. (5★, Cons): "Entered unwanted calendar meetings; caused auto-recording complaints"
  - Fireflies — VR Owner Co-founder (4★, Cons): "Very intrusive in meeting tools...privacy practices unclear"
  - Fireflies — William M. (4★, Cons): "Serious privacy incident where unrelated private conversation was shared with clients"
  - Fireflies — Paula T. (4★, Cons): "Not HIPAA compliant like Plaud"
  - Fireflies — Max B. (4★, Cons): "compliance concerns from German clients"
  - Fireflies — Jodi T. (5★, Cons): "Unclear access to transcripts with sensitive topics"
  - Fireflies — Fabiano T. (5★, Cons, 2026-04-26): "The boot is visible for the meetings. It may soon be possible to have it without being visible..."
  - Otter — Katherine W. (4★, Cons): "Having it auto-join all of my meetings…took me a bit to figure out how to turn that off"
  - Otter — Kaitlin M. (5★, Cons): "I can't figure out how to uninvite Otter to some of my offline events"
  - Otter — Kayla H. (5★, Cons): "I don't like that it automatically invites itself to all my zoom meetings"
  - Otter — Alexander H. (4★, Cons): "The bot kept joining meetings without me and it wasn't obvious how to stop this."
  - Otter — Verified Reviewer/Student (5★, Cons): "The calendar sync started picking up things I didn't want to record."
- **10+ 리뷰 기준 충족**: **Y (부분적 주의 필요)** — 18개 독립 확보(3건 기준 대비 압도적)이나, 대부분 4-5점 리뷰의 "Cons" 섹션 발췌지 전용 저평점 리뷰가 아님(Fireflies는 진짜 부정 리뷰가 150개 중 1개뿐). 이 표본 구성의 차이를 다음 단계로 이월할 때 명시할 것.
- **접근일**: 2026-07-03

## 확정 후보 6 — 전사(transcription) 정확도 불안정 (Otter.ai)

- **출처**: Otter.ai — zapier.com/apps/otterai/integrations; capterra.com/p/202799/Otter/reviews/
- **narrow vs broad**: **broad/generic, 약한 매치로 플래그**. 핵심 ASR 품질 문제로 클라우드든 온디바이스든 어떤 ML 엔지니어도 개선 가능한 영역. "특정 억양/도메인에 맞춰 파인튜닝된 로컬 ASR"로 재구성해야만 narrow와 연결되는 억지스러운 각도 — 명시적으로 스트레치임을 표기.
- **반복 불만 패턴 + verbatim (8건 독립, 전부 진짜 1-3점 리뷰)**:
  1. Kelly M. (2★): "the inconsistency in transcription accuracy"
  2. Brad P. (3★): "Transcription Accuracy Was Hit or Miss"
  3. Julian L. (3★): "Transcription quality is mixed. Do not use if expecting perfection."
  4. Beatrice G. (2★): "The transcriptions that were given were often cut off and incorrect"
  5. Melanie L. (3★): "The transcriptions often come out very strange and inaccurate."
  6. Brian E. (3★): "it was different in the way it processed your speech"
  7. Ron Y./"Partner" (3★): "The transcript quality varies significantly based on computer speakers"
  8. Ricki O./"Copywriter" (3★): "it miss hears words and phrases"
- **10+ 리뷰 기준 충족**: **부분적** — 8개는 진짜 저평점 리뷰(14개 중), Cons 발췌 보강 포함 시 10개 초과하나 전용 저평점만으로는 8개.
- **접근일**: 2026-07-03

## 미확정 — Fireflies.ai 빌링/AI크레딧 불만

- Sarah P. (2★): "deceptive practices - bait and switch on minute limits" + 산발적 2건(Alex N., Andy F.) — 주제 결이 달라(사기/크레딧 충분성 등) 동일 패턴으로 인정 불가. **후보 아님.**

---

## 재료 추적표 (규칙 5-5)

| 이 단계에서 수집한 재료 | 개수 | 다음 단계(Stage 1 트리아지 등)에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| Chrome — Monica 확정 후보 | 저평점 5건 (111개 열람 중) | 이 문서(candidates-c-4-appstores.md)에 등록 완료. 이후 Stage 1 트리아지 착수 여부는 오케스트레이터의 다음 판단에 달림 | — |
| Chrome — Sider 확정 후보 | 저평점/불만 7건 (136개 열람 중) | 위와 동일 | — |
| Chrome — Page Assist 개별신호 | 저평점 2건 (40개 열람 중) | **N** — 표본 미달로 확정 후보 미승격, 단 "미확정" 섹션에 명시적으로 기록해 방치 아님. GitHub/r/LocalLLaMA 등 Entry C 본류 조사 결과와 교차보강 필요(갭으로 명시) | 10개 미달, 사유 기록됨 |
| Shopify — Chatty 확정 후보 | 6건 (18개 열람 중) | 등록 완료 | — |
| Shopify — SmartBot 확정 후보 | 3건 (12개 열람 중) | 등록 완료 | — |
| Shopify — SmartBot 프라이버시 개별신호(Clovermead) | 1건 | **N** — 표본 미달, "개별 신호" 섹션에 명시 기록. 추가 Shopify AI 앱 조사 필요(갭) | 1건뿐, 사유 기록됨 |
| Zapier — 오토조인 프라이버시 확정 후보 | 18건 (250개 열람 중) | 등록 완료 | — |
| Zapier — Otter 전사정확도 확정 후보 | 8건 (진짜 저평점 기준) | 등록 완료 | — |
| Zapier — Fireflies 빌링 개별신호 | 3건(결 다름) | **N** — 동일 패턴 아니라고 판단해 후보 미등록, 사유 명시 | 주제 불일치, 사유 기록됨 |

---

## 산출물 교차참조

- Raw backups: `raw/entry-c/chrome-webstore.md`, `raw/entry-c/shopify-appstore.md`, `raw/entry-c/zapier-directory.md`
- Progress: `raw/entry-c/progress-c-4-appstores.md` (개별 스토어 진행상황은 `_progress-chrome.md`/`_progress-shopify.md`/`_progress-zapier.md`에도 원본 보존)
- Gaps: `raw/entry-c/gaps-c-4-appstores.md` (개별 스토어 원본은 `_gaps-chrome.md`/`_gaps-shopify.md`/`_gaps-zapier.md`)
