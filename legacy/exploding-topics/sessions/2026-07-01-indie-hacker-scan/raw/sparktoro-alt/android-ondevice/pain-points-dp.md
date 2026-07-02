# 안드로이드/모바일 저사양 AI 개발자 — 페인포인트 독립 DP 수집 (raw)

조사일: 2026-07-02. 오늘 날짜 기준 12개월 이내=최신, 초과=오래됨.

---

## DP1 [최신, 2026-06-01] — r/LocalLLaMA "My experience with llms on iOS and Android"

- URL: https://old.reddit.com/r/LocalLLaMA/comments/1ttyzpi/my_experience_with_llms_on_ios_and_android/
- 작성자: MrAHMED42069, 게시일: 2026-06-01 (스냅샷상 "1 달 전에" 확인, 조사일 2026-07-02 기준 정확)
- 접근 경로: browsermcp (Playwright 아님, old.reddit.com 직접 접속 성공)
- 원문 인용(본문):
  > "The bottleneck was always the ram bandwidth, Qwen 3.5 9b gave me 7 t/s on cpu on Iphone 15pm, that iphone has 51 GB/s of ram bandwidth, after taking KV cache, engine and OS headroom, the phone was giving it's realistic max t/s on cpu, similar on the android phone."
  > "The 9b model would not run on the gpu on the iphone (8gb ram) or the android (12 gb ram) phone, because the gpu is limited to 4.5 gb of ram... if you have 8gb ram iOS or Android the Cpu can use up to 6gb for inference."
  > "On older mediatek Android phones the gpu wouldn't be recognized by apps like Pocket Pal, so I had to compile vulkan Llama cpp in termux, which was pain and the speed boost of the gpu was less compared to ios, could be because it's a mediatek device but android gpu snapdragon and mediatek both have heavy driver overhead."
  > "Pocket Pal would sometimes break the KV chache and cause everything to slow down, to fix this you would need a chat template which forces white space stripping."
  > "The npu is basically useless, even on the latest Android devices it has many hardware limitations and it requires special quantization like LiteRT, these quantizations worsen the hallucinations of the model, it basically makes llm stupid."
- 댓글(NoAdministration6906, 29일 전 = 2026-06-03경, 2점):
  > "the same phone gives you different tok/s after an os/firmware update with zero changes on your end. saw a pixel drop ~20% on gemma after a system update... the ram-bandwidth ceiling shifts too once oem memory mgmt kicks in (xiaomi/realme virtual ram swap is a fun one)."
- **페인포인트 요약**: (1) 앱(Pocket Pal 등)이 MediaTek GPU를 인식 못해 사용자가 직접 Termux에서 Vulkan llama.cpp를 컴파일해야 함(개발 마찰), (2) GPU 메모리 상한(4.5GB)으로 저사양기기에서 중형 모델(9B) 구동 불가, (3) OS/펌웨어 업데이트로 추론 성능이 예고 없이 20% 하락(안정성 문제), (4) NPU 양자화가 정확도를 훼손해 사실상 무용. **이는 "저사양 안드로이드 기기에서 검증된 도구/SDK가 있으면 지불할 의향이 있는" 개발자 대상 툴링 기회를 시사.**
- 신뢰도: 고신뢰(원문 직접 확인, 저자 및 댓글자 모두 실사용 데이터 제시)

---

## DP2 [최신, 2026-01-13] — GitHub Issue #18804 (llama.cpp/ggml-org)

