# Raw 백업 — Stage3 딥다이브 C02 (VRAM/양자화 자동 프로파일링+추천 도구)

세션: 2026-07-04 / 방법: WebSearch, WebFetch만 (browsermcp/Playwright 미사용)
오늘 날짜: 2026-07-04 (규칙3 기준)

---

## 1. WTP — 경쟁 도구 가격 확인

검색: "VRAM calculator" LLM quantization tool pricing paid (2026-07-04)

발견된 전부 무료 계산기:
- NyxKrage LLM Model VRAM Calculator (Hugging Face Space) — 무료
- apxml.com/tools/vram-calculator — 무료
- smcleod.net/vram-estimator — 무료
- devtk.ai/tools/vram-calculator — 무료
- tokencalculator.com/tools/llm-ram-calculator — 무료
- localllm.in/blog/interactive-vram-calculator — 무료
- simulations4all.com — 무료
- cal2.calculator.city/llm-calculator — 무료

→ **유료 VRAM/양자화 계산기 0건.** 전부 SEO 트래픽 목적 콘텐츠 페이지(날짜 미상 다수, 일부 2026 표기 — 최신).

### WhichLLM (가장 근접한 실제 경쟁 "제품")
검색: "funded startup GPU sizing recommendation tool for LLM inference 2026 Series A" → WhichLLM 발견.
WebFetch(dashen-tech.com, 2026-07-04):
- CLI 도구, 제작자 Andyyyy64 (개인 GitHub, github.com/Andyyyy64/whichllm)
- **완전 무료, MIT 오픈소스**
- `whichllm --gpu "RTX 5090"` / `whichllm --quant Q4_K_M` 방식으로 하드웨어별 실행가능 모델+양자화 추천
- LiveBench/Artificial Analysis 실벤치마크 사용(파라미터수 아님)

→ 펀딩받은 경쟁사 없음(Method D 결과 재확인). 단 **무료 대체재가 이미 10개+ 존재** — 이는 "경쟁공백"이자 동시에 "이미 상품화된 니치가 전부 무료로 커머디티화됨"이라는 반대신호이기도 함.

### 검색의도 태깅
"VRAM calculator", "GPU LLM" 류 검색어는 대부분 **정보성(informational)** — "how much VRAM do I need" 패턴. "best VRAM calculator" 같은 비교/구매 의도(commercial) 키워드는 검색결과에서 확인되지 않음. 트랜잭셔널 의도 없음.

---

## 2. ODI 언더서비스 — 근거

Ollama GitHub 이슈(WebSearch, 2026-07-04):
- **#13677** (AMD GPU incorrect VRAM-detection): iGPU 780m, BIOS서 16GB 할당했으나 Ollama가 8GB로 오탐지, 로드시 절반만 사용 — 최신(2026 확인)
- **#13668** ("unsupported quantization" 에러): 문서따라했으나 Q3_K_M 미지원 에러, 지원목록 불일치
- **#14674** (양자화 세밀조정 불가): 72B+ 모델에서 자동양자화만 되고 사용자 제어 없음, 메모리 가시성 없이 silent OOM

→ Importance 높음(실행 자체가 안 됨/크래시), Satisfaction 중간(무료 계산기는 있으나 이 이슈들 자체가 "계산기로도 못 잡는" 런타임 오탐지·세밀조정 문제를 보여줌).
Importance=7, Satisfaction=5 → **ODI Opportunity = 7+max(7-5,0) = 9/10 (고opportunity)**.
단, 이 고opportunity가 곧 WTP로 이어지는지는 별개 — §1 참조.

---

## 3. 유통/Distribution

- r/LocalLLaMA 회원수: 소스 상충 (gummysearch.com 766k members "as of 2026-06-30" vs aitooldiscovery.com 266.5k) — **날짜 상충, 낮은 신뢰도로 표기**. 어느 쪽이든 10k 기준은 압도적으로 충족.
- **Ollama Discord: 197,239명 확인(2026-07-04 검색)** — 10k 기준 충족, 신뢰도 중간(단일 검색 결과 요약, 1차 소스 미확인)
- Ollama GitHub: 165,000+ stars, 52M 월간 다운로드(2026 Q1) — 대규모 확산 채널 존재
→ **1만명+ 커뮤니티 실존 확인(다수 채널)**. §4A 기준 충족.

