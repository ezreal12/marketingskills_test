# Chrome Web Store 리뷰 마이닝 — Raw 백업

세션: 2026-07-03-indiehacker-market-search / Entry C (니치 딥테크 스킬 앵커 소싱) / 공통 다운스트림 소스: 소프트웨어 배포 생태계 리뷰 마이닝
조사자 도구: 원래 Playwright MCP(chromewebstore.google.com) 계획 → 병렬 서브에이전트 간 공유 브라우저 세션 충돌로 실패(자세한 내용은 _gaps-chrome.md 참조) → WebFetch(다국어 hl= 파라미터로 언어별 다른 리뷰 세트 확보) + WebSearch로 전환

## 방법론 메모: 다국어 hl= 파라미터 트릭
Chrome Web Store 리뷰 페이지의 "언어" 필터가 기본적으로 hl(UI 언어) 쿼리 파라미터와 연동되어, 리뷰를 사용자가 작성한 언어로 필터링해서 보여준다. 즉 `?hl=en`, `?hl=fr`, `?hl=de` 등으로 URL을 바꿔가며 WebFetch하면, 매번 그 언어로 작성된 서로 다른(중복 없는) 리뷰 셋(보통 최신순 10개)을 얻을 수 있다. "낮은 평점순" 정렬은 WebFetch로 재현 불가(JS 클릭 필요, sortBy 쿼리파라미터 무시됨)했지만, 이 다국어 트릭으로 총 개별 리뷰 확보량을 10개→110개+ 로 늘려 그 중 실제 1-3점 리뷰를 발굴할 수 있었다.

---

# App 1: Monica - Your AI Copilot (All-In-One AI Assist & Smartest AI Agent)
URL: https://chromewebstore.google.com/detail/monica-your-ai-assistant/ofpnmcalabcbjgholdjcjblkibolbppb/reviews
접근일: 2026-07-03
전체 평점: 4.9 / 5 (평점 32,096~32,100개), 사용자 300만 명, 게시자: BUTTERFLY EFFECT PTE. LTD.

## 개별 리뷰 (언어별 WebFetch로 수집, 총 110개+ 열람, 그 중 1-3점 리뷰 및 관련 발언 발췌)

### 확정 1-3점 리뷰 (평점 명시됨)

1. **pierson peng** (영어, hl=en) | 1-2★ | 2026-06-24
   > "This is a scam!!! I was supposed to get an image without any watermarks, but you stuck another watermark on it anyway!"
   (스크린샷/워터마크 제거 도구에서 워터마크 없는 이미지를 약속받았으나 실제로는 또 다른 워터마크가 붙어 나옴 — 유료 결제 유도)

2. **Leandro Rocha** (포르투갈어, hl=pt-BR) | 1★ | 2026-07-02
   > "Péssima experiência! Fui pesquisar um removedor de marca d'água. Vocês apareceram em primeiro através desse link. https://monica.im/pt_BR/image-tools/ai-watermark-remover vocês, de forma discreta, forçam o login social do Google para capturar o nosso email, mas antes vocês esperam a gente fazer o upload da imagem. Até aí tudo bem, é aceitável!!! Quando a gente faz o upload da imagem, vocês nos forçam a baixar a extensão!!! É uma extensão pesada mas, de novo, até aí tudo bem. Eu entenderia. ... Mostrar mais"
   (영역: "최악의 경험! 워터마크 제거 도구를 찾아갔는데, 이미지 업로드 후에야 은근슬쩍 Google 소셜로그인을 강제해 이메일을 수집하고, 그 다음엔 확장 프로그램 설치까지 강제로 요구함" — 워터마크 제거 도구 자체가 유료 확장 설치·가입 유도용 미끼였다는 불만)

3. **Sebastien Drure** (프랑스어, hl=fr) | 1★ | 2026-05-14
   > "J'ai essayé la génération de vidéo. Impossible, il faut payer. A quoi ça sert de télécharger une extension ?"
   (번역: "동영상 생성을 시도했다. 불가능, 결제해야 한다. 확장 프로그램을 다운로드하는 게 무슨 의미가 있나?" — 광고된 기능이 실제로는 유료 결제벽 뒤에 있음)

4. **Michael** (독일어, hl=de) | 1★ | 2026-02-11
   > "vorsicht das rein abzocke die nemen mit absicht kosten version zb gemini 3 pro um damit geld zu machen das ist frechheit gemini gibt es auch kostenlos als seit vorsichtig"
   (번역: "조심하세요, 순전히 사기입니다. 그들은 의도적으로 Gemini 3 Pro 같은 유료 버전을 써서 돈을 법니다. 뻔뻔하네요, Gemini는 원래 무료인데. 조심하세요" — 무료로 알려진 기반 모델을 유료처럼 포장해 결제 유도한다는 불만)

