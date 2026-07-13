# C08 Stage 3 Deep-dive — Raw Research Notes

세션: 2026-07-03-shotgun-painpoints / Stage3 C08
도구: WebSearch/WebFetch만 (오케스트레이터 직접 지시, browsermcp/Playwright 금지)
날짜: 2026-07-04

## 1. §5D 리스크게이트 — Neural Magic/OctoML 로드맵 재확인 (최우선 지시사항)

**Neural Magic (Red Hat 인수, 2025-01 완료)**
- Red Hat FAQ, Red Hat 공식 블로그: https://www.redhat.com/en/about/press-releases/red-hat-acquire-neural-magic (날짜 미상, 2025-01 인수 발표 기준)
- Red Hat "Predictable AI: January and February validated model batches" — 2026 최신 (2026-02 기준, 최신): LLM Compressor(양자화 라이브러리) + lm-eval-harness로 FP8/NVFP4 정확도 검증. **초점은 vLLM 추론스택 + 데이터센터/서버 GPU 정확도 검증이지 모바일 디바이스 배포 전 스케일값 사전검증이 아님.**
- vllm-project/llm-compressor Q1 2026 로드맵(issue #2262, 2026 최신): "근시일 초점은 NVFP4/MXFP4 안정화·성능개선·모디파이어 기능 확장" — **모바일/엣지 스케일값 사전검증 언급 전혀 없음.**
- 판정: **로드맵 겹침 없음 확인.** Neural Magic/Red Hat은 서버사이드(vLLM) NVFP4/MXFP4 데이터센터 양자화 정확도 검증에 집중, C08의 "모바일 배포 전 스케일값 사전검증"과 세그먼트·기술스택 모두 상이.

**OctoML (NVIDIA 인수, 2024-09-25 완료, $165M)** — (출처, 2024-09, 오래됨이나 인수 사실은 영구적)
- MarketScreener/Forbes/HPCwire: OctoStack(온프레미스 상품)은 스탠드얼론 상품으로 단종, 핵심기술은 NVIDIA 로드맵에 흡수. Luis Ceze(전 CEO)는 NVIDIA VP AI systems software로 합류.
- 2026년 NVIDIA의 구체적 "모바일 양자화" 로드맵을 명시한 자료 검색 결과 없음(검색 0건에 가까움) — NVIDIA는 데이터센터/서버 GPU(H100/B200 등) 추론 최적화가 핵심 사업이며 모바일 온디바이스 배포는 사업모델 구조상 우선순위 밖.
- 판정: **로드맵 겹침 없음 확인.**

**결론(§5D 재확인 완료)**: 두 인수 사례 모두 세그먼트가 다름(서버/데이터센터 vs 모바일 온디바이스) — 이전 세션 갭이었던 "제품라인 확장 흡수위험"은 **낮음**으로 재확인. 단, 아래 §1-b(신규 발견)의 1st-party 툴 리스크가 더 실질적 위협으로 확인됨.

## 1-b. 신규 발견 — PyTorch/Meta 1st-party 툴 부분 중첩 (Method D가 놓친 리스크)

- PyTorch Numeric Suite (공식 튜토리얼, docs.pytorch.org) — 양자화모델 vs float모델 통계 비교, SQNR(Signal-to-Quantized-Noise Ratio) 계산 `torchao.quantization.utils.compute_error` 제공.
- ExecuTorch Developer Tools: ETDump(프로파일러), ETRecord(인스펙터), model debugger — 공식 문서(docs.pytorch.org/executorch, 여러 버전 0.7/1.0/1.3) 명시.
- **단, 이 툴들은 "정확도 저하"(accuracy degradation) 비교용이지, C08이 겨냥하는 "스케일값이 finite/normalized/positive라서 백엔드(XNNPACK/CoreML/QNN)가 런타임에 크래시 없이 로드 가능한가"를 배포 전에 정적 검증하는 기능은 명시적으로 확인되지 않음.** 즉 "사후 정확도 비교"와 "사전 구조적 유효성 검증"은 다른 문제.
- 리스크 분류: **§5A 부분 히트(Partial hit, 전체 세그먼트 아님)** — Meta/PyTorch 코어팀이 이 좁은 갭(스케일값 사전검증)을 무료로 확장할 수 있는 구조적 여력과 동기가 있음(이미 인접 툴 보유). Auto-reject 아님(전체 세그먼트 막힌 것 아니고 이 정확한 서브기능만 잠재적으로 무료화 위험) → ADD/SUBTRACT 점수에 캐션으로 반영.

## 2. WTP — 유사 검증도구 유료화 사례

- **Deepchecks**: 오픈소스 코어 무료 + 매니지드 SaaS 유료(Basic $1,000/월, Pricing plan 페이지 https://www.deepchecks.com/pricing/, 접근일 2026-07-04, 최신). ML validation을 유료화한 실제 선례 — **인접 카테고리 WTP 증거는 있음.**
- **Giskard**: 오픈소스 프레임워크, 명확한 유료 티어 확인 안 됨(검색 결과 무).
- **Qualcomm AI Hub / Workbench**: 모델 다운로드·기본 브라우징 무료, Workbench로 클라우드 호스팅 Qualcomm 기기에서 양자화·검증·프로파일 가능 — **가격 정보 확인 실패(체크리스트 등재)**. Qualcomm 자체가 이미 이 영역(양자화+온디바이스 검증)에 1st-party 무료/번들 툴을 제공 중이라는 사실 자체가 하나의 경쟁 신호.
- 결론: **직접적으로 "양자화 스케일값 사전검증"만 파는 유료 제품의 선례는 확인되지 않음(갭)** — 인접 ML-testing 카테고리의 WTP만 간접 증거로 인정.

## 3. 유통 — PyTorch/ExecuTorch 커뮤니티 규모, PLG

- ExecuTorch GitHub: 4,774 stars / 1,059 forks / 904 open issues (2026-07-01 기준, 최신) — https://github.com/pytorch/executorch
- 규칙 §4A 기준(≥10k 커뮤니티) **미달** — 4,774 stars는 llama.cpp/Ollama류 대비 훨씬 작은 커뮤니티.
- r/LocalLLaMA는 대형 커뮤니티이나 "ExecuTorch/모바일 양자화 배포"는 그 안의 좁은 서브토픽.
- PLG 가능성: CI(GitHub Actions)에 통합되는 사전검증 도구라면 PR 코멘트·배지로 비사용자에게도 노출되는 self-spread 여지 있음(자체 판단, 실측 근거 없음 — ⚠️가정).

## 4. 1인개발적합성 — 구조적 모트

- 이 도구는 양자화 스케일/dtype 파라미터의 수치적 유효성(정규화·finite·positive 등 백엔드별 요구조건)을 아는 전문성이 필요 — 빌더의 "양자화" 스킬이 정확히 소구됨(범용 코딩 아님).
- 좁은 스킬(엣지서빙/양자화 내부수치)이라 클라우드 대형 벤더가 사업모델 구조상 못 따라오는 영역은 아니고(§5D에서 확인했듯 Meta/PyTorch가 이미 인접 툴 보유), **구조적 모트가 완전하지 않음** — 빌더 스킬이 "필요조건"이지 "충분조건"은 아님.

## 5. 타이밍 — MRS 7신호 데스크 추정 (⚠️ASSUMPTION 다수, 정밀 데이터 없음)

| 신호 | 가중치 | 점수(1-10) | 근거 |
|---|---|---|---|
| Search trend | 15% | 5 | "quantization" 검색은 활발하나 "scale validation" 자체는 틈새, 정량 볼륨 데이터 없음(⚠️가정) |
| Funding velocity | 15% | 2 | 이 좁은 니치 전용 펀딩된 스타트업 확인 안 됨(0개) |
| Competitive density | 15% | 2 | 직접 경쟁사 0~2개(Neural Magic/OctoML은 세그먼트 상이라 사실상 0) |
| Customer sophistication | 20% | 7 | 대상 개발자는 기술적으로 정교, OSS CLI 평가에 익숙, 결정 빠름 |
| Infrastructure maturity | 15% | 7 | PyTorch/ExecuTorch/AIMET 생태계 성숙, 통합 지점 다수 |
| Media attention | 10% | 2 | 전용 기사·커버리지 확인 안 됨 |
| Regulatory clarity | 10% | 7 | 규제 마찰 없음(minimal-risk 카테고리) |

가중평균 MRS ≈ 4.7/10 → **데스크 프록시 기준: borderline(4-7) 하단, 약함에 근접.** 화려한 성장률 부재 자체가 "너무 이르다"와 "너무 작다" 둘 다일 수 있음(구분 어려움, 갭으로 기록).

## 6. 페인빈도×강도

- 반복성: 백엔드별(XNNPACK #11355/#6925/#8830/#8138, CoreML #12059, 디바이스 mismatch #16250, GRU #10104 등) 독립 이슈 다수 확인 — "파이썬에서 작동, 온디바이스서 실패" 패턴이 반복 재발.
- 강도: 빌드-테스트-배포 사이클 낭비(시간 손실)이나 "hair-on-fire"(못 버티는 긴급성)는 아님 — Sweet Spot(고빈도·중강도)에 가까움, 단 구독형 정당화 강도는 다소 약함.
- 판정: 6/10.

## 7. 리스크게이트 (§5 전체)

- **5A 블랙스완**: ①플랫폼의존 70%+ — 해당없음(멀티백엔드 대상 독립 도구) ②Big Tech 로드맵 겹침 — **부분 히트**(§1-b, PyTorch Numeric Suite/ETDump가 인접 정확도검증 제공, 전체가 아닌 "사전 구조적 검증" 서브기능만 리스크) ③EU AI Act 금지목록 — 해당없음 ④API가격인상 시 마진소멸 — 해당없음(특정 유료 API 의존 없음) ⑤모델 지원중단 리스크 — 낮음(정적분석 도구, 특정 모델에 종속 안 함). **자동탈락 없음, 부분히트 1건은 캐션으로 반영.**
- **5B API의존성**: 낮음(자체 정적 분석 로직, 외부 LLM API 호출 불필요).
- **5C 규제분류**: minimal-risk(개발자 도구/생산성) — 낮은 부담.
- **5D 방어력**: Bailey(초기진입)는 약함(브랜드·커뮤니티 없음), Motte(구축가능 모트)는 "다중 백엔드(XNNPACK/CoreML/QNN/MediaPipe/TFLite/ONNX Runtime) 커버리지 축적"이 이론상 가능하나, 이는 동시에 **인프라복잡도 감점요인**(아래 §9)과 직결 — 1인이 다중 백엔드를 계속 추적·유지하는 부담이 큼.

## 8. 수요크로스체크 (ET 아님, WebSearch)

- **구인공고**: ZipRecruiter/Indeed — "Deep Learning Quantization" 미국 639건(Indeed, 2026-05 기준, 최신), Qualcomm/Tesla/NXP/XPENG 등이 양자화 엔지니어 직접 채용 중 — **예산 배정 신호는 확인**되나, 이는 "회사가 내부 인력을 고용"하는 신호이지 "제3자 검증도구를 산다"는 직접 구매의도 신호는 아님(§4-2-5 유의사항 — 구분 필요).
- **G2/Capterra**: "모바일 ML 배포 도구" 전용 카테고리 없음 — MLOps 플랫폼 카테고리(g2.com/categories/mlops-platforms, 2026-06 업데이트, 최신)에 통합돼 있으며 "모델 모니터링·실험추적"이 주요 관심사로, 이 니치 전용 리뷰 신호는 확인 안 됨.
- **다크퍼널**: r/LocalLLaMA 2026년 봄 스레드(remio.ai 인용, 2026 최신)에서 양자화 관련 문제해결 스레드가 반복적으로 나타난다고 확인되나, 이는 "로컬 실행 전반의 마찰"이며 "스케일값 사전검증" 특정 사안은 직접 인용문으로 확인되지 않음(간접 근거).
- 종합: **부분 확인** — 구인공고·커뮤니티 마찰 신호는 있으나 직접적 구매의도(G2/Capterra 리뷰, 명시적 유료 검증도구 요청)는 확인 안 됨.

## 9. 감점요인

- **지원부담**: 낮음~중간(OSS CLI 기본 셀프서브, 모델별 예외케이스는 문의 발생 가능) — 경미한 차감.
- **인프라복잡도**: **중간~높음** — 다중 백엔드(XNNPACK/CoreML/QNN/MediaPipe/TFLite/ONNX Runtime) 각각의 스케일/포맷 요구조건을 계속 추적·업데이트해야 함, 1인이 감당하기엔 유지보수 부담이 지속적으로 누적. 차감 근거로 채택.
- **니치협소**: 아래 §10 바텀업TAM 참조 — 실질적 결제고객 수가 매우 제한적일 가능성.
- **리스크게이트 히트**: 전체 자동탈락 없음(부분히트만).

## 10. 바텀업 TAM (⚠️ASSUMPTION — 정밀 3자 데이터 없음, 데스크 추정)

- ICP: ExecuTorch/모바일-엣지 양자화 배포를 상시 운영하는 팀. ExecuTorch GitHub 스타(4,774) 및 "Deep Learning Quantization" 구인공고(미국만 639건, 활성 채용 중인 기업이 이 정도) 등을 근거로 전세계 실질 타깃 팀 수를 **약 2,000~5,000개 팀**으로 추정(⚠️가정, 화이트리스트 소스 아님 — Statista/IBISWorld 등 정식 시장보고서 미확인, 후속 1차조사 필요).
- 가격: §8 rubric 솔로경제성 하한 $49~99/월 가정.
- 침투율 1~5%(초기 니치 도구 현실적 범위, ⚠️가정) × 2,000~5,000팀 × $49~99/월:
  - 보수적: 1% × 2,000 × $49 = 20팀 × $49 = $980/월 (~$11.8K/년)
  - 낙관적: 5% × 5,000 × $99 = 250팀 × $99 = $24,750/월 (~$297K/년)
- **탑다운 대조 가능한 화이트리스트 출처(Statista/IBISWorld/Gartner 등) 확인 실패(체크리스트 등재)** — 바텀업 추정만 존재, 15% 이내 교차검증 불가.
- 판정: 범위가 매우 넓고(보수적 시나리오는 명백히 SOM 미달) 신뢰 가능한 시장 보고서 부재 — **"니치 협소" 감점 근거로 채택.**

## 11. §8 프레임워크

- Freemium vs Trial: TTV 추정 <1시간(CLI 설치+실행) → **Freemium** 적합.
- 과금모델: 하이브리드(기본 무료 OSS + CI seat당 또는 검증실행횟수 기반 유료 티어) 가능성, 단 §10 TAM이 너무 작아 하이브리드 모델이라도 수익 절대액이 작을 위험.
- Boring vertical: 해당(모바일 ML 배포 파이프라인 = "보링 버티컬") → 리텐션 프레임(91% vs 78-85%) 상 긍정적이나, 이는 "이미 확보한 고객의 이탈률"에 관한 것이지 "고객 획득 규모"의 문제를 상쇄하지 못함.

## 체크리스트 (규칙 1 — 접근 실패 항목)
- [ ] Qualcomm AI Hub Workbench 정확한 가격정책 — 조사목적: WTP 직접확인 — 실패사유: 공식페이지에 가격정보 비공개, 컨택폼만 존재 — 2026-07-04
- [ ] ExecuTorch #11355 이슈의 최종 해결(fix PR) 여부 — 조사목적: 문제가 이미 코어에서 해결됐는지 확인 — 실패사유: 검색결과에 후속 코멘트/PR 확인 안 됨 — 2026-07-04
- [ ] 이 니치 대상 Statista/IBISWorld/Gartner 등 화이트리스트 시장보고서 — 조사목적: 탑다운 TAM 대조 — 실패사유: 검색 0건(전문화된 니치라 상용 리서치 벤더가 커버 안 함으로 추정) — 2026-07-04