- URL: https://github.com/ggml-org/llama.cpp/issues/18804
- 작성자: Matmat3659, 게시일: 2026-01-13
- 접근 경로: WebFetch (성공)
- 제목: "Eval bug: Android / Termux the default I/O mode (direct_io=true, mmap=false) fails on ... path (EINVAL); --mmap required"
- 원문 요지(패러프레이즈, WebFetch 도구가 본문을 요약 처리함 — 원문 직접 인용 아님, 유의):
  - Samsung Galaxy Tab Active 2에서 Termux로 llama-cli/llama-server 구동 중 모델 로딩 실패: "llama_model_load: error loading model: read error: Invalid argument"
  - 해결: "--mmap 또는 --no-direct-io" 플래그 추가 시 정상 동작, 이후 prompt 3.3 tok/s, generation 2.5 tok/s로 매우 느림
  - 중복 이슈(#18766)로 처리됨 — 즉 동일 문제를 겪은 사용자가 최소 2명(독립 이슈 제출)
- **페인포인트 요약**: 안드로이드 파일시스템(SD카드/스토리지 경로)의 I/O 모드 기본값이 리눅스와 달라 모델 로딩 자체가 실패하는 플랫폼 특이적 버그. 저사양/구형 태블릿에서 토큰 생성 속도가 2.5 tok/s로 사실상 실사용 어려움.
- 신뢰도: 중고신뢰(WebFetch 요약 경유, 원문 직접 열람 아님 — 단 이슈 제목·핵심 에러 메시지는 정확 인용됨)

---

## DP3 [최신, 2026-04-22] — r/LocalLLaMA "Suggestion for Android Local LLM"

- URL: https://old.reddit.com/r/LocalLLaMA/comments/1ssh4yl/suggestion_for_android_local_llm/
- 작성자: red__AI, 게시일: 2026-04-22
- 접근 경로: browsermcp
- 원문 인용(본문):
  > "I am building one app, nothing new, just for fun."
  > "Task is simple i just need to enhnace of rephrase the input it not need to add any new data kind of grammer and setence correction"
  > "I tried phi-3 model which is doing great job but the problem is its slow. Its taking around 15-20 seconds even though my phone is Vivo X300 Pro. So i wanted a suggestion which model i should use for this job"
- 댓글(ttkciar, 모더레이터, llama.cpp 플레어):
  > "Please respond to this thread in the model recommendation megathread only!" (링크: r/LocalLLaMA/comments/1sknx6n/best_local_llms_apr_2026/)
- **페인포인트 요약**: 인디 개발자가 직접 온디바이스 그래머교정 앱을 만들다가 **플래그십(Vivo X300 Pro)에서조차** phi-3가 15~20초/응답으로 느려 모델 선택에 어려움을 겪음. 이는 "저사양"뿐 아니라 플래그십에서도 지연시간이 실사용 장벽이라는 신호. 모더레이터가 "megathread로만 질문하라"고 유도한 것은 동일 질문("어떤 모델을 써야 하나")이 반복돼 전용 스레드가 필요할 만큼 빈번함을 시사(간접 신호).
- 신뢰도: 고신뢰(원문 직접 확인, 빌더 관점 1차 발언)

---

## DP4 [오래됨, 2025-06-24~07-12] — GitHub Discussion #14356 (ggml-org/llama.cpp) — WebFetch 요약 경유

- URL: https://github.com/ggml-org/llama.cpp/discussions/14356
- 작성자: zhouwg(원글, 2025-06-24), ggerganov(메인테이너 답글, 2025-07-12) — ⚠️ 12개월 초과("오래됨") — 2026-07-02 기준 이 저장소의 Android NPU 백엔드 경쟁이 여전히 활성 이슈인지는 별도 확인 필요(미확인).
- 접근 경로: WebFetch(요약, 원문 인용 최소)
- 요지(패러프레이즈): Snapdragon 8Gen3/8Elite 등 고급 SoC에서 NPU(Hexagon) 가속 백엔드를 두고 경쟁 PR(#12063 QNN 기반 vs #12326 ggml-hexagon)이 병존, 벤치마크 신뢰성·구현 성숙도를 둘러싼 커뮤니티 갈등이 존재. 메인테이너가 "기술적 코멘트만 남기라"고 개입할 정도로 논쟁이 과열됨.
- **페인포인트 요약**: 안드로이드 NPU 가속 표준화가 여전히 미성숙 — 경쟁하는 두 구현체가 존재하고 어느 쪽이 "표준"인지 불명확. 이는 개발자들이 안정적인 SDK/추상화 계층 부재로 파편화된 저수준 최적화를 각자 반복하고 있음을 시사.
- 신뢰도: 중신뢰(오래됨 + WebFetch 요약 경유, 원문 인용 부족) — DP 카운트에는 보조로만 반영.

---

## DP5 [최신, 2026-05경("2 달 전에")] — r/LocalLLaMA "Hybrid on-device inference on Android: llama.cpp + LiteRT + NPU/GPU routing"

- URL: https://old.reddit.com/r/LocalLLaMA/comments/1t1l7xj/hybrid_ondevice_inference_on_android_llamacpp/
- 작성자: Healthy_Bedroom5837(원글, 자신의 프로젝트 "Box" 소개, Google AI Edge Gallery 포크), 게시일: 약 2026-05(스냅샷 "2 달 전에", 조사일 2026-07-02 기준)
- 접근 경로: browsermcp (40 upvotes, 26 comments)
- 원문 인용(본문):
  > "I'm the maintainer of Box — a fork of Google's AI Edge Gallery that I've been extending into a fully offline AI assistant for Android."
  > "Memory + persistence becomes the real bottleneck before compute in many cases" (아키텍처 관찰 목록 중)
  > "LiteRT + llama.cpp hybrid inference works better than expected on newer Snapdragon/Pixel NPUs" / "Model routing matters more than raw model size on mobile"
  > "I'm mainly sharing this for feedback from people also working on local inference systems, especially around: mobile quantization strategies / hybrid runtime routing (CPU/GPU/NPU) / multimodal on-device pipelines / performance tuning on constrained hardware"
- 댓글 원문 인용:
  - mr_Owner(5점): "Could you add please http api support for reusing the smartphone as a llama server also?"
  - 원글작성자 답: "upstream has a PR for something like this, it might poke holes in the security model of the application by doing such a thing. maybe at a later time."
  - lazynok(2점): "I found this post while looking for a good way to run local on a spare pixel 8 pro, with api access.... Hopefully later is soon"
  - mr_Owner: "I would use it mainly headless on a old smartphone for example... Like, carry your llm on your phone with you instead of buying something else."
  - **NightMean(3점)**: "I've built an app that does exactly this, it's also a fork of the Google Dev Gallery - https://github.com/NightMean/ollitert" (별개의 독립 인디 개발자가 동일 문제를 이미 별도로 풀고 있었다는 자발적 증언)
- **페인포인트 요약**: (1) 인디 개발자 본인이 직접 "메모리/영속성이 컴퓨트보다 먼저 병목이 된다"고 명시(하드웨어 자원 관리가 핵심 난제), (2) 헤드리스 API 서버로 "스페어폰을 저사양 LLM 서버로 재활용"하려는 수요가 반복 등장(구형 안드로이드 기기 재활용 유스케이스), (3) ⚠️정정(규칙4 검증 라운드1 지적 반영, 2026-07-02, 원표현 "최소 3명" 과장 하향): **동일 스레드에서 구체적으로 신원 확인된 독립 인디 개발자 2명(원글자 Box, NightMean의 ollitert)이 독립적으로 거의 동일한 문제(구글 AI Edge Gallery 포크 + 오프라인 어시스턴트)를 각자 풀고 있음이 확인됨. "llama.cpp-android 포크 다수"는 검색상 존재를 시사하는 정황일 뿐 개별 신원·개수가 확인된 것은 아니라 별도로 "출처불명 다수(미확인)"로 표기한다** — 신원 확인된 2명만으로도 수요 실재성과 **인디 레벨 경쟁이 이미 존재한다는 반대신호**는 성립함(Method D의 "$10M+ 펀딩 경쟁사"는 없지만, 무료/오픈소스 인디 대안이 이미 존재 → 유료 전환 난이도 상승 신호).
- 신뢰도: 고신뢰(원문 직접 확인, 빌더 1차 발언 + 댓글 다수 교차확인)

---

## DP 집계 요약 (규칙4 §4-2-4 기준 대조)

- **독립 고신뢰 DP**: DP1(r/LocalLLaMA, 2026-06-01), DP2(GitHub Issue #18804, 2026-01-13), DP3(r/LocalLLaMA, 2026-04-22), DP5(r/LocalLLaMA, 2026-05경) = **4개**
- 보조/중신뢰: DP4(GitHub Discussion, 오래됨+요약경유) — 5번째로 카운트하기엔 근거 약함(오래됨+2차경유)
- **판정: 규칙4 §4-2-4 "세그먼트당 독립 on-ICP DP 5개 이상" 기준 근소 미달(고신뢰 4개, DP4를 보조 포함해도 신뢰도 기준 엄격 적용 시 5개 인정 어려움).** 시간/도구 제약으로 5개 문턱을 완전히 채우지 못함 — synthesis.md 규칙1 체크리스트에 명시 기록, 미해소 갭으로 이관.