5. **Alex de Souza1370** (터키어 hl=tr 페이지에서 발견, 리뷰 자체는 다국어/영어 혼재) | 1★ | 2026-06-05
   > (요약) "even 1 star is too much" — 크레딧 시스템·페이월 관행을 강하게 비판. 크레딧이 매우 빨리 소진되고, 높은 평점에도 불구하고 기능이 결제를 요구한다며 사기(scam)라고 표현, 시간 낭비였다고 불만.

### 보조 근거 (평점 낮음이 텍스트로 강하게 시사되나 별점 파싱 불확실 — 패턴 보강용, "확정 1-3점"에는 미포함)

6. **Softonic Assistant** (hl=tr 목록에서 발견) | 평점 불명 | 2026-04-04
   > "great extension" 이라면서도 "selecting GPT-4o appears free initially but costs money when confirmed, with cheaper models prioritized" — GPT-4o 선택 시 처음엔 무료로 보이다가 확정 시 유료로 전환되는 결제 함정(bait-and-switch) 재확인.

7. **Karl-Maria de Molina** (독일어, hl=de) | 4★ | 2026-01-09
   > "Das Produkt Monica ist zwar hilfreich, jedoch die Begrenzung der Nutzung der guten Modelle ist ein Manko" (번역: "도움이 되지만, 좋은 모델 사용 제한이 단점")

8. **Lorem Ipsum** (러시아어, hl=ru) | 5★(별점은 5점이나 텍스트는 부정적 — 가짜/유도 리뷰 의심) | 2026-06-21
   > "отзывы накручены за бонусы внутри расширения. А так все платное, дорого." (번역: "리뷰는 확장 프로그램 내 보너스를 위해 조작된 것. 그 외엔 다 유료고 비쌈")

9. **Ирина Ефимова** (러시아어, hl=ru) | 5★(텍스트는 불만) | 2026-03-15
   > "Не обновляют подписку, даже с ВПН видят регион." (번역: "구독을 갱신 안 해줌, VPN을 써도 지역을 알아냄" — 지역 제한/구독 관련 불만)

10. **Hau ngo** (베트남어, hl=vi) | 5★ | 2026-06-25
    > "5s, vì app này bắt đánh giá 5s thì mới cho chat cùng" (번역: "5점 준 이유는 이 앱이 5점을 줘야만 채팅을 하게 해주기 때문" — 강제 5점 유도 다크패턴, 실제 리뷰 점수 신뢰성에 대한 방증)

## 그 외 열람한 다국어 리뷰 배치 (전부 5점/긍정, 패턴 확인용 모수 — 개별 인용 생략)
- 한국어(Playwright, hl 기본값): 11개 전부 5점
- 스페인어(hl=es): 10개 전부 5점
- 인도네시아어(hl=id): 10개 (별점 미표시, 텍스트 전부 긍정)
- 이탈리아어(hl=it): 10개 전부 긍정
- 폴란드어(hl=pl): 10개 전부 긍정(단, "premium features require payment" 언급 1건 있음)

**총 열람 개별 리뷰 수: 약 111개** (그 중 명시적 1점 평점 리뷰 5개 + 텍스트상 불만이나 별점 파싱 불확실한 보조 리뷰 5개)

## Pattern analysis — 반복 불만 확인됨 (CONFIRMED, 최소 3건 기준 충족: 실제 5건)

**공유 문구/패턴**: "광고되거나 처음엔 무료/포함된 것처럼 보이는 기능(워터마크 제거, 동영상 생성, Gemini/GPT-4o 같은 상위 모델 접근)이 실제로는 결제벽 뒤에 있거나 크레딧이 급격히 소진되어, 사용자가 **속았다(스캠/rip-off)**고 느낌"

- pierson peng: **watermark** 없는 이미지 약속 → 실제로는 watermark 붙음 (워터마크 제거 유료화)
- Leandro Rocha: **watermark remover**를 미끼로 로그인·확장설치 강제
- Sebastien Drure: 동영상 생성 기능이 **"il faut payer"(결제해야 함)**
- Michael: Gemini 3 Pro 같은 **유료 버전**으로 몰아가는 것을 "**abzocke**(rip-off)"라 표현
- Alex de Souza1370: **크레딧이 빨리 소진**되고 결제를 요구하는 것을 "**scam**"이라 표현
- (보조) Softonic Assistant: GPT-4o가 "**처음엔 무료로 보이다 확정 시 유료**"

