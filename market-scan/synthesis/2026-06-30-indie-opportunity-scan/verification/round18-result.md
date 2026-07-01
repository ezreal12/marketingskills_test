# Round 18 적대적 검증 결과

- 검증일: 2026-06-30
- 검증 대상: `11-phase1-market-research.md` (전체)
- 기본 판정 원칙: FAIL — 결함이 없음을 입증해야 PASS
- 선행 라운드: Round 17 FAIL (NF-2, NF-3, NF-4 수정 지시)

---

## 판정: FAIL

---

## Round 17 수정 3건 확인

### NF-2 확인: Semrush One 가격

- 수정 지시: `$199~$399/월` → `$199~$549/월 (Starter $199, Pro+ $299, Advanced $549)`
- 현 문서 Line 44: `번들 Semrush One $199~$549/월 (Starter $199, Pro+ $299, Advanced $549)`
- **✅ NF-2 완전 수정됨.** `$399` 잔재 없음.

### NF-3 확인: Profound Series C Sacra 인용 날짜

- 수정 지시: `[Sacra, 2025]` → `[Sacra, 2026]`
- 현 문서 Line 45: `([Sacra, 2026](https://sacra.com/c/profound/))`
- **✅ NF-3 완전 수정됨.** `[Sacra, 2025]` 잔재 없음.

### NF-4 확인: Otter $8/월 → $8.33/월

Round 17은 "Line 268 (B7 AI Note Taking 섹션)의 `Otter $8/월`을 `Otter $8.33/월`로 교체"를 지시했다. 문서 전체에서 "Otter" 등장 위치를 grep으로 전수 확인한 결과:

| 위치 | 내용 | 상태 |
|------|------|------|
| Line 182 (테마 L 경쟁사 표) | `Otter.ai \| Free(300분/월) / Pro **$8.33/월**(연간)` | ✅ 정확 |
| **Line 207 (§1 핵심 6개 테마 요약 표)** | `✅ Fathom 무제한 무료, **Otter $8**` | **❌ 미수정** |
| Line 250 (B5 Briefly AI 행) | `Otter $8.33/월 ([Otter.ai 공식](https://otter.ai/pricing))` | ✅ 정확 |
| Line 268 (B7 AI note taking 행) | `Otter $8.33/월 ([Otter.ai 공식](https://otter.ai/pricing))` | ✅ Round 17 수정됨 |

**❌ NF-4 불완전 수정.** Round 17에서 지시한 Line 268은 수정됐으나, Line 207 요약 표의 `Otter $8`이 그대로 남아 있다. b3 백업(b3-resume-meeting.md, Line 75)은 `$8.33/월(연간)`임을 직접 확인(Otter.ai 공식 가격 페이지 2026-06-30 접근)으로 명시하고 있으므로, 이 불일치는 데스크 리서치로 즉시 메울 수 있는 결함이다.

---

## §4-2 체크리스트 전 항목 평가

### 1. 목적 달성도: ✅ 달성

페이즈 목적 하위 목표 분해:
- (a) Solo-builder fit High/Very High 후보 식별: ✅ 40개+ 후보 평가 (테마 J·G·C·K·I/K·L + B4~B9 그룹)
- (b) 시장 규모(§4-2 항목 6) 조사: ✅ 전 후보 URL·수치 포함
- (c) 결제 의향·경쟁사 가격(§4-2 항목 7) 조사: ✅ 전 후보 경쟁사 가격 포함
- (d) 반증 신호(§4-2 항목 8) 조사: ✅ 전 후보에 반증 신호 포함
- (e) 미커버 High-fit 테마(A/F/Q/R) 시장 규모: ✅ 서두 섹션에 별도 추가됨
- (f) Round 7 AEO 조사: ✅ 포함됨
- (g) B5·B6·B7·B8·B9 후보 조사: ✅ 모두 포함됨

### 2. 근거 최신성: ✅ 달성

- TechCrunch 2023-08 (Projectdiscovery): `오래됨 34개월` 태그 존재 ✅
- Mordor·Grand View 날짜 미상 자료: 모두 `날짜 미상 — 최신 추정` 명시 ✅
- 오래된 자료를 "현재 사실"처럼 쓴 항목: 없음 ✅
- GlobeNewswire AI Career Coach (2026-04-27), MarketsandMarkets 사이버보안 (2025-05): 12개월 이내 ✅

### 3. 표본 적합성: ✅ 달성

- 이번 페이즈 목적(시장 규모·경쟁사 가격·반증 신호 데스크 리서치)에 적합한 소스 사용
- 1차 조사로만 해결 가능한 갭(WTP 실측 등)은 §3에 올바르게 분리됨

### 4. 표본 크기: ✅ 달성

- 6개 핵심 테마 + B4(6개) + B5(7개) + B6(6개) + B7(6개) + B8(5개) + B9(4개) = 40개+ 후보
- 각 후보당 시장 규모·가격·반증 신호 3개 이상 차원 포함

### 5. 데이터 독립성: ✅ 달성

- 시장 규모: 복수 독립 기관 출처 병기 (GVR·MarketsandMarkets·Precedence Research 등)
- 가격 데이터: 공식 페이지 직접 접근 우선, 차단 시 대체 출처 명시 (simptok.com 등)
- 동일 스레드/게시물 반복 인용 없음

