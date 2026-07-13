# C29 법원판례 재검증 — Raw 백업 (독립 재조사)

- 조사일: 2026-07-04
- 조사자: 결함수정 서브에이전트 (WebSearch/WebFetch only)
- 목적: candidates.md C29 및 progress-air-gapped.md가 인용한 두 판례의 원본 raw 백업이 존재하지 않아, 실재 여부·정확한 인용을 독립적으로 재확인

---

## 1. United States v. Heppner (SDNY) — 재확인: 실재함, 세부사항 대체로 정확

**정확한 인용:**
- Case: **United States v. Heppner**, No. 25-cr-00503 (JSR), S.D.N.Y.
- Judge: **Jed S. Rakoff**
- 기소일: 2025-10-28 (증권/전신 사기 등 연방 중범죄)
- 구두 판결(bench ruling): **2026-02-10** — 특권/작업물 주장에 근거 없다고 판시
- 서면 의견서(written opinion): **2026-02-17** — "nationwide" 최초 판단(matter of first impression) 명시

**사실관계:** Heppner는 대배심 소환장을 받고 변호인 선임 후, 변호인의 지시 없이 공개(consumer) 버전 Anthropic Claude를 사용해 방어전략 관련 문서 약 31건을 작성. 연방수사관이 이 문서들을 전자기기에서 압수.

**핵심 판시 (3가지 독립 근거로 특권 부정):**
1. Claude는 변호사가 아니므로 "client와 attorney 간" 커뮤니케이션 요건 자체가 성립하지 않음.
2. 비밀유지에 대한 합리적 기대 없음 — Anthropic 개인정보정책상 사용자 활동을 모델 훈련에 활용하고 제3자(규제당국 등)에 공개할 권리를 유보.
3. 법률자문 획득 목적이 아니었음 — Claude가 정부 질의에 "저는 변호사가 아니며 공식 법률자문을 제공할 수 없습니다"라고 명시적으로 답변한 사실이 인용됨.
- Work product doctrine도 (a) 변호인의 지시·주도로 작성된 것이 아니고 (b) 변호인의 전략을 반영하지 않는다는 두 독립 사유로 부정됨.
- **중요 단서**: 법원은 AI를 특정해서 겨냥한 새 규칙을 만든 것이 아니라 기존 특권법리를 적용한 것이라고 명시. 만약 변호인이 Claude 사용을 "지시"했다면 Kovel doctrine(변호사의 고도로 훈련된 대리인 법리)상 결론이 달랐을 수 있다고 언급.

**교차확인 출처 (로펌/애널리스트, 전부 2026-02~03, 최신):**
- Harvard Law Review Blog (2026-03): https://harvardlawreview.org/blog/2026/03/united-states-v-heppner/
- Debevoise Data Blog (2026-02-11, 2026-02-17 update): https://www.debevoisedatablog.com/2026/02/11/district-court-rules-ai-generated-documents-are-not-protected-by-privilege/ , https://www.debevoisedatablog.com/2026/02/17/update-judge-rakoff-issues-written-opinion-that-ai-generated-documents-are-not-protected-by-privilege/
- Gibson Dunn: https://www.gibsondunn.com/ai-privilege-waivers-sdny-rules-against-privilege-protection-for-consumer-ai-outputs/
- O'Melveny: https://www.omm.com/insights/alerts-publications/sdny-first-of-its-kind-ruling-ai-generated-documents-are-not-privileged/
- Paul, Weiss: https://www.paulweiss.com/insights/client-memos/sdny-court-considers-whether-ai-generated-documents-are-subject-to-privilege-protections
- NYSBA: https://nysba.org/loose-ai-prompts-sink-ships-how-heppner-shook-the-legal-community/
- White & Case: https://www.whitecase.com/insight-alert/attorney-client-privilege-and-work-product-age-generative-ai

**판정: 실재 확인(CONFIRMED).** 세션 원 근거(사건명·법원·판사명·2026-02 날짜)는 정확했다. 다수(7개 이상) 독립 로펌 client alert로 교차확인됨. 12개월 이내(2026-02) 최신 자료.

---

## 2. 영국 판례 — 재확인: 실재하나, 사건명·날짜 인용이 부정확했음 (수정 필요)

**정확한 인용 (재조사로 확정):**
- 공식 사건명: **R (on the application of Munir) v Secretary of State for the Home Department (AI hallucinations; supervision; Hamid)**
- Neutral citation: **[2026] UKUT 81 (IAC)**
- 법원: Upper Tribunal (Immigration and Asylum Chamber), 영국
- 심리일: 2025-10-15, 2025-11-05
- **판결 확정(promulgated)일: 2025-11-17** ← 원 근거의 "2026-04" 판결일 표기는 오류
- 판결문 공개/로펌 커버리지 확산 시점: 2026-02(BAILII 게재) ~ 2026-03~04(대다수 로펌 client alert, 예: NRF 2026-04, HSF Kramer 2026-03)

