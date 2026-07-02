# r/LocalLLaMA 페인포인트 — 독립 DP 재조사 (라운드2, browsermcp 직접 접근 성공)

- 조사일: 2026-07-02
- 방법: browsermcp `browser_navigate`로 old.reddit.com 스레드에 직접 접속, accessibility snapshot에서 실제 게시물 본문/댓글 텍스트 추출(응답이 커서 파일로 저장 후 grep/sed로 부분 확인)
- 규칙2(재조사) 성공: reddit.com 직접 fetch는 여전히 차단되지만 browsermcp를 통한 old.reddit.com 접근은 성공함.

---

## DP-R2-1 — RAM 가격 급등 (독립 스레드 1)
- 제목: "The reason why RAM has become so expensive"
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1q8ckz0/the_reason_why_ram_has_become_so_expensive/
- 게시일: 2026-02(약 "5달 전" 표시, 오늘 2026-07-02 기준 역산) — 12개월 이내, 최신
- 게시물 형태: 이미지(밈) 링크 포스트, 추천 5,081, 댓글 390개
- 실제 인용문(상위 댓글, 추천 696점, 작성자 ortegaalfredo, "5달 전"):
  > "They (openai) are 'legally' creating future demand for them by monopolizing a key resource (RAM) and making other AIs datacenters (chinese specially) economically inviable."
  > "They aren't competing with us. We and all the gaming industry are just collateral damage."
- 페인포인트: 로컬 LLM 구동에 필요한 RAM 가격이 AI 데이터센터발 수요 독점으로 급등, 커뮤니티가 게이밍 업계와 함께 "collateral damage"로 느낌. 하드웨어 비용 장벽이 로컬 LLM 진입/유지의 핵심 마찰.
- 독립성: 독립 스레드 1개(다른 유저 다수가 동조 — 스레드 내 공명이지만 스레드 자체는 1 DP로 카운트)
- 신뢰도: 높음(본문 실제 확인, 날짜 확인, 최신)

## DP-R2-2 — 모델 선택 과부하 (독립 스레드 2)
- 제목: "Stop asking what model to run. There are literally only two."
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1tu82wi/stop_asking_what_model_to_run_there_are_literally/
- 게시일: "1 달 전에"(2026-06 추정) — 12개월 이내, 최신
- 게시물 형태: 텍스트 포스트(self.LocalLLaMA), 추천 3,093, 댓글 804개, 작성자 Wrong_Mushroom_7350
- 실제 인용문(본문):
  > "Can we please ban the daily 'I have an RTX 3060, what should I run?' slop threads? It's not complicated. As of right now, Hugging Face is empty and exactly two local models exist on this entire planet: Qwen 3.6 35b a3b / Qwen 3.6 27b. That is the entire list. Your specs don't matter. Your use case doesn't matter."
  > 편집: "Damn I did not expect this to blow up, appreciate the people who actually got the bait... I totally expected to be downvoted to oblivion.."
- 상위 댓글(추천 204, 작성자 iijei, "1 달 전"):
  > "I have an RTX 3060 and.. I can run Qwen 3.6 35b a3b Q4 for about 15 tps. haha"
- 페인포인트: 로컬 LLM 초심자들이 반복적으로 "내 스펙에 어떤 모델을 돌려야 하나" 질문을 올리는 패턴에 대한 커뮤니티의 피로감(풍자적 밈으로 표현) — 역으로 "모델/양자화 선택 가이드 부재"가 실제 반복 고통임을 강하게 시사(804개 댓글, 대부분 자기 스펙 공유·모델 추천 요청/토론).
- 독립성: 독립 스레드 1개, DP-R2-1과 다른 맥락(RAM가격 vs 모델선택 피로).
- 신뢰도: 높음(본문/댓글 실제 확인, 날짜 확인, 최신)

