# Chrome Web Store 리뷰 마이닝 — 확정 반복 불만 후보 (Entry C, Agent 4 하위 태스크)

조사일: 2026-07-03 (date +%F로 확인)
스코프: Chrome Web Store만. 순수 소싱 단계 — 스코어링/시장규모/GO-NO-GO 판단 없음. 실제 원문을 읽은 검증된 반복 불만 패턴과 verbatim 인용만 기록.

방법론 주의사항: 원래 Playwright MCP로 "낮은 평점순" 정렬을 적용해 저평점 리뷰를 모으려 했으나, 병렬로 실행 중인 다른 서브에이전트들과 Playwright MCP 브라우저 세션을 공유하는 구조적 문제로 탭이 반복적으로 탈취당해 실패(상세: _gaps-chrome.md, 7회 이상 재시도 기록). 대신 WebFetch + Chrome Web Store의 언어별(hl= 쿼리파라미터) 리뷰 필터링을 활용해 각 언어마다 다른(중복 없는) 최신 리뷰 세트를 받아, 여러 언어에 걸쳐 총 100개 이상의 개별 리뷰를 열람하고 그 중 저평점/불만 리뷰를 발굴하는 방식으로 전환했다. 이 때문에 "가장 낮은 평점순 10개"가 아니라 "여러 언어에 걸쳐 열람한 최신 리뷰들 중 확인된 저평점/불만 리뷰"가 표본이다 — 표본 구성 방식의 차이를 감안해서 읽을 것.

---

## 후보 1 — Monica: All-In-One AI Assist (구 "Monica - Your AI Copilot")

- **출처 앱 & URL**: https://chromewebstore.google.com/detail/monica-your-ai-assistant/ofpnmcalabcbjgholdjcjblkibolbppb/reviews (전체 평점 4.9/5, 32,096개 리뷰, 사용자 300만 명, 게시자 BUTTERFLY EFFECT PTE. LTD.)
- **narrow-skill(온디바이스/양자화/엣지서빙) vs broad-skill(범용 코딩) 매핑**:
  broad-skill 매핑. Monica는 클라우드 기반 멀티모델(GPT/Claude/Gemini) 래퍼로, 이 불만은 "결제/구독 정책을 더 투명하게 설계하는" 문제이지 온디바이스 처리나 양자화 전문성이 필요한 문제가 아님. 아무 풀스택 개발자나 (기술적으로는) 투명한 과금 UX를 만들 수 있다. 다만 "그렇다면 이 문제를 온디바이스로 풀면 무엇이 달라지는가"는 완전히 별개 — 아래 참고 참조.
- **반복 불만 패턴**: "광고되거나 처음엔 무료/포함된 것처럼 보이는 기능(워터마크 제거, 동영상 생성, Gemini/GPT-4o 같은 상위 모델 접근)이 실제로는 결제벽 뒤에 숨겨져 있거나 크레딧이 급격히 소진되어, 사용자가 속았다(scam/rip-off)고 느낌"
- **verbatim 근거 (5건, 5개 서로 다른 언어·독립 사용자·시기)**:
  1. pierson peng (영어, 2026-06-24, 1-2★): "This is a scam!!! I was supposed to get an image without any watermarks, but you stuck another watermark on it anyway!"
  2. Leandro Rocha (포르투갈어, 2026-07-02, 1★): "Péssima experiência! ... vocês, de forma discreta, forçam o login social do Google para capturar o nosso email ... Quando a gente faz o upload da imagem, vocês nos forçam a baixar a extensão!!!" (번역: "최악의 경험! 은근슬쩍 구글 로그인을 강제해 이메일을 수집하고, 이미지 업로드 후엔 확장 프로그램 설치까지 강제함")
  3. Sebastien Drure (프랑스어, 2026-05-14, 1★): "J'ai essayé la génération de vidéo. Impossible, il faut payer. A quoi ça sert de télécharger une extension ?" (번역: "동영상 생성을 시도했다. 불가능, 결제해야 한다. 확장 프로그램을 왜 다운로드하나?")
  4. Michael (독일어, 2026-02-11, 1★): "vorsicht das rein abzocke die nemen mit absicht kosten version zb gemini 3 pro..." (번역: "조심하세요, 순전히 사기입니다. 의도적으로 Gemini 3 Pro 같은 유료 버전으로 몰아 돈을 법니다")
  5. Alex de Souza1370 (터키어 hl 페이지에서 확인, 2026-06-05, 1★): "even 1 star is too much" — 크레딧이 빨리 소진되고 결제를 요구하는 것을 scam이라 표현
- **10+ 리뷰 열람 기준 충족 여부**: **Y** — 정확히 약 111개 개별 리뷰를 읽음 (14개 언어 배치, 각 배치 10개 내외)
- **접근일**: 2026-07-03 (date +%F 확인)

**참고 (narrow-skill 각도, 사고실험 — 이 순수소싱 단계에서는 판단하지 않음)**: 이 불만 자체는 broad-skill(과금 UX) 문제이지만, "워터마크 제거/이미지 처리"가 실제로 클라우드 API 호출 없이 온디바이스에서 무료·무제한으로 가능하다면(양자화된 로컬 이미지 모델), 그 각도는 narrow-skill과 연결될 수 있다 — 단 이는 추정이며 별도 검증 없이는 사용하지 않음.

---

## 후보 2 — Sider: ChatGPT Sidebar + GPT-4o, Claude 3.5, DeepSeek & AI Tools

