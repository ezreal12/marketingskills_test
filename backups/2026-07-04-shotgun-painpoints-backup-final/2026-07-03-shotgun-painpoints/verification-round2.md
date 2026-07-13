# 규칙4 적대적 검증 — Round 2 (독립 재검증, Round1과 무관한 신규 인스턴스)

검증일: 2026-07-04
검증 대상: 2026-07-03-shotgun-painpoints 세션 전체(Phase 1~5) — 특히 Round1 FAIL 결함 2건의 수정 여부 + 전체 §4-2 재적용
검증 원칙: 기본값 FAIL. 결함이 없음을 검증자가 직접 입증해야만 PASS. Round1 판정을 그대로 베끼지 않고 독립적으로 재판단함.

---

## 0. 결함1·2 수정 확인 (최우선 확인 사항)

### 결함1 — C29 법원판례 raw 백업 소실
- `raw/air-gapped/legal-privilege-court-cases-reverify.md`를 직접 열람함. 파일이 실재하며, 다음을 확인:
  - **US v. Heppner** (No. 25-cr-00503, SDNY, Judge Rakoff) — 재조사 결과 원 인용 완전 정확, 7개+ 로펌 client alert 교차확인(Harvard Law Review, Debevoise, Gibson Dunn, O'Melveny, Paul Weiss, NYSBA, White & Case).
  - **영국 판례** — 재조사 결과 원 인용이 부정확했음을 실제로 발견·정정: 정확한 사건명은 **R (Munir) v Secretary of State for the Home Department (AI hallucinations; supervision; Hamid) [2026] UKUT 81 (IAC)**, 판결확정일 **2025-11-17**(원 근거가 "2026-04"로 잘못 표기한 것은 로펌 커버리지 확산 시점과의 혼동이었음이 확인됨). "Hamid"가 당사자명이 아니라 Upper Tribunal 감독관할(Hamid jurisdiction) 표기라는 점도 정확히 규명됨. 15개 이상 로펌/공식 판결문 DB(BAILII, ICLR, tribunalsdecisions.service.gov.uk, 판결문 PDF 원본 링크)로 교차확인됨.
- `candidates.md` 119행(C29 항목)을 대조한 결과, 위 정정 내용이 **정확히 그대로 반영**되어 있음(사건명·날짜·"Hamid"의 실제 의미까지 일치). raw 파일과 SSOT 서술 간 불일치 없음.
- **판정: 결함1 해소 확인.** raw 백업이 재생성되었고, 인용은 원문 대조까지 거쳐 실제로 정확해졌으며(오히려 재조사 과정에서 원래도 몰랐던 2차 오류(사건명·날짜)까지 스스로 찾아내 정정한 점은 확증편향 없이 이루어진 양호한 사례), candidates.md의 근거강도 표기도 "완전무결"에서 "정정됨" 형태로 정직하게 하향 조정되어 있음.
- **잔여 발견(신규, 경미)**: `progress-air-gapped.md` 10행이 여전히 "업계 애널리스트/법원판례... 완료... backup: `raw/analyst/2026-07-03-legal-privilege-waiver-court-cases.md`"라는 **존재하지 않는 원 백업 경로를 정정 없이 그대로 유지**하고 있다. SSOT는 candidates.md이고 그쪽은 정확히 수정되었으므로 실질적 오도(誤導) 효과는 없으나, 규칙5 취지(raw 백업 추적성)상 채널별 progress 파일도 정정하는 것이 바람직하다. 이 세션의 다른 progress-*.md 파일들은 "진행상태만" 남기는 채널 로그 성격(Tier B, §4-6)이라 완벽한 자기정합성 기준을 엄격 적용하지 않는 대상으로 판단하며, 이 잔여 항목은 **PASS를 막는 결함으로 취급하지 않음**(사유: (a) SSOT인 candidates.md는 이미 정확, (b) 어떤 결론도 이 stale 참조에 근거하지 않음, (c) 수정 비용이 매우 낮은 문서 정리 항목일 뿐 사실관계 오류가 아님). 다만 세션 종료 전 정리를 권고한다.

### 결함2 — Method D 실행 순서 위반(§4-2-11)
- candidates.md 164~166행에 위반 사실이 삭제·은폐 없이 그대로 남아있음을 확인. "소급수정 불가, 판정 타당성엔 영향없음"이라는 결론과 재발방지 메모가 명시됨.
- **추가 검증(신규)**: progress-edge-llm-quant.md, progress-android.md, progress-llm-agents.md, progress-air-gapped.md, progress-rag.md를 직접 대조한 결과, 이번 위반은 candidates.md가 명시한 "Marketplace/RAG 클러스터"에 국한되지 않고 **Edge-Quant·Android·LLM-Agents·Air-gapped를 포함한 사실상 전체 7개 클러스터**에서 Phase 1(2026-07-03) 단계에 이미 GitHub 이슈 본문 정독·리뷰 다수 열람 등 상세 소싱이 이루어진 뒤 Phase 3(2026-07-04)에서 Method D가 실행된 동일 패턴임을 확인했다. 즉 실제 위반 범위가 candidates.md의 재발방지 기록보다 넓다.
- 이 사실이 판정에 영향을 주는지 검토: Method D는 순서와 무관하게 그 자체로 독립적으로 유효한 판정 기준(펀딩$10M+·로드맵겹침 확인)이므로, 순서가 늦었다고 해서 이미 도출된 KILL/PASS 결과 자체가 틀렸다는 근거는 없다(Round1과 동일한 결론). 따라서 이 확장된 범위 확인이 최종 PASS/FAIL 판정을 뒤집지는 않으나, **재발방지 기록의 정확성 자체는 개선 여지가 있음**(사소한 문서 완성도 이슈로 분류, PASS 비차단).

---

## 1. §4-2 체크리스트 — 독립 재판정 (Round1과 별개로 직접 판단)

1. **목적 달성도 — 달성.** 후보 36개 확보, Method D 7버킷 전부 완료, 카브아웃 20개+2결합 재검증 완료, 재료 추적표 존재, 최종 13개 숏리스트 산출. 스킬적합성 게이트(공통다운스트림 0번)도 별도 관문으로 실제 수행됨(36개 전수분류, 범용 22%로 소수 확인).
2. **근거 최신성 — 달성.** `date +%F` 확인 흔적 다수. 오래된 자료(Cline $32M 펀딩 발표 2025-07 등)는 "오래됨" 표기 후 사실 자체의 현재 유효성 별도 확인(펀딩 총액은 시간불변 사실이므로 유효 판단 타당).
3. **표본 적합성 — 달성.** ICP(엣지LLM/양자화/안드로이드/RAG/에이전트 개발자) 채널에서만 수집, 도메인 무관 카드(뷰티/DTC)는 스스로 배제.
4. **표본 크기(5DP) — 부분달성, 유예 타당.** Stage3(5DP+bottom-up TAM)는 사용자가 사전 승인한 스코프 밖(progress.md 6행)이며, 이는 CLAUDE.md 6-1 Depth Ladder의 단계 경계와 정합적. 각 후보의 "남은 갭" 열이 정직하게 얇은 근거를 표기하고 있어(#10 SMB KG "VOC 아직 얇음" 등) 은폐 없음.
5. **데이터 독립성 — 달성.** 벤더 자기홍보 배제 다수 재확인(예: HN production-rag 스레드에서 OP 본인(agentset.ai 운영)의 발언을 명시적으로 "벤더 자기홍보이므로 카운트 안 함" 처리, r/AI_Agents u/Warm-Reaction-456 리드젠 계정 배제).
6. **시장 규모 — 의도적 생략, 정직하게 문서화됨.** progress.md에 Stage3 범위 밖으로 사전 명시. 은폐 아님.
7. **경쟁사 깊이 — 달성.** 이번 라운드 신규 샘플링한 C06/C07/C10/C20/C22/C24 및 법무결합 findings 파일 전부 펀딩액·라운드·투자자·구체 제품기능(예: Basis QuickBooks/Xero/NetSuite/SAP 연동, Nexa AI의 버티컬별 명시 마케팅 타깃)까지 확인됨 — 이름 확인 수준 아님.
8. **확증편향/반대신호 — 달성.** Round1 지적사항 외 신규 확인: C10 카브아웃에서 "Cactus 펀딩$10M+ 미확정"이라는 자기 논거의 약점을 스스로 인정하고도 "제품·기능·트랙션이 동일하니 그럼에도 KILL"이라 논리적으로 방어(반증 시도 후 결론 유지, 임의로 유리하게 해석하지 않음). C29 재조사에서도 원래 조사자 스스로 몰랐던 2차 오류(영국 사건명·날짜)를 자기검증으로 찾아내 정정한 것은 확증편향 방지의 모범 사례.
9. **출처 추적성 — 달성(결함1 해소 확인, §0 참조).** 이번 라운드 신규 샘플링 10개 파일(C06/C07/C10 카브아웃, C20/C22 Method D, C24 Method D, 법무결합 findings, RAG HN, LangGraph #6731, AICore 클러스터) 전부 candidates.md 인용과 원문이 일치함을 직접 대조 확인. 불일치 없음. 단 §0에 기록한 progress-air-gapped.md 잔여 stale 참조는 경미한 예외로 남김(비차단).
10. **갭 명시 — 달성.** gaps.md·candidates.md 전반에 걸쳐 미검증·약한 근거가 얼버무려지지 않고 구체적으로 기록됨(예: Twinny 리뷰 11개 중 저별점 2개로 10개 기준 미달 보류, r/AI_Agents 벤더제외 후 신호 미달로 킬 유지).
11. **절차 준수 — 미달이나 이미 투명하게 기록·재발방지 처리됨(결함2), 추가로 위반 범위가 기록보다 넓었음을 신규 확인(§0 참조).** 소급수정 불가 항목이며 최종 판정 타당성에 영향 없음. Phase4→Phase5(검증)→결함조치→Round2 순서 자체는 규정대로 진행됨(카브아웃 재검증이 Method D 이후, 검증이 최종본 정리(Phase6) 이전에 실행 — 순서 위반 없음).

## 2. 규칙5 게이트(raw 백업+progress 기록)
- raw/ 173개+ 파일, progress-*.md 20개 파일 전부 실존 확인. 신규 10개 샘플 대조 전부 일치. C29 관련 결함은 재조사로 해소.
- §0에 기록한 progress-air-gapped.md의 잔여 stale 라인은 문서 정리 권고사항으로 남기되 게이트 실패로 취급하지 않음(사유는 §0 참조).

## 3. 규칙5-5 재료 추적표
- candidates.md 상단 표 재확인: 모든 "N" 행에 사유 기재 확인(예: "ET Meta Trends 카드명만 확보 245개 — N — 시간제약, gaps.md 등록"). 사유 없는 N 없음. Phase4 추가행(카브아웃재검증 20개+2결합, gaps재조사 2건, ET gaps 재확인 2건, Beauty/DTC 칩 26개)도 전부 Y/N+사유 기재. **이 항목 통과.**

## 4. 신규 raw 파일 대조 (Round1과 겹치지 않는 10개 샘플)

| raw 파일 | 대조 결과 |
|---|---|
| raw/carveout-edge-android/C06.md | 일치 (Nexa AI $16.5M, Qualcomm 파트너십 인용 정확) |
| raw/carveout-edge-android/C07.md | 일치 (Nexa AI 버티컬 마케팅, Edge Impulse Qualcomm 인수 인용 정확) |
| raw/carveout-edge-android/C10.md | 일치 (Cactus YC S25, 펀딩 미확정 갭까지 정직하게 기재) |
| raw/methodd-llm-agents/C20.md | 일치 (Portkey $18M Series A 2026-02 인용 정확) |
| raw/methodd-llm-agents/C22.md | 일치 (Galileo AI $68M, OpenAI Agents SDK 가드레일 인용 정확) |
| raw/methodd-marketplace/C24.md | 일치 (Cline $32M, MS Copilot Ollama 통합 2026-03, VS Code 공식문서 인용 정확) |
| raw/carveout-legal-combo-etorigin/method-d-findings.md | 일치 (Alexi $15M/LEGALFLY €15M+/Memgraph $14.2M/Probook $40M/Duality $63M 전부 candidates.md 인용과 일치) |
| raw/rag/hn/2026-07-03-production-rag-5m-documents.md | 일치 (벤더자기홍보 배제 처리 포함) |
| raw/llm-agents/github/2026-07-03-langgraph-infinite-loop-6731.md | 일치 |
| raw/android/issuetracker/2026-07-03-aicore-gemini-nano-cluster.md | 일치 (독립DP 3건 판단 근거 명시) |

전부 일치 — 신규 불일치 없음.

---

## 5. 최종 판정

# **PASS**

### 근거
- Round1이 지적한 결함1(C29 법원판례 raw 백업 소실)은 독립 재조사로 완전히 해소되었다. 재조사는 단순히 "파일을 다시 만드는" 수준을 넘어 원 인용의 2차 오류(영국 판례 사건명·날짜)까지 스스로 찾아내 정정했고, candidates.md(SSOT)에 그 정정이 정확히 반영되어 있음을 원문 대조로 확인했다.
- 결함2(Method D 순서 위반)는 소급수정이 불가능한 항목이며, 이미 투명하게 기록되고 재발방지 조치가 문서화되어 있다. 이번 라운드에서 위반 범위가 기록보다 넓었음(전체 7클러스터)을 추가로 확인했으나, 이는 Method D 자체의 독립적 유효성이나 이미 도출된 킬/패스 판정의 타당성을 훼손하지 않으며, 사실을 은폐하지 않고 투명하게 기록해온 이 세션의 패턴과 일관된 "기록의 정확성 개선 여지" 수준의 사안이다.
- §4-2 11개 항목을 Round1과 무관하게 처음부터 재적용한 결과, 새로운 실질적 결함(연구 결론에 영향을 주는 오류)은 발견되지 않았다. 신규 무작위 10개 raw 파일 대조에서도 100% 일치.
- 유일한 신규 발견은 `progress-air-gapped.md`의 stale 백업 경로 참조 1건으로, SSOT(candidates.md)에는 영향이 없고 어떤 결론도 이 참조에 의존하지 않는 문서 정리 수준의 사안이라 PASS를 막는 결함으로 판단하지 않았다.

### 비차단 권고사항(조건부 PASS 아님 — PASS 이후 편의상 정리 권고)
1. `progress-air-gapped.md` 10행의 stale 백업 경로(`raw/analyst/2026-07-03-legal-privilege-waiver-court-cases.md`)를 실제 백업 위치(`raw/air-gapped/legal-privilege-court-cases-reverify.md`)로 갱신하거나 "원 백업 파일 없었음, 재조사로 대체됨" 각주 추가.
2. candidates.md 166행의 재발방지 메모 범위를 "Marketplace/RAG"에서 "사실상 전체 7클러스터"로 넓혀 정확히 기록.

이 두 항목은 사실관계 오류가 아니라 문서 완성도 이슈이며, Phase 6(candidates.md 최종본 정리) 시점에 함께 처리하면 된다.