### 6. 시장 규모: ✅ 달성

전 후보에 URL이 달린 시장 규모 수치 포함됨:
- 테마 J/G/C/K/I-K/L: ✅
- 테마 A/F/Q/R (미커버 High-fit): ✅ 서두 섹션 별도 추가
- B5~B9 전 후보: ✅
- AEO: ✅ 독립 시장 수치 없음 → 상위 SEO SW $84.94B + 제로클릭 69% 통계로 대체 및 갭 명시

### 7. 경쟁사 깊이: ✅ 달성 (NF-2 수정 이후)

NF-2 Semrush One 가격 수정 완료. 전 후보에서 경쟁사 이름·가격·트랙션 확인됨:
- Otterly.ai: ARR·밸류에이션·팀 규모 포함 ✅
- Profound: Series B·Series C·ARR·고객 수 포함 ✅
- ElevenLabs: ARR $330M·밸류 $3.3B ✅
- Gamma: ARR $100M·유저 70M·밸류 $2.1B ✅
- 경쟁사 이름·홈페이지 확인만으로 끝난 항목 없음

### 8. 확증편향 / 반대신호: ✅ 달성

- 전 후보 능동적 반증 신호 포함
- 스타트업 실패 사례: Lorelight(GEO 폐업), PlayHT(TTS 폐업), McDonald's Voice AI 전국 철수 ✅
- 플랫폼 내장 위협: Zoom/Teams/Google Meet, MS Word Legal Agent, AWS Rekognition 등 ✅
- OSS 대안 WTP 압박: Unsloth·Flowise·Langflow 등 ✅
- Kea AI 자사 블로그 출처 삭제 후 독립 출처 교체 확인 ✅

### 9. 출처 추적성: ⚠️ 부분 달성 — **NF-4b 결함 발견**

NF-2·NF-3 수정으로 주요 출처 불일치는 해소됐다. 단, NF-4 수정이 불완전하다:

**NF-4b (Critical residual): Line 207 요약 표 `Otter $8` 미수정**

- 위치: Line 207, §1 핵심 6개 테마 요약 표, 테마 L (AI 미팅 노트) 행
- 현재 값: `✅ Fathom 무제한 무료, Otter $8`
- 정확한 값: `Otter $8.33/월` (b3 백업 Line 75 직접 확인, b3-resume-meeting.md)
- 동일 문서 내 다른 위치(Line 182, 250, 268)는 모두 `$8.33/월`로 표기됨
- 이 불일치는 데스크 리서치(b3 백업 참조)로 즉시 수정 가능
- §4-3 기준: "데스크 리서치로 메울 수 있는데 안 메운 결함" → FAIL 사유

창작·날조 수치: 전체 문서 검토 결과 없음.
이전 라운드 수정사항(NF-1, Kea AI 출처, Projectdiscovery 오래됨 태그, Notion AI 주석, Lorelight 폐업, pSEO Google 2026 업데이트 등): 모두 이행 확인 ✅

### 10. 갭 명시: ✅ 달성

- §3 "1차 조사로만 해결 가능한 비가역 갭" 섹션: WTP 실측, B2B 트리거 이벤트, 실제 전환율 3개 명시 ✅
- §4 "기타 명시 갭": HR/Cybersecurity 필터 갭, ET Trending Products 갭 ✅
- AEO 독립 시장 수치 없음 → 대체 수치 및 갭 명시 ✅

---

## 결함 목록 및 수정 지시

### FAIL 사유 결함 (데스크 리서치 가능)

| 코드 | 위치 | 오류 내용 | 수정 방법 |
|------|------|-----------|-----------|
| NF-4b | Line 207 요약 표, 테마 L 행 | `Otter $8` (소수점 이하 절사, `/월` 누락) | `Otter $8.33/월`로 교체. b3-resume-meeting.md Line 75 참조 |

---

## 비가역 갭 (PASS 지장 없음, 문서화 충분)

- WTP 실측: GEO 툴 B2B 마케터 실제 구매 의향 (Line 224) — 1차 조사 필요, 명시됨
- B2B 트리거 이벤트 (Line 225) — 1차 조사 필요, 명시됨
- 실제 전환율: 비공개 데이터 (Line 226) — 명시됨
- Creator economy $250B 원출처: ET 스크랩 인용, Phase 2 재검증 명시 (Line 21) — 명시됨

---

## 최종 결론

**판정: FAIL**

이유: **NF-4b** — Line 207 핵심 요약 표의 테마 L 행에 `Otter $8`이 잔재. Round 17에서 지시한 NF-4 수정이 Line 268만 처리했고 Line 207을 누락함. 동일 문서 내 Line 182·250·268 모두 `$8.33/월`로 표기된 것과 불일치하며, b3 백업(Otter.ai 공식 가격 페이지 직접 확인)과도 불일치. §4-3 기준: 꼬리표가 0개일 때만 PASS — NF-4b가 남아 있는 한 PASS 불가.

**Round 19 재검증 진입 조건**:
1. NF-4b 수정 필수: Line 207 요약 표, 테마 L 행의 `Otter $8` → `Otter $8.33/월`

NF-2·NF-3: ✅ 완전 수정 확인. Round 19에서 재검증 불필요.
NF-4 (Line 268): ✅ 수정 확인. Round 19에서 재검증 불필요.