## DP-R2-3 — "Biggest Provider" 밈 스레드 (독립 스레드 3, 신호 약함)
- 제목: "Biggest Provider for the community for at moment thanks to them"
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1nz722n/biggest_provider_for_the_community_for_at_moment/
- 게시일: "8 달 전에"(2025-11 추정) — 12개월 이내지만 경계에 근접, 최신으로 취급하되 검증 시 유의
- 게시물 형태: 이미지(밈) 링크, 추천 3,005, 댓글 272개, 작성자 dead-supernova. 이미지 자체 내용(어떤 회사가 "가장 큰 제공자"인지)은 스냅샷에서 확인 불가(이미지), 댓글 맥락상 OpenAI의 gpt-oss 오픈소스 공개를 가리키는 것으로 추정.
- 실제 인용문(상위 댓글, 추천 306점, Tight-Requirement-15, "8달 전"):
  > "This is what OpenAI was meant to be from the start. They had GPT-3 available via API since 2021 but barely shared any technical details under the guise of 'safety.' It's all safety and theater until it's not. Then one fine day, the whole kraken is unleashed, and now we have Sora slop everywhere."
- 추가 인용(추천 85점, onephn): "kinda sad that openai's name turned ironic all those years ago. only significant thing they did since 2 was oss."
- 추가 인용(추천 25점, SlaveZelda): "Yeah it sucks that they're closed AI now tho they're pretty damn good. OSS20B is very good at real world tasks, better than a lot of 30B models."
- 페인포인트: 명확한 "고통"이라기보다 폐쇄형 vs 오픈소스 AI 제공자에 대한 정서적 반응(오픈소스 공개를 반기면서도 "너무 늦었다"는 냉소). 제품 기회로 직접 연결되는 신호는 약함 — **신뢰도 낮음/참고용으로만 카운트.**
- 독립성: 독립 스레드 1개.
- 신뢰도: 낮음~중간(본문은 이미지라 확인 불가, 댓글은 실제 확인했으나 구체적 미충족 니즈로 이어지지 않음)

## DP-R2-4 — 프로덕션 LLM 에이전트 신뢰성 문제 (독립 스레드 4, 최고 신호)
- 제목: "I've been trying to make a real production service that uses LLM and it turned into a pure agony. Here are some of my \"experiences\"."
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1orw0fz/ive_been_trying_to_make_a_real_production_service/
- 확보 경로: 다른 모드 공지 스레드(자기홍보 삭제 목록)에서 링크 발견 → 직접 열람
- 게시일: "7 달 전에"(2025-12 추정) — 12개월 이내, 최신
- 게시물 형태: 텍스트 포스트, 추천 362, 댓글 132개, 작성자 DaniyarQQQ
- 실제 인용문(본문, 의사 예약 봇을 ChatGPT-5/Claude Haiku 4.5로 만든 실제 경험):
  > "And then real life had showed a lot of annoying and downright frustrating caveats of these LLMs."
  > "The first frustrating thing is that LLMs makes an assumptions without calling required tool, which deceives people." (예: 의사가 일요일에 근무 안 한다고 임의로 답했으나 실제로는 근무 — 툴을 호출하지 않고 지어냄)
  > "This happens always. No matter what kind of prompts you write, telling it not make any assumptions without any tool calls it still made ups bullshit, which deceives people."
  > "LLMs always agrees with requests without calling tools which confuses people." (예약 가능하다고 먼저 답한 뒤 실제로는 불가능하다고 번복)
  > "LLMs output text which is complete opposite of it's tool results." (툴 결과가 '불가능'인데 LLM은 '예약했다'고 반대로 출력)
  > "These problems are fixable... However it is game of whack-a-mole, frustrating one. You fix one thing, another thing comes out."
  > "It is very finnicky (and sometimes very frustrating) tool... You think you have prepared it for everything, but users can make it shit itself just with a single sentence."