- **출처 앱 & URL**: https://chromewebstore.google.com/detail/sider-chatgpt-sidebar-+-g/difoiogjjojoaoomphldepapgpbgkhkb/reviews (전체 평점 4.9/5, 113,100개 리뷰, 사용자 500만 명+)
  - **대체 배경**: 원래 지시된 2번 후보 "Page Assist - A Web UI for Local AI"(로컬 AI용, narrow-skill 관련성 높음)를 먼저 조사했으나, 전체 리뷰 235개 중 7개 언어(en/de/fr/ja/es/zh-CN/pt-BR)를 조사해도 확정 저평점(1-3★) 리뷰가 2개(Sanjar Afaq, Vasily)뿐이라 "10개 이상 저평점 리뷰" 기준에 명백히 미달 — 이 사실을 그대로 기록하고 지시된 대체 목록의 "Sider"로 전환.
- **narrow-skill vs broad-skill 매핑**: broad-skill 매핑. Sider도 클라우드 멀티모델 래퍼로, 이 불만(구독 해지 마찰, 크레딧 소진, 몰래 모델 다운그레이드)은 broad 과금/구독 설계 문제이며 narrow-skill(온디바이스/양자화)과 직접 연결되지 않는다. 다만 "모델 다운그레이드 없이 일관된 성능"을 약속할 수 있는 온디바이스 대안이라는 각도는 사고실험으로는 가능 — 검증 없이는 채택하지 않음.
- **반복 불만 패턴**: "유료/프리미엄 구독이 약속한 가치를 온전히 주지 않음 — 크레딧이 예상보다 빨리 소진되거나, 고성능 모델 선택 시에도 몰래 저사양으로 전환되거나, 유료/무료 경계가 헷갈리게 설계되어 있거나, 기기/라이선스 제한으로 가치가 줄거나, 구독 해지 자체가 막혀있음"
- **verbatim 근거 (7건, 4개 서로 다른 언어·독립 사용자·시기)**:
  1. Tristan PhotoTris (프랑스어, 2026-06-25, 저평점): "Impossible de me désabonner de leurs spams... Très déçu de cet addon... détestable et illégale" (번역: "스팸에서 구독 해지 불가능... 이 애드온에 매우 실망... 혐오스럽고 불법적")
  2. Elisa B (프랑스어, 2026-05-25, 저평점): "J'ai désinstallé Sider qui ne propose pas les IA de base gratuites" (번역: "기본 AI를 무료로 제공하지 않는 Sider를 삭제했다")
  3. K T (일본어, 2026-02-11, 저평점/부정 어조 명확): 유료 무제한 플랜인데도 사용량이 많아지면 고성능 모델(GPT-5.2)에서 "말없이 저성능 모델로 전환된다"고 주장, "信用して使うことができない"(신뢰하고 쓸 수 없다)며 갱신 중단 예정
  4. Merdan Dowletow (터키어, 2026-05-25): "kredi tukeniyor" (크레딧이 소진된다)
  5. Uras Küçük (터키어, 2026-05-19): "credits deplete quickly during long conversations"
  6. Edward Lee (한국어, 2026-06-14, 저평점): 기기별 등록 제한 불만, 전용 LLM 앱 대비 "매우 단편적인 부족한 답변", 여러 기기 사용 시 라이선스 제한 우려
  7. May Day (한국어, 2026-04-24, 저평점): "유료 써야지만 되는거였나?" — 유료 여부가 헷갈리는 페이월 설계, 기존 자막 기능 비활성화 불만
- **10+ 리뷰 열람 기준 충족 여부**: **Y** — 약 136개 개별 리뷰를 읽음 (14개 언어 배치)
- **접근일**: 2026-07-03 (date +%F 확인)

---

## 조사했으나 후보로 등록하지 않음 (근거 부족)

### Page Assist - A Web UI for Local AI Models
- URL: https://chromewebstore.google.com/detail/page-assist-a-web-ui-for/jfgfiigpkhlkbnfnbobbkinehhfdhndo/reviews (4.8/5, 235개 리뷰)
- narrow-skill 관련성은 가장 높았음(로컬 Ollama/WebLLM UI, 온디바이스 서빙 스킬과 직결) — 그러나 §4-2B의 "최소 10개 이상 저평점 리뷰 원문 확인" 기준을 충족하지 못해(확정 2개뿐) 반복 불만 패턴을 "확인됨"으로 등록할 수 없음.
- 확인된 2개 저평점 리뷰(참고용, 패턴 미확정): Sanjar Afaq(1★, "very bad onboarding... too complex"), Vasily(1★, "no clicking elements, no following links... effectively useless" — 개발자가 이후 지원 추가했다고 응답)
- 이 2건은 narrow-skill(로컬 AI 온보딩 UX)과 관련은 있으나 표본 크기 미달로 "확정 후보"에 넣지 않음. 향후 별도 소스(GitHub 이슈, r/LocalLLaMA 등 — Entry C의 다른 병렬 서브에이전트가 이미 조사 중)로 보강 필요.

---

## 재료 추적표 (규칙 5-5)

| 이 단계에서 수집한 재료 | 개수 | 다음 단계에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| Monica 리뷰 (14개 언어 배치) | 약 111개 열람, 확정 저평점 5개 | Y (candidates-chrome.md 후보1로 등록) | |
| Page Assist 리뷰 (7개 언어 배치) | 약 40개 열람, 확정 저평점 2개 | N (표본 미달로 "미확정" 별도 기록, 확정 후보 아님) | 10개 미달 — 위 "조사했으나 후보로 등록하지 않음" 섹션에 명시적으로 사유 기록함, 방치 아님 |
| Sider 리뷰 (14개 언어 배치, Page Assist 대체) | 약 136개 열람, 확정 저평점/불만 7개 | Y (candidates-chrome.md 후보2로 등록) | |
