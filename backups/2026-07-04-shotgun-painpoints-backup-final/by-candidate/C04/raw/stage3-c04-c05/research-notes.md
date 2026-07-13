# Stage 3 Deep-dive Raw Research — C04 · C05 (2026-07-04)

도구: WebSearch/WebFetch만 사용 (browsermcp/Playwright 금지 지시 준수). 오늘 날짜 2026-07-04(규칙3).

---

## C04 — 모바일 양자화 실가속 검증 벤치마크

### 원 근거 재확인
- executorch#13502 (2025-08, 미상세 정확 일자, "오래됨" 판정 — 12개월 이내 아님, 유효성 여전히 확인됨): MobileNet_v2 INT8 quantized가 Android 기기에서 FP32(5.234ms)보다 느림(5.639ms) — 가속 없음. GitHub 이슈 원문 재확인함.
  - Source: https://github.com/pytorch/executorch/issues/13502 (2026-07-04 접근, 날짜 미상 정확 표기 — "오래됨" 태그 유지)

### 독립성 보강 탐색 결과
- PyTorch Forums 별도 스레드(다른 맥락, 다른 발언자): "INT8 quantized model is much slower than fp32 model on CPU" — https://discuss.pytorch.org/t/int8-quantized-model-is-much-slower-than-fp32-model-on-cpu/87004 — **독립DP 2로 카운트 가능**(다른 스레드, 다른 발언자, 날짜 미상).
- 학술 논문(arXiv 2202.06512, "Benchmarking of DL Libraries and Models on Mobile Devices"): 양자화 가속비는 이론치보다 훨씬 낮은 0.8×~3.0×이며 SqueezeNet/VGG16 등 일부 모델은 특정 모바일 CPU에서 INT8이 FP32보다 **더 느림**을 실측 확인 — 실무 이슈가 개별 버그가 아니라 구조적 현상임을 뒷받침. 단 이 논문 자체가 §4-2-4의 "커뮤니티 자발적 발언" 독립DP는 아니고 근거 보강 자료로만 사용.
- 결론: 총 **독립DP 2개**(executorch#13502 + PyTorch Forums 스레드) + 학술 배경자료 1건. §4-2-4 기준 5개에 크게 미달. **"약함" 태그를 그대로 유지하며 점수를 인위적으로 올리지 않는다.**

### 경쟁사/인접도구 (경쟁공백 판단)
- **Geekbench AI** (Primate Labs): 크로스플랫폼 AI 벤치마크. Pro $99 일회성 라이선스(자동화+오프라인+상업용 라이선스). **WTP 신호**: 표준화된 모델 스위트 벤치마킹에 사람들이 돈을 낸다는 증거. 단, "내 커스텀 양자화 모델이 실제로 가속됐는지" 워크플로우는 다룸(사용자 정의 모델 로드 기능 없음, 표준 벤치마크 스위트만) — **직접 경쟁 아님, 인접 도구**.
- **AI-Benchmark.com**: Android 커스텀 TFLite 모델 로드+INT8/FP16/FP32 모드 비교 가능 — **가장 근접한 인접 경쟁**. 다만 이 도구는 학술/QA 목적 무료 앱이며 "왜 안 빨라졌는지" 진단이나 개발자 CI 워크플로우 통합은 없음.
- **NPUTest.io, MLPerf Mobile**(비영리): 하드웨어 인덱스/표준 벤치마크, 개발자 자기 모델 검증 워크플로우 아님.
- **결론**: 정확히 이 틈새("내 양자화가 실제로 가속했는지 자동 검증+CI연동")를 파는 펀딩$10M+ 경쟁사는 없음(Method D PASS 유지) — 단 Geekbench AI/AI-Benchmark가 언제든 "커스텀 모델 진단" 기능을 추가할 구조적 진입장벽이 낮음(카브아웃 확장 리스크로 기록).
- Source: https://www.geekbench.com/ai/, https://www.geekbench.com/ai/editions/, https://ai-benchmark.com/tests.html

### WTP/TAM 근거
- On-Device AI 시장(Coherent Market Insights, 2026 추정 $33.21B → 2033 $156.59B, CAGR 24.8%) — **⚠️ 화이트리스트 출처 아님**(§7 report-mill류와 동일 장르, Statista/Gartner/IBISWorld 아님) — 방향성 참고용으로만 사용, TAM 계산의 단독 근거로 쓰지 않음.
- Gartner: 2026년 미국 신규 엔터프라이즈 모바일앱의 45%가 AI 기능 내장(2023년 15%에서 증가) — Gartner는 화이트리스트 출처, 시장 성장 방향성은 신뢰 가능하나 "이 틈새 도구"의 직접 시장규모는 아님.
- r/LocalLLaMA 766k 멤버(2026-06-30 기준, GummySearch) — 단, 이 커뮤니티는 로컬 LLM 챗봇 사용자 중심이라 "모바일 CNN/비전 양자화" 페인포인트의 실제 청중과 **부분적으로만 겹침**(스코프 불일치 주의 — executorch 이슈는 MobileNet_v2 비전모델, LLM 특화 아님).
- Job posting 신호(Qualcomm Staff ML Engineer-Quantization, Sarvam Performance Engineer On-Device Inference 등) — 기업이 양자화/온디바이스 최적화에 예산 배정 중임을 시사(§6 구인공고 크로스체크 충족) — 단 "검증 도구"에 대한 예산인지 "인력"에 대한 예산인지는 구분 불가(⚠️인력수요≠제품수요, C30과 동일 주의사항).

### 리스크게이트
- §5A 블랙스완: 직접 히트 없음. 다만 Android Studio Profiler/Xcode Instruments가 향후 "양자화 전후 비교" 기능을 무료로 내장할 가능성(빅테크 로드맵 잠재 겹침) — **부분 리스크로 기록**, 현재 시점 확정 로드맵 근거는 못 찾음.
- §5B API의존성: 낮음 — 로컬 벤치마킹, 외부 LLM API 의존 없음.
- §5C 규제분류: 최소위험 — 개발자 도구.
- §5D 방어력: Bailey(빠른 진입)는 가능하나 Motte(장기 모트)가 약함 — 데이터 축적형 모트 설계 어려움, 기능만으로는 클론 리스크 높음.

---

## C05 — 신규 모델 아키텍처 day-1 GGUF 변환/양자화 자동화

### 갭 해소 — Ollama 최신 펀딩액 재확인 (이번 세션 필수 항목)
- **재확인 완료(2026-07-04)**: Ollama 누적 펀딩 **$500K~$625K**(소스 간 약간 차이: Crunchbase $500K 컨버터블노트 2021-01, Signalbase $125K 프리시드 2025-04 별도 언급) — **Series A 등 대규모 라운드 존재 확인 안 됨**. $10M+ 펀딩 경쟁사 기준 미달 — **Method D PASS 유지, 갭 해소됨**.
- Sources: https://www.crunchbase.com/organization/ollama, https://www.trysignalbase.com/news/funding/ollama-lands-125k-in-pre-seed-funding-to-accelerate-large-language-model-integration
- Unsloth 재확인: 누적 $500K(YC+Brightwing Capital+M12+Orange Collective), 2024 시드 라운드 — $10M 미달 확인 유지.
- Source: https://www.crunchbase.com/organization/unsloth-ai

### 🚨 신규 발견 — Fireworks AI 인접 크라우딩 (Method D 재검토 필요 신호)
- **Fireworks AI**: 누적 펀딩 $327M+ (Seed+SeriesA $25M 2024초 + SeriesB $52M 2024-07 @ $552M밸류 + SeriesC $250M 2025-10 @ $4B밸류) — **2026-05 기준 $15B 밸류로 신규 라운드 협상 중**(Index Ventures 공동리드). ARR $315M(2026-02, YoY +416%), 일일 10조+ 토큰 처리, 10,000+ 고객.
- **핵심**: Fireworks AI는 "day-zero model support"(신규 모델 출시 당일 지원)를 명시적 마케팅 차별화 포인트로 사용 중 — 이것이 C05의 핵심 가치제안("신규 아키텍처 day-1 지원")과 **정확히 같은 페인포인트를 겨냥**.
- **단, 세그먼트 상이**: Fireworks AI는 **클라우드 호스팅 API 추론**(엔터프라이즈 고객이 자체 인프라 없이 API로 신규 모델 씀) 레이어이고, C05는 **로컬/셀프호스팅 GGUF 변환**(llama.cpp 생태계, 개인/온프레미스 배포자용) 레이어 — 겹치는 고객층 아님. **§5A 부분히트로 분류**: "day-1 신규모델 지원"이라는 광의의 페인은 이미 $15B 밸류 대기업이 클라우드 레이어에서 정조준 중(전체 페인이 크라우디드해지고 있다는 반대신호) — 로컬/셀프호스팅 서브세그먼트만 아직 열려있음. 카브아웃: "로컬 셀프호스팅 한정"으로 좁혀서 진행 필요.
- Sources: https://fireworks.ai/blog/series-c, https://sacra.com/c/fireworks-ai/, https://chatforest.com/reviews/fireworks-ai-15-billion-valuation-inference-infrastructure-2026/

### 무료 커뮤니티 문화 — WTP 핵심 리스크(신규 확인)
- 신규 아키텍처 GGUF 변환은 현재 전적으로 **무료 커뮤니티 자원봉사자**(Bartowski, mradermacher, Unsloth 공식 네임스페이스)가 평판/명성 인센티브로 수행 중. Hugging Face `gguf-my-repo`(공식 무료 툴)도 존재.
- **결론**: "돈을 받고 변환 자동화를 판다"는 모델은 이미 존재하는 무료 대체재(자원봉사 노동)와 정면 경쟁 — 개인/취미 개발자 세그먼트에서 WTP가 구조적으로 낮음. B2B(온프레미스 규제산업 등 "빠른 신규모델 지원 SLA가 필요한 조직")로 좁히면 WTP 가능성 있으나 **이 세그먼트의 실제 지불의사는 데스크 리서치로 확인 못함(⚠️ 가정)**.
- Sources: https://huggingface.co/docs/hub/en/gguf, https://gist.github.com/Artefact2/b5f810600771265fc1e39442288e8ec9

### WTP/TAM 근거
- r/LocalLLaMA 766k 멤버 — 이 후보의 원 소싱 채널과 정확히 일치(스코프 일치, C04보다 낫음).
- 신규 아키텍처 출시 빈도: 2025~2026 SSM/하이브리드 계열(Mamba/Jamba/Zamba/Granite 하이브리드 등) 출시가 잦아지는 추세 — 미디어 관심/타이밍 신호 중간 이상으로 판단.
- Enterprise 온프레미스 배포 관련 컨설팅/수요 자료 다수 확인(TrueFoundry, Allganize, iternal.ai 등)이나 "신규 아키텍처 day-1 지원"에 대한 명시적 지불의사 자료는 확인 안 됨 — 갭으로 유지.

### 리스크게이트
- §5A 블랙스완: **부분 히트** — Fireworks AI(클라우드 레이어) 크라우딩 확인, 로컬 세그먼트는 미충돌. 추가로 llama.cpp 자체(단일 오픈소스 프로젝트)에 대한 구조적 의존 — 코어 메인테이너가 자체적으로 신규 아키텍처 자동추가 도구를 내재화하면(예: 이미 존재하는 `discussions/16770` "guide: adding new model architectures"에서 절차 표준화가 진행 중) 이 틈새 자체가 축소될 리스크 — **부분 리스크로 기록**.
- §5B API의존성: 낮음 — 로컬 변환 도구, 외부 LLM API 의존 없음.
- §5C 규제분류: 최소위험(단, B2B 규제산업 세그먼트를 노릴 경우 그 산업의 규제부담은 간접 적용).
- §5D 방어력: Motte 가능성 있음(변환 레시피/아키텍처별 매핑 데이터가 누적되는 자산화 가능) — 단 무료 커뮤니티 대체재가 이미 강력해 모트가 상쇄됨.

### Method D 재확인 결과
- llama.cpp discussions#16770("guide: adding new model architectures") 확인 — 신규 아키텍처 추가 절차가 이미 문서화·표준화되고 있음(진입장벽 낮아지는 추세, 자동화 여지도 낮아짐 — 경쟁공백이면서 동시에 "왜 자동화가 어렵지 않은가"라는 반대신호이기도 함).
- Sources: https://github.com/ggml-org/llama.cpp/discussions/16770, https://github.com/ollama/ollama/issues/16664(Ollama 자체도 diffusion-gemma 등 신규 아키텍처 미지원 사례 반복 확인 — 원 페인포인트 유효성 재확인)

---

## 재료 추적표 (규칙 5-5)

| 이 조사에서 수집한 재료 | 개수 | 다음 단계(스코어링)에 반영했나? | 사유 |
|---|---|---|---|
| C04 독립DP 보강(PyTorch Forums+학술논문) | 2건+1논문 | Y | 여전히 5개 미달, "약함" 유지 근거로 사용 |
| C04 경쟁사/인접도구(Geekbench AI/AI-Benchmark/NPUTest) | 3개 | Y | 경쟁공백+WTP 점수에 반영 |
| C05 Ollama/Unsloth 펀딩 재확인 | 2개사 | Y | 갭 해소, Method D PASS 유지 근거 |
| C05 Fireworks AI 신규발견(인접크라우딩) | 1개사 | Y | §5A 부분히트로 반영, 경쟁공백 점수 하향 |
| C05 무료커뮤니티 문화(HF/Bartowski/Unsloth) | 정성 | Y | WTP 점수 핵심 하향 근거 |
| 시장규모 참고자료(Coherent Market Insights on-device AI) | 1건 | N(TAM 단독근거로 미사용) | 화이트리스트 출처 아님, §7 위반 방지 위해 방향성 참고로만 사용 |