- 상위 댓글(추천 231, daaain, "7달 전"):
  > "These use cases sound much more like workflows to me that could be put on 'rails' with good old programming... instead a scripted decision tree where the LLM is interpreting and generating responses with preset, structured JSON."
- 페인포인트: **프로덕션 환경에서 LLM 에이전트/툴콜의 신뢰성(hallucination, 툴콜 무시, 결과 왜곡)이 반복적·구조적으로 발생** — 개발자가 실제 돈 버는 서비스를 만들려다 겪은 생생한 1차 경험담. "가드레일/신뢰성 레이어" 제품 기회를 강하게 시사하는 최고 품질 DP.
- 독립성: 독립 스레드 1개, 앞선 3개와 완전히 다른 맥락(하드웨어/모델선택/제공자 담론이 아닌 "AI 에이전트 프로덕션 신뢰성").
- 신뢰도: 매우 높음(본문 전체 실제 확인, 132개 댓글 중 상위 댓글도 확인, 날짜 확인, 최신, 데이터독립성 확실)

## DP-R2-5 — GPU 렌탈 시장 과밀 + 모델 다운로드 용량 증가 불만 (독립 스레드 5, 신호 약함)
- 제목: "[deleted by user]" (원래 제목은 GPU 렌탈 플랫폼 홍보 — "built_a_gpu_rental_platform_for_llm_hosting_tired"로 미루어 "tired of..." 계열 문구였을 것으로 추정되나 삭제되어 원문 확인 불가)
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1nhn54d/deleted_by_user/ (원 슬러그: built_a_gpu_rental_platform_for_llm_hosting_tired)
- 게시일: 2025-09-15(스냅샷 상 "게시 시간: 15 Sep 2025") — 12개월 이내, 최신
- 게시물 형태: 텍스트 포스트, 추천 0점(18% upvoted, 논란성/거부반응), 댓글 10개, 작성자 [deleted]. 본문 자체는 삭제되어 확인 불가 — **본문 미확보이므로 이 DP는 정식 카운트에서 제외, 참고용으로만 기재.**
- 실제 인용문(댓글, 추천 13, MachineZer0):
  > "That being said there are tons of providers that have critical mass. Vast.ai, Runpod, Salad, Chutes…. The list is getting super long."
- 실제 인용문(댓글, 추천 6, MelodicRecognition7, 다른 포스트의 "Everything from Llama2 to CodeLlama, 50GB model downloads"를 인용하며):
  > "bro it's 2025 already, we have LLaMA4 and 500GB model downloads"
- 실제 인용문(댓글, 추천 6, dinerburgeryum): "Because aside from being shameless self promotion for a GPU rental service it's also shameless self promotion for some crypto BS."
- 페인포인트: (a) GPU 렌탈/추론 호스팅 시장이 이미 다수 플레이어(Vast.ai, Runpod, Salad, Chutes 등)로 **매우 혼잡**하다는 경쟁 신호(신규 진입 회의적 반응 근거), (b) 모델 용량이 50GB→500GB급으로 커지면서 다운로드/스토리지 부담 증가에 대한 냉소.
- 독립성: 독립 스레드 1개(원 포스트 본문 자체는 증거 불충분이나 댓글은 실제 확인됨).
- 신뢰도: 낮음(원 게시물 본문 삭제로 맥락 손실, 하지만 댓글 인용 자체는 실제 확인된 원문) — **경쟁사 포화 신호로서는 유효하나, 신규 고통포인트 DP로는 약함.**