**사실관계 정정:** "Hamid"는 사건 당사자명이 아니라, Upper Tribunal이 변호사의 전문적 행위기준 준수 여부를 감독하는 **"Hamid jurisdiction"**(2007년 Tribunals, Courts and Enforcement Act §3(5)에 근거한 감독관할)을 가리키는 괄호 표기다. 실제 당사자는 "Munir"이며, 원 조사에서 "UK v Secretary of State for the Home Department [2026] UKUT 81 (Hamid, Upper Tribunal, 2026-04)"라고 인용한 것은:
- (a) 원고명 "Munir"이 누락되고 "Hamid"가 마치 사건명인 것처럼 잘못 표기됨(다수 로펌 블로그 제목도 축약해서 "Hamid" 위주로 부르는 경우가 있어 혼동 소지가 실제로 있음 — 예: Norton Rose Fulbright 블로그 제목 자체가 "UK v Secretary of State for the Home Department (Hamid)"로 축약 표기).
- (b) 날짜가 실제 판결확정일(2025-11-17)이 아니라 로펌 커버리지 확산 시점(2026-04)으로 잘못 표기됨 — 약 5개월 차이.

**핵심 판시 (원 근거 취지는 정확):**
- "uploading confidential documents into an open source AI tool such as ChatGPT is to place this information on the public domain and [...] waive legal privilege" — 정확한 인용문 확인됨.
- 오픈소스(공개형) AI 도구(ChatGPT 등)와 폐쇄형/엔터프라이즈 AI 도구(Microsoft Copilot 등, 보안 네트워크 내 운영)를 구분 — 폐쇄형은 특권 상실 위험이 낮다고 시사.
- 이 사건 자체는 AI 환각(허위 인용) 및 변호사 감독의무 위반이 본질이었고, 특권상실 부분은 법원의 부수적 관찰(observation)로 다뤄짐 — "판결"이라기보다 "판시 중 관찰"에 가까움(법률자문사들도 대부분 "observes"라는 동사를 제목에 씀).

**교차확인 출처 (전부 2026-02~04):**
- Norton Rose Fulbright (2026-04): https://www.nortonrosefulbright.com/en/inside-disputes/blog/202604-court-guidance-that-use-of-open-source-ai-waives-confidentiality-and-legal-professional
- Herbert Smith Freehills Kramer (2026-03): https://www.hsfkramer.com/notes/litigation/2026-03/upper-tribunal-observes-that-uploading-confidential-documents-into-open-source-ai-tools-waives-client-confidentiality-and-legal-privilege
- Casemine judgment record: https://www.casemine.com/judgement/uk/699b4be160cb4f502f3c9148
- 공식 판결문 PDF: https://websitedc.s3.amazonaws.com/documents/Munir_v._SSHD_UK_17_November_2025.pdf
- ICLR: https://www.iclr.co.uk/document/2026001222/2026ukut81iac_TNA/html
- Tribunal decisions 공식 DB: https://tribunalsdecisions.service.gov.uk/utiac/2026-ukut-00081
- Law Gazette, DAC Beachcroft, Bird & Bird, Osborne Clarke, Birketts, Simmons & Simmons 등 다수 추가 교차확인 (전부 2026-03~04, 최신)

**판정: 실재 확인(CONFIRMED)하되, 원 근거의 사건명 표기("Hamid"를 사건명처럼 사용)와 날짜(2026-04를 판결일로 표기)가 부정확했음. 핵심 법리 취지(오픈소스 AI 업로드 = 특권상실)는 정확.**

---

## 종합 판정

| 항목 | 실재 여부 | 원 인용 정확도 |
|---|---|---|
| US v. Heppner (SDNY, Rakoff, 2026-02-10/17) | 확인됨 | 정확 (사건명·법원·판사·날짜 전부 일치) |
| UK Munir v SSHD [2026] UKUT 81 (Hamid) | 확인됨 | 부분 부정확 — 원고명("Munir") 누락, 판결확정일이 실제로는 2025-11-17(원 근거 "2026-04"는 로펌 커버리지 확산 시점과 혼동) |

**권고: C29의 근거강도를 "완전 무결"에서 "실재 확인되나 인용 세부사항 1건 수정 필요"로 하향 조정.** 두 판례가 실재하고 법리 취지가 정확하다는 점에서 C29의 핵심 논지(공개 AI 도구 사용 시 특권상실 리스크가 실제 사법부에 의해 확인됨)는 여전히 유효하다. 다만 candidates.md/progress-air-gapped.md의 인용은 다음과 같이 정정돼야 한다:
- "UK v Secretary of State for the Home Department [2026] UKUT 81 (Hamid, Upper Tribunal, 2026-04)" → **"R (Munir) v Secretary of State for the Home Department (AI hallucinations; supervision; Hamid) [2026] UKUT 81 (IAC), Upper Tribunal, 판결확정 2025-11-17(로펌 커버리지 확산 2026-03~04)"**
- 규칙4-2-4(조용한 vertical) 예외 적용 자체는 유효(법원판례는 벤더 자기홍보가 아닌 사법부 공식 판단이므로 비-포럼성 근거로 인정 가능). 다만 §4-2-9(출처 추적성) 관점에서, 최초 조사 시 raw 백업 파일이 실제로 생성되지 않았던 절차적 결함(규칙5 위반)은 이번 재조사로 raw 파일이 생성됨으로써 해소됨.