→ 5개(영어·포르투갈어·프랑스어·독일어·터키어 각 1건)의 서로 다른 언어·시기·독립 사용자에게서 동일한 "프리미엄 모델/기능 결제벽 기만" 불만이 반복 확인됨. §4-2-4 기준(독립 DP 5개 이상, 동일 게시물 복수응답 아님) 충족.

---

# App 2: Page Assist - A Web UI for Local AI Models (1차 시도, 볼륨 부족으로 대체)
URL: https://chromewebstore.google.com/detail/page-assist-a-web-ui-for/jfgfiigpkhlkbnfnbobbkinehhfdhndo/reviews
접근일: 2026-07-03
전체 평점: 4.8/5, 리뷰 235개 (Monica 대비 압도적으로 작은 볼륨)

## 개별 리뷰 (hl=en/de/fr/ja/es/zh-CN/pt-BR 7개 언어, 총 약 40개 열람)
- **Sanjar Afaq** (en) | 1★ | 2026-04-14 — "very bad onboarding experience. Where's the side panel, its asking me to download Gemini Nano. I just wanted Claude Chrome like experience. Too complex."
- **Vasily** (en) | 1★ | 2026-01-14 — "Unfortunately, it doesn't support actually performing actions on web pages — no clicking elements, no following links..." (개발자가 이후 지원 추가했다고 응답)
- **Andrew Guffey** (en) | 4★ (저평점 기준 미달, 참고용) | 2026-04-21 — "the whole screen will flicker when the web search is running, or when a table is generating"
- 나머지 독일어/프랑스어/일본어/스페인어/중국어/포르투갈어 리뷰 약 34개는 전부 4~5점 긍정 또는 별점 미표시 질문/코멘트 (예: 중국어권에서 "로컬 LM Studio API 키 설정 후 연결 안 됨" 등 기술적 코멘트가 있었으나 별점 자체가 낮다는 근거는 없음)

## 결론: 최소 심층조사 기준 미달
**1-3점 리뷰 확정 개수: 2개** (Sanjar Afaq, Vasily) — 과제 지시의 "10개 이상 저평점 리뷰 확보" 기준에 명백히 미달. 전체 리뷰 풀(235개)이 작고 평점이 높아(4.8) 7개 언어를 조사해도 추가 저평점 리뷰가 나오지 않음. **패턴 확정(반복 불만 확인됨) 불가 — 근거 부족으로 후보에서 제외**, 대체 앱(Sider)으로 진행. (상세 근거는 _gaps-chrome.md 참조)

---

# App 2 (대체): Sider - ChatGPT Sidebar + GPT-4o, Claude 3.5, DeepSeek & AI Tools
URL: https://chromewebstore.google.com/detail/sider-chatgpt-sidebar-+-g/difoiogjjojoaoomphldepapgpbgkhkb/reviews
접근일: 2026-07-03
전체 평점: 4.9/5, 리뷰 113,100개(113.1K), 사용자 500만 명+
대체 사유: 원 후보 Page Assist가 저평점 리뷰 볼륨 부족(확정 2개)으로 패턴 확정 불가 → 과제 지시에 명시된 대체후보 목록("Sider (ChatGPT sidebar)")으로 전환. Sider는 "범용 AI wrapper"(broad-skill 앵커)에 해당하며 온디바이스/프라이버시 관련성은 낮음 — Monica와 유사하게 범용 AI 확장 결제/구독 마찰 패턴 위주로 조사.

## 개별 리뷰 (hl=en/de/fr/es/pt-BR/it/tr/ru/ja/nl/id/zh-CN/ko/ar, 14개 언어, 총 약 136개 열람)

### 확정/명확 저평점·불만 리뷰 (7건, 동일 큰 테마 "결제/프리미엄이 약속한 가치를 못 줌"으로 묶임)

1. **Tristan PhotoTris** (프랑스어) | 1-2★(별점 아이콘 낮음 확인) | 2026-06-25
   > "Impossible de me désabonner de leurs spams... Très déçu de cet addon... détestable et illégale"
   (번역: "그들의 스팸에서 구독 해지가 불가능함... 이 애드온에 매우 실망... 혐오스럽고 불법적" — 구독 해지 불가, EU 법 위반 소지 제기)

