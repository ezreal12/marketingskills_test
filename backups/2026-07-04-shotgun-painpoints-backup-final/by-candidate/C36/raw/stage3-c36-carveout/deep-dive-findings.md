# Raw — Stage 3 딥다이브 C36-카브아웃 (국방/제조업IoT 전용 온디바이스 연합학습)

수집일: 2026-07-04. 도구: WebSearch/WebFetch만.

## 1. WTP (§1 25%)

- Samsara(제조/IoT 텔레매틱스 플랫폼): **$30–50/디바이스/월** 공개가. 센서하드웨어 $15–50/유닛 별도.
- C3.ai / Uptake: 공개가 없음, "custom enterprise pricing" — Uptake는 특히 대기업向, 중소기업엔 부담스러운 가격대로 알려짐.
- 이들은 전부 **중앙집중형 IoT/AI 플랫폼**이지 온디바이스 FL 전용은 아님 — 그러나 "이 정도의 엔터프라이즈 지불의사가 인접 카테고리(예측정비 IoT)에 존재한다"는 증거로는 유효.
- FL 전용 벤더(Sherpa.ai, FedML/TensorOpera, DynamoFL)는 전부 커스텀 엔터프라이즈 가격, 공개 요금표 없음. 셀프서브 모델 없음 — 전부 세일즈모션 필요.
- 결론: WTP는 **엔터프라이즈 레벨에서는 존재**(경쟁사가 실제 유료 고객·투자를 유치)하나, **솔로 개발자가 자력으로 도달 가능한 셀프서브 WTP 증거는 없음**(regulatory-heavy B2B는 구조적으로 셀프서브 불가능).
- 출처: [Samsara/Uptake pricing](https://www.samsara.com/resources/marketplace/uptake), [C3 AI Suite pricing](https://www.softwareadvice.com/artificial-intelligence/c3-iot-platform-profile/) — 2026, 최신.

## 2. ODI 언더서비스 (§2A)

- Importance: 국방/제조 양쪽 다 "경쟁사/타공장과 데이터 공유 없이 협업학습" 니즈는 실재(문헌 다수 확인 — Federated learning for Industrial IoT 서베이 논문들, arXiv 2411.00511 "Tactical Edge IoT in Defense").
- Satisfaction: 중앙집중형 IoT 플랫폼(C3.ai/Uptake/Samsara)은 이 프라이버시 보존 요구를 충족 못 함(중앙 클라우드 업로드 전제) → 이론적 Importance-Satisfaction 갭 존재.
- 그러나 이 갭을 **상용 제품으로 이미 메우기 시작한 벤더가 존재**(Sherpa.ai, 아래 §3) — 순수 "미충족"은 아니고 "부분 충족 시작 단계".
- 출처: arXiv 2411.00511(Tactical Edge IoT), MDPI FL predictive maintenance(2025) — 최신.

## 3. 경쟁공백 재검증 — 🚨 중요 반증 발견 (§1 20%, 규칙4 §4-2-8 확증편향 색출)

**이전 Method D 판정("펀딩$10M+ 경쟁사 없음, PASS")을 재검증한 결과, 중요한 반증 신호를 발견함 — 이전 검증에서 놓친 경쟁사.**

- **Sherpa.ai**: 총 펀딩 **$25M+**($8.5M Series A + €1.4M EIC 그랜트 등, TechCrunch 2021 + 후속). 자사 홈페이지(sherpa.ai, 2026-07-04 fetch)에서 **"Aerospace & Defense"**와 **"Industry & Manufacturing"**을 명시적 5대 타깃 섹터 중 2개로 직접 광고: "Sherpa.ai enables defense and aerospace organizations to collaborate on advanced AI" / "Sherpa.ai empowers manufacturers to harness the full potential of Industry 4.0".
  - 제조업 케이스 스터디 확인: "multi-plant automotive components manufacturer" — 불량률 40%감소(연 €500만 절감), 계획외 다운타임 60%감소(연 €480만 절감) — **구체적 수치 있는 실제 케이스 스터디**(고객사명 비공개지만 §4-2-3 "본문 실제 읽음" 기준 충족).
  - 국방 부문은 named case study는 확인 못함(마케팅 카피 수준) — 국방 쪽은 **부분 히트**(§5A partial-hit 원칙 적용: 제조업은 실사용 증거 있음=풀히트에 가까움, 국방은 마케팅 주장뿐=약한 히트).
  - **이는 candidates.md의 기존 "국방/제조IoT: 펀딩$10M+ 경쟁사 없음 PASS" 판정과 직접 모순된다.** 이전 검증(raw/carveout-legal-combo-etorigin/method-d-findings.md §4)은 Sherpa.ai를 검색 대상에서 놓쳤다.
- 이외 FedML/TensorOpera($11.5M+$6M 시드), DynamoFL($15.1M SeriesA)는 금융/보험/자동차/전자 컴플라이언스 중심이라 제조IoT/국방 정조준은 아님 — 무관.
- 출처: [Sherpa raises $8.5M](https://techcrunch.com/2021/03/15/sherpa-raises-8-5m-to-expand-from-conversational-ai-to-b2b-privacy-first-federated-learning-services/) (2021, 오래됨이나 펀딩누적액수는 유효) · [sherpa.ai](https://sherpa.ai/) (fetch 2026-07-04) · [AI in Manufacturing case study](https://federated-learning.sherpa.ai/en/blog/ai-federated-learning-manufacturing-roi) (날짜 미상 블로그, 신뢰도 낮춤이나 수치 구체적).

## 4. 유통 (§1 20%, §4) — "조용한 vertical" 예외 적용

CLAUDE.md 규칙4 §4-2-4 예외(구인공고·업계리포트·컨퍼런스·RFP를 DP로 인정) 적용 근거: 국방/제조IoT는 컴플라이언스 민감 산업이라 공개 포럼 발언이 원천적으로 적음 — 타당.

- **RFP/SAM.gov**: "federated learning" 정확 매치 솔리시테이션 **못 찾음**(검색 결과 0건에 가까움 — Air Force "Human-Machine Teaming" 관련 솔리시테이션만 근접, FL 명시 아님). → 규칙1 체크리스트에 기록.
- **구인공고**: "federated learning" + defense/manufacturing 교차 채용공고 직접 검색에서 매칭 실패 — 대신 "Forward Deployed Engineer" 채용이 2025년 800%+ 증가(Databricks/Palantir 연방부문), 이는 일반 AI federal 수요 신호지 FL 특화 신호는 아님.
- **컨퍼런스**: ICDCS 2025 "International Workshop on EdgeAI"에 Federated IoT 세션 존재(학술) — 이는 산업계 바이어가 아닌 연구자 커뮤니티 신호.
- **업계 애널리스트**: 제조IoT FL 시장 자체를 보고서로 잡은 곳은 report-mill류(virtuemarketresearch.com, §7 화이트리스트 기준 거부 대상)뿐 — Statista/IBISWorld/Gartner/McKinsey 등 신뢰 출처에서 "Federated Learning for Manufacturing/Defense"를 별도 세그먼트로 잡은 자료를 찾지 못함(규칙1 체크리스트 기록).
- **10k+ 커뮤니티**: 없음(예상대로 — 조용한 vertical).
- 종합: "조용한 vertical" 가설 자체는 타당하나, 비-포럼 대체 DP(RFP·구인공고·업계리포트)로 대체해도 **직접 증거가 거의 잡히지 않음** — 이는 "청중은 있지만 조용하다"가 아니라 "청중 자체가 매우 좁고, 있어도 도달 경로가 대기업 세일즈모션(Sherpa.ai 방식)으로 이미 굳어져 있다"는 신호로 해석하는 게 더 정합적.

## 5. 리스크게이트 (§5)

### 5C 규제분류
- 국방: **매우 높음**. ITAR(국무부)/EAR(상무부) 이중 규제. ITAR "deemed export" 룰 — 외국인 직원에게 기술자료 노출=수출로 간주. CMMC 2.0 인증 필요(CUI 다루는 계약 시 Level 2 3자 평가 — 비용·시간 부담 상당, 소규모 업체도 예외 없음: "Size does not determine scope").
- 제조업(민간): 중간 — Industry 4.0 자체는 규제 낮으나, 국방 공급망에 물리는 제조사는 CMMC 적용받는 경우 많음(방산 하도급).
- 규정 성숙도: CMMC는 이미 시행 단계(2026 기준 다수 가이드 존재) — 규제 프레임 자체는 성숙했으나 **소규모 사업자에게 진입장벽으로 작용**하는 방향의 성숙도.

### 5A 블랙스완 (부분 히트 원칙 적용)
1. 플랫폼 의존 70%+: 해당 없음(OSS FL 프레임워크 기반 가능).
2. **빅테크 로드맵 겹침**: NVIDIA FLARE+Meta ExecuTorch는 모바일/헬스케어 중심(기존 후보 설명 그대로) — 국방/제조IoT 세그먼트는 **직접 겹치지 않음**(부분히트 아님, 이 축은 유효). 그러나 위 §3에서 발견한 Sherpa.ai는 정확히 이 세그먼트를 겨냥 — **별도의 부분히트**로 별도 기록.
3. EU AI Act 금지 목록: 군사/국방 용도는 통상 EU AI Act 적용 범위 밖(국가안보 예외) — 해당 없음.
4/5. API 의존성/모델 폐기: OSS 프레임워크 사용 시 낮음.

### 5D 방어력
- 기술적으로는(엣지 양자화/온디바이스 서빙) 클라우드 SaaS(Sherpa.ai도 사실 하이브리드/서버 조율 방식) 대비 구조적 차별점을 만들 여지가 있음 — 그러나 실제 진입장벽은 기술이 아니라 **조달·컴플라이언스·세일즈 관계**(Motte)이며, 이 Motte는 정확히 솔로 개발자가 가장 취약한 지점.

## 6. 수요크로스체크 (§6)

- G2/Capterra: FL 전용 카테고리 리뷰 존재하지 않음(니치 과소— 카테고리 자체가 없음).
- 구인공고: 위 §4 참조 — FL 특화 채용 신호 약함, 일반 federal AI 신호만 강함.
- 다크퍼널: 확인 불가(비공개 채널) — 규칙1 체크리스트에 "미확인" 기록.

## 7. 바텀업 TAM (§7)

- 상위-다운 소스: "Federated Learning for Industrial IoT Market"(virtuemarketresearch.com) — **§7 화이트리스트에서 명시적으로 거부 대상인 report-mill류**이므로 신뢰 불가, 참고치로만: 2023년 $0.15B(전세계, 전산업) → 2030년 $0.3B 전망. **이 숫자가 사실이라면 이미 매우 작은 시장**(국방+제조 서브세그먼트는 이 중 일부에 불과).
- 바텀업 추정(데스크):
  - 미국 방위산업기반(DIB) 등록업체 약 20万+(SBA/DoD 공개자료 대략치, 대부분 소규모 부품업체) 중 IoT/센서 데이터로 AI를 실제 운용할 규모의 기업은 극소수(대기업·1차 벤더 위주) — 실질 타깃 풀 **추정 수백 개사** 단위.
  - 다중 플랜트 제조사(자동차부품 등 Sherpa 케이스 유사군) — 미국+EU 합산 실질 타깃 **추정 수백~1천 개사** 단위.
  - 계약 규모: 엔터프라이즈 커스텀가(C3.ai/Uptake 유사 $50k~수십만$/년) 가정 시, 500~5,000 유저(§2 SOM 기준)에 도달하려면 **개별 대기업 계약**이 아니라 셀프서브 수천 유저가 필요한데, 이 세그먼트는 구조적으로 셀프서브가 불가능(엔터프라이즈+컴플라이언스 세일즈) → **§2 SOM 테스트 사실상 실패**(개별 대기업 계약 소수 확보 모델이지, 수백~수천 셀프서브 유저 모델이 아님).
  - Top-down(report-mill 수치) $0.3B(2030)조차 이미 매우 작고, 그마저 방위+제조업이 아닌 전산업 합산 — 방위/제조 서브세그먼트만 떼면 top-down 15% 크로스체크에 쓸만한 신뢰 가능 수치 자체가 없음(규칙1 체크리스트 기록).

## 8. 1인해커 실제 진입장벽 (오케스트레이터 추가 요청)

- **국방 조달**: SBIR/STTR Phase I은 1인 창업자도 법적으로 자격 있음(소기업 요건 충족 시)이나, 분류(classified) 작업 시 시설보안인가(FCL)+인원인가 필요 — 1인 인디해커가 통상 보유 못함. SBIR Phase I 자체는 비분류 R&D 주제 위주라 클리어런스 불필요하나, **그랜트 사이클(6-12개월+ 단계별)**이라 "빠른 첫 매출"이라는 솔로빌더 전제와 정면 충돌.
- ITAR: 기술자료가 국방물자리스트(USML)에 해당하면 등록(연 $2,250+) 및 컴플라이언스 프로그램 필요 — 1인 개발자에게 상당한 오버헤드.
- CMMC: CUI를 다루는 계약이면 레벨2 3자인증 필요 — 비용·시간 부담, "규모와 무관하게 적용"(위 인용).
- 제조업(민간) 쪽은 클리어런스 불필요하나 엔터프라이즈 B2B 세일즈사이클(수개월~1년+) 필요 — 이것도 솔로빌더의 "MVP 2-8주" 전제와 맞지 않음.
- **결론**: 이 세그먼트는 "만들 수 있는가"(기술 buildability)와 "혼자서 실제로 팔 수 있는가"(조달자격·인증·세일즈사이클)가 완전히 분리된 문제이며, 후자에서 구조적으로 막힘. 후자는 §1 Solo-builder fit 항목이 원래 캡처하려는 축(버일더블 MVP)과는 다른 축이라 루브릭에 별도 반영 필요 — Support burden/Infra complexity 감점요인으로 처리.

## 규칙1 접근 실패 체크리스트

- [ ] SAM.gov "federated learning" 직접 매치 솔리시테이션 검색 — 목적: RFP 존재 확인 — 실패 사유: WebSearch 검색 결과 0건에 근접, browsermcp/Playwright 사용 금지 지시로 SAM.gov 직접 브라우징 재조사 불가 — 2026-07-04
- [ ] "federated learning" 국방/제조 교차 구인공고 직접 매치 — 목적: 구인수요 확인 — 실패 사유: WebSearch 0건(연관 결과만) — 2026-07-04
- [ ] 다크퍼널(Slack/Discord 비공개 커뮤니티 논의) — 목적: 비공개 채널 수요 확인 — 실패 사유: 도구 접근 불가(비공개) — 2026-07-04
- [ ] Statista/IBISWorld/Gartner/McKinsey 등 신뢰 출처의 방위/제조 FL 서브세그먼트 시장규모 — 목적: top-down 15% 크로스체크 — 실패 사유: 검색으로 해당 세그먼트 전용 신뢰 출처 못 찾음(report-mill류만 존재) — 2026-07-04

(오케스트레이터 지시에 따라 browsermcp/Playwright 금지 — 규칙2 재조사는 이번 세션 범위 밖. 위 항목은 다음 세션에서 브라우저 재조사 대상으로 이월.)