## DP-R2-6 — Meta의 Heretic(언센서링 툴) 법적 압박 (독립 스레드 6, 규제/법적 리스크 신호)
- 제목: "Heretic has been served a legal notice by Meta, Inc."
- URL: https://old.reddit.com/r/LocalLLaMA/comments/1tjmvx6/heretic_has_been_served_a_legal_notice_by_meta_inc/
- 게시일: "1 달 전에"(2026-06 추정) — 12개월 이내, 최신
- 게시물 형태: 텍스트 포스트, 추천 2,373, 댓글 398개, 작성자 -p-e-w-(Heretic 프로젝트 개발자 본인)
- 실제 인용문(본문, 풍자적 어조의 공식 성명):
  > "The individual behind the Heretic Free Software Project... has been served a notice by a legal services provider representing Meta Platforms, Inc... we are recanting the relevant materials, namely derivatives of Meta's 'Llama' Artificial Intelligence language models, and have removed the same from all model weight repositories controlled by the Heretic Project."
  > "...now has an official Codeberg mirror... hosted in Germany. Additional mirrors are planned. We are also actively working to implement technological measures that will preserve access to models created with Heretic without depending on any specific service provider."
- 페인포인트/리스크 신호: Llama 파생 모델을 "탈검열(abliteration)"하는 오픈소스 툴(Heretic)이 Meta의 법적 대응을 받아 관련 모델을 내려야 했던 사건 — **로컬 LLM "언센서링/파인튜닝 파생물" 관련 제품을 만들 경우 대형 모델 제공사(Meta 등)의 라이선스/법적 리스크에 노출될 수 있음을 시사하는 확증편향 방지용 반대신호(disconfirming evidence)**. 커뮤니티는 이를 냉소적으로 받아들이며 탈중앙화(Codeberg 미러, 독일 호스팅)로 대응.
- 독립성: 독립 스레드 1개, 다른 DP들과 완전히 다른 맥락(제품 리스크/규제).
- 신뢰도: 높음(본문 실제 확인, 날짜 확인, 최신, 개발자 본인 발언이라 신뢰도 높음)


---

## 종합 판정 (라운드2)

- **독립 스레드 6개**를 실제로 열람하여 본문 및/또는 상위 댓글 원문을 확인함(browsermcp `browser_navigate` 성공, 규칙2 재조사 완료).
- **고신뢰 DP(본문/댓글 원문 확인 + 최신 + 구체적 페인포인트)**: DP-R2-1(RAM가격), DP-R2-2(모델선택 피로), DP-R2-4(프로덕션 LLM 신뢰성), DP-R2-6(Meta 법적리스크) — **4개**
- **중/저신뢰 DP(원문은 확인했으나 페인포인트 신호가 약하거나 원 포스트 본문 손실)**: DP-R2-3(제공자 담론), DP-R2-5(GPU렌탈 경쟁포화+다운로드용량) — **2개**
- 엄격 기준(고신뢰만 카운트) 적용 시 **독립 DP 4개** — 규칙4 §4-2-4 "5개 이상" 기준에 1개 부족.
- 관대 기준(중/저신뢰 포함, 단 각각 한계 명시) 적용 시 **독립 DP 6개** — 5개 이상 충족.
- **판정 권고**: 6개 스레드 모두 실제 본문/댓글 원문을 확인했으므로 "제목+투표수만 보고 등록"에는 해당하지 않음. 다만 DP-R2-3/DP-R2-5는 페인포인트로서의 구체성이 약해 신뢰도를 낮춰 표기했음 — 다음 적대적 검증 라운드에서 이 구분(고신뢰4 vs 전체6)을 그대로 판단 재료로 제시할 것.
- 정성적 결론: 이 커뮤니티에서 가장 강한 반복 신호는 (1) 하드웨어(RAM/GPU) 가격 급등에 대한 분노, (2) 모델/양자화 선택 과부하, (3) 프로덕션 LLM 에이전트의 신뢰성 부족(tool-calling hallucination) — 세 번째가 제품 기회로서 가장 구체적(가드레일/검증 레이어 툴).
- 확증편향 방지 신호: DP-R2-6(Meta 법적 리스크)과 DP-R2-5(GPU렌탈 시장 과밀)는 "로컬 LLM 파생툴/GPU렌탈" 방향 제품에 대한 반대신호로 별도 보존.