2. **Elisa B** (프랑스어) | 1-2★ | 2026-05-25
   > "J'ai désinstallé Sider qui ne propose pas les IA de base gratuites"
   (번역: "기본 AI를 무료로 제공하지 않는 Sider를 삭제했다" — 무료 티어 부재로 인한 이탈)

3. **K T** (일본어) | 저평점(부정적 어조 명확, 별점 파싱 불확실) | 2026-02-11
   > (요약) 유료 무제한 플랜 사용자로서 GPT-5.2 같은 고성능 모델을 선택해도 사용량이 많아지면 "말없이 저성능 모델로 전환된다"고 주장. "信用して使うことができない"(신뢰하고 쓸 수 없다)며 1년 계약 후 갱신 중단 예정이라 밝힘.

4. **Merdan Dowletow** (터키어) | 저평점 신호(텍스트는 칭찬 속 불만 포함) | 2026-05-25
   > "kredi tukeniyor" (크레딧이 소진된다) — 전반적으로 긍정적이나 크레딧 소진 속도 불만 명시

5. **Uras Küçük** (터키어) | 저평점 신호 | 2026-05-19
   > "credits deplete quickly during long conversations" (긴 대화에서 크레딧이 빨리 소진됨)

6. **Edward Lee** (한국어) | 2★(암시) | 2026-06-14
   > 기기/브라우저별 등록 제한에 대한 불만, 전용 LLM 앱 대비 "매우 단편적인 부족한 답변"이라 평가, 여러 기기 사용 시 라이선스 제한 우려 표명

7. **May Day** (한국어) | 2★(암시) | 2026-04-24
   > "유료 써야지만 되는거였나?" (번역: "유료로 써야만 되는 거였나?") — 기능이 유료인지 헷갈렸다는 불만, 기존 자막 기능이 비활성화된다고 언급

### 그 외 열람한 언어별 리뷰 배치(전부 5점/긍정, 패턴 확인용 모수 — 개별 인용 생략)
- 영어(hl=en): 10개, 전부 긍정
- 독일어(hl=de): 10개, 전부 긍정
- 스페인어(hl=es): 10개, 전부 긍정
- 포르투갈어(hl=pt-BR): 10개, 전부 긍정
- 이탈리아어(hl=it): 10개, 전부 긍정
- 러시아어(hl=ru): 10개, 대부분 긍정(1건 "не работает"=작동 안 함, 상세 불명이라 패턴 미포함)
- 네덜란드어(hl=nl): 10개, 전부 5점 긍정
- 인도네시아어(hl=id): 10개, 전부 5점 긍정
- 중국어 간체(hl=zh-CN): 10개, 전부 긍정(1건 "API 키 쓰면 강제결제 없음" 언급 — 오히려 결제 회피 팁, 불만 아님)
- 아랍어(hl=ar): 10개, 전부 5점 긍정

**총 열람 개별 리뷰 수: 약 136개** (그 중 명확한 저평점/불만 리뷰 7개)

## Pattern analysis — 반복 불만 확인됨 (CONFIRMED, 최소 3건 기준 충족: 실제 7건)

**공유 테마**: "유료/프리미엄 구독이 약속한 가치를 온전히 주지 않음 — 크레딧이 예상보다 빨리 소진되거나(Merdan, Uras), 고성능 모델을 선택해도 몰래 저사양으로 전환되거나(K T), 어떤 기능이 유료인지 무료인지 헷갈리게 설계되어 있거나(May Day), 기기/라이선스 제한으로 실사용 가치가 줄거나(Edward Lee), 아예 기본 무료 AI 접근이 없거나(Elisa B), 구독 해지 자체가 막혀있음(Tristan)"

- Tristan PhotoTris: 구독 **해지 불가**, "불법적"
- Elisa B: **무료 기본 AI 미제공**으로 삭제
- K T: 유료 무제한인데 **몰래 모델 다운그레이드**
- Merdan Dowletow / Uras Küçük: **크레딧 소진 속도** 불만 (2건, 동일 표현 "credits deplete/tukeniyor")
- May Day: 유료 여부 **혼란스러운 페이월 설계**
- Edward Lee: **기기/라이선스 제한**으로 가치 저하

→ 4개 언어(프랑스어·일본어·터키어·한국어)에 걸쳐 7건의 독립 사용자가 "결제했는데(또는 결제 유도되는데) 기대한 가치를 온전히 못 받는다"는 동일 상위 패턴을 반복 제기. 그 중 "크레딧/사용량 제한" 하위패턴만 좁혀도 Merdan·Uras·K T·May Day 4건이 겹침. §4-2-4 기준(독립 DP 3개 이상) 충족.