PLG 자가확산 가능성: 이 도구의 출력(예: "내 RTX4090은 Llama3.1-70B Q4_K_M 못 돌림, Q3_K_M은 됨")은 벤치마크 스크린샷/결과 공유 형태로 r/LocalLLaMA에 자발적으로 공유되는 문화가 이미 존재(예: "can it run Crysis"류 밈 확산과 유사한 패턴 — WhichLLM 자체도 "GPU 시뮬레이션 결과 공유" 기능 언급됨). 정성적으로 중간~높음 — 검증 가능한 정량 데이터는 없음(⚠️가정 태그).

---

## 4. 1인개발적합성 — 구조적 모트

양자화 전문성(KV-cache 계산, 아키텍처별(MoE vs dense, GQA vs MHA) 메모리 오버헤드, 컨텍스트길이·배치별 활성화 메모리)이 있으면 기존 무료 계산기보다 **정확도가 높은** 도구를 만들 수 있음 — 실제로 GH이슈들(#13677/#14674)이 보여주는 문제 자체가 "기존 계산기/런타임이 부정확하다"는 증거.

**단, 이것이 클라우드 대기업이 구조적으로 못 따라오는 모트인가? 아니다.** VRAM/양자화 계산은 궁극적으로 공식·벤치마크 데이터 문제이며, Nvidia/Google/Meta가 원하면 언제든 훨씬 정확한 버전을 무료로 낼 수 있음(이미 Nvidia Model-Optimizer, HuggingFace 등이 유사 도구 보유). 이는 "이 사람만 할 수 있는 일"이 아니라 "이 사람이 지금 더 잘할 수 있는 일"에 가까움 — opportunity-evaluation.md §1의 경고("broad AI/LLM skill match ≠ structural moat")에 정확히 해당하는 사례. 좁은 스킬(양자화)이긴 하나, 이 특정 각도(하드웨어 사이징 계산기)는 데이터·공식 기반이라 온디바이스 프라이버시 각도 같은 사업모델 구조적 방어력이 아님.

실제 방어력이 있다면: **크라우드소싱된 실측 벤치마크 데이터베이스**(사용자들이 실제로 낸 tokens/sec 결과 축적) — 이건 시간이 지나며 쌓이는 데이터 모트가 될 수 있음(§5D Motte).

---

## 5. 타이밍 — MRS 데스크 추정

- 검색트렌드: 다수 SEO 계산기 사이트가 경쟁 중 = 검색량 존재하나 정량 데이터(Google Trends) 미확보 → 6/10
- 펀딩속도: 이 니치(VRAM/양자화 계산기) 직접 펀딩 0건 확인 → 2/10
- 경쟁밀도: 무료 계산기 10개+ + OSS CLI 1개 = 밀집하나 전부 비영리/콘텐츠성, "경쟁사" 정의(펀딩기업) 기준으로는 0~2 → 모호, 5/10로 절충
- 고객성숙도: r/LocalLLaMA·Ollama 사용자는 전문가급, 빠른 의사결정 → 8/10
- 인프라성숙도: llama.cpp/GGUF 생태계, LiveBench/Artificial Analysis 벤치마크 데이터 존재 → 7/10
- 미디어관심: 블로그성 커버리지만(SEO 목적), 주요 언론 보도 없음 → 4/10
- 규제명확성: 규제 프레임워크 자체가 해당없음(아래 §8 참조) — 규제 부재가 오히려 진입장벽 없음을 뜻함 → 8/10

가중평균(15/15/15/20/15/10/10%) = 0.15×6+0.15×2+0.15×5+0.20×8+0.15×7+0.10×4+0.10×8 = 0.9+0.3+0.75+1.6+1.05+0.4+0.8 = **5.8/10 → 경계(borderline, 4–7 밴드)**

---

## 6. 페인빈도×강도 매트릭스

빈도: 새 모델/새 하드웨어를 시도할 때마다 반복 발생 → HIGH
강도: 크래시·OOM은 짜증나지만 우회 가능(포럼 검색, trial-and-error), 업무 중단급 긴급성은 아님 → LOW~MODERATE

→ **Vitamin Zone(HIGH빈도×LOW강도)** 배치. "있으면 좋지만 돈은 잘 안 냄" 구간 — 구독형 SaaS에 불리한 신호.

---

## 7. 감점요인

- 지원부담: 낮음(셀프서브 계산기형 도구, 사람 개입 불필요)
- 인프라복잡도: 중간 — 신규 모델/아키텍처(MoE 등) 나올 때마다 계산 로직 업데이트해야 하는 지속 유지보수 부담(C05의 "day-1 GGUF 자동화"와 유사한 성격의 레이스)
- 니치협소: 무료 대체재가 이미 10개+ 존재하는 상황에서 유료화 여지가 좁음 — 바텀업TAM 참조

---

## 8. 리스크게이트

**5A 블랙스완(5항목 전부 미해당, PASS):**
1. 플랫폼의존 70%+ — 아니오(특정 API/플랫폼에 종속 안 됨, 로컬 실행형 도구)
2. 빅테크 로드맵 겹침 — Ollama 자체는 이 기능(정밀 VRAM 진단+양자화 추천)을 기본제공하지 않음(이슈가 여전히 open), Nvidia Model-Optimizer는 있으나 이건 모델 최적화 라이브러리지 하드웨어 사이징 추천 UX가 아님 → 없음으로 판단(단, 향후 Ollama가 직접 흡수할 리스크는 §5D에 기록)
3. EU AI Act 금지목록 — 해당없음
4. 의존 API 가격인상 시 마진≤0 — 해당없음(의존 API 없음)
5. 모델 폐기 리스크 — 해당없음(도구가 LLM API에 의존하지 않는 순수 계산/벤치마크 로직 기반일 수 있음)

**5B API의존성**: 낮음 — 핵심기능(VRAM 계산, 양자화 매핑)은 LLM API 호출 없이 순수 공식/벤치마크 데이터로 동작 가능. (검색 인터페이스에 LLM을 얹으면 의존성 생기나 필수 아님.)

**5C 규제분류**: 검색(EU AI Act GPAI 가이드라인, 2026-07-04) — 양자화된 모델은 원본 모델의 컴퓨트(FLOPs) 분류를 상속하지만, 이는 **모델 자체**를 배포하는 주체에 해당하는 규정이다. 이 후보는 모델을 만들거나 배포하지 않고 "당신 하드웨어에 어떤 양자화가 맞는지 추천"만 하는 도구이므로 GPAI 분류 대상이 아님 — **최소위험**.

**5D 방어력 로드맵**: Bailey(빠른진입)=쉬움(2~4주 MVP 가능). Motte(장기방어)=계산 로직 자체는 방어력 없음(공식 기반, 아무나 복제 가능) — 유일한 잠재 모트는 **크라우드소싱 실측 벤치마크 데이터베이스**(WhichLLM도 이 방향). 데이터 축적 전까지는 방어력 약함.

---

## 9. 수요크로스체크

- **G2/Capterra**: "quantization" 또는 "model optimization" 전용 카테고리/리뷰 검색(2026-07-04) — 검색결과에 구체적 카테고리·리뷰 확인 안 됨(플랫폼 개요 정보만 반환). → **G2/Capterra 구매의도 신호 미확인**(검색 결과 자체가 이 정도 니치를 포착 못함 — 규칙2 재조사는 browsermcp/Playwright가 필요하나 이번 작업 범위는 WebSearch/WebFetch로 제한됨. 갭으로 명시.)
- **구인공고**: ZipRecruiter "Language Model Quantization" 구인 존재, $18.99~$39.18/hr(2026-06-05 기준 데이터) → 양자화 관련 예산 자체는 존재하나, 이는 "양자화 엔지니어 고용" 수요이지 "양자화 추천 도구 구매" 수요가 아님 — **간접신호로만 인정**.
- **다크퍼널**: r/LocalLLaMA·Ollama Discord(197k)에서 위 GH이슈들에 대한 자발적 불만 확인(정성적) — 실제 커뮤니티 반응이나, 이게 "지불의사"로 이어지는지는 미확인.

---

## 10. 바텀업 TAM

화이트리스트 소스 우선 사용:
- **SlashData**(업계 조사기관, report-mill 아님이나 §7 화이트리스트 명시 목록엔 없음 — 준신뢰로 표기): 2026년 초 전세계 활성 개발자 47.2M명(2021년 26.9M에서 성장)
- Evans Data: 전문 개발자 35.6M명(2030년 45.6M 전망) — 유료전문가만 카운트, 방법론 상이
- Ollama: 52M 월간 다운로드(2026 Q1), GitHub 165k stars, Discord 197k — "로컬 LLM 배포자" 프록시 규모 추정용(다운로드 수는 중복 포함 가능성 있어 순수 유저수 아님, 과대추정 위험 명시)

**바텀업 계산(⚠️ 가정 다수, 데스크 추정)**:
- 개발자 모집단 47.2M 중 "로컬 LLM 배포·튜닝을 실제로 하는" 세그먼트 1~3% 가정 → 47만~140만명
- 이 중 유료 전환 가능 비율: 위 §1/§6에서 확인된 "무료 대체재 10개+ 존재, Vitamin Zone, 정보성 검색의도 우세"를 감안해 **1% 미만**으로 보수 추정 → 4,700~14,000명/팀
- 가격: 개인 대상 $9/mo는 §4D "함정" 경고 대상 — 대신 팀/조직 GPU조달계획 대시보드로 B2B 피벗 시 $49~99/mo/팀 가능
- **바텀업 매출 규모(보수~낙관 밴드)**: 500팀×$49/mo×12 = 연 $294K ~ 5,000팀×$99/mo×12 = 연 $5.94M
- **top-down 15% 대조 불가**: 이 니치를 전담 사이징한 Statista/Gartner/IBISWorld 등 화이트리스트 리포트 자체가 존재하지 않음(니치가 너무 좁아 업계 리포트 대상이 안 됨) — §7 요구사항대로 report-mill 단독출처는 사용하지 않았으며, 대신 top-down 대조가 원천적으로 불가능함을 갭으로 명시.

---

## 11. §8 프레임워크

- **과금모델**: 프리미엄(무료 계산기 동일 제공) + 유료 티어(CI/CD 파이프라인용 API·CLI, 크라우드소싱 실측 벤치마크DB 접근, 팀용 GPU조달 대시보드) — 사용량기반 오버리지는 API 호스팅형으로 갈 경우 가능
- **프리미엄 vs 트라이얼**: TTV(가치체감시간) < 5분(모델명+GPU 입력→즉시 답) → **명백히 Freemium 영역**(TTV<1시간 기준 충족) → $9/мо류 개인과금은 함정, 팀/조직 단가로 가야 solo economics(§4D, ≥$49~99/mo) 성립
- **boring vertical**: 예 — "계산기" 자체는 전형적인 boring 유틸리티. 단 §8 경고대로 "boring + 워크플로우 깊이"가 있어야 리텐션이 높다(91% vs 78~85%) — 이 후보는 현재 **워크플로우 깊이가 얕음**(1회성 계산 페이지에 그칠 위험). 실제 배포 파이프라인(Modelfile/vLLM 실행설정 자동생성, GPU 교체시 재확인 알림 등)까지 통합해야 boring-vertical 리텐션 이점을 실제로 누릴 수 있음 — 현재 스코프로는 이 이점을 자동으로 못 받음.

---

## 접근 실패/미확인 체크리스트 (규칙1)

- [ ] G2/Capterra "quantization"/"model optimization" 세부 카테고리 직접 열람 — WebSearch로 구체 카테고리·리뷰 확인 실패, 도구범위(WebSearch/WebFetch만) 제약으로 직접 사이트 크롤링 못함 — 2026-07-04
- [ ] r/LocalLLaMA 정확 회원수 — 소스 2건 상충(766k vs 266.5k), 1차 소스(reddit 자체) 미방문 — 2026-07-04
- [ ] Google Trends 실측 검색량("VRAM calculator" 등) — 정량 데이터 미확보, 정성 추정만 사용 — 2026-07-04
