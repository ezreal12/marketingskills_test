# Round 14 검증 결과 — 2026-06-30

**에이전트**: 독립 general-purpose 에이전트 (Round 14, fork 아님)
**판정**: FAIL
**D13 보강 확인**: D13-1 ✅ / D13-2 ✅ / D13-3 ✅ / D13-4 부분 ✅ (수치 불일치 주요 항목 수정) — 단, D13-4 "URL만 없는 항목" 12개 미해소 잔존
**신규·잔존 결함 수**: 23개 (수치 불일치 4개 포함)

---

## D13 보강 확인

| 결함 ID | 검증 결과 |
|---------|---------|
| D13-1: Profound ARR $6.8M URL 미전파 | ✅ 해소 — `ARR $6.8M ([GetLatka, 2025](https://getlatka.com/companies/tryprofound))` 확인됨 (Line 45) |
| D13-2: Profound Series C $96M / 유니콘 URL 미전파 | ✅ 해소 — `Series C $96M (Lightspeed, 2026.02) → 유니콘 $1B 밸류에이션 ([Sacra, 2025](...))` 확인됨 (Line 45) |
| D13-3: Shoplus 가격 데이터 불일치 + URL 없음 | ✅ 해소 — `$49~$99/월 ([Shoplus 공식 pricing](https://www.shoplus.net/pricing))` 확인됨 (Line 73) |
| D13-4 수치 불일치 항목 (Hostaway, Linktree, Kajabi, Intercom, Kickresume, Tripo AI) | ✅ 해소 — 각 수치 + URL 반영됨 (Lines 244, 246, 249, 270, 271) |
| D13-4 "URL만 없는 항목" 행 8~14 (b8/b9 대상) | ❌ 미해소 — MS Copilot, Browserless, Apify, Steel, Zapier, Composio, Givebutter, Aplos, MOSTLY AI 등 주 문서에 URL 미전파 |

---

## 결함 목록

### 그룹 A — D13-4에서 미해소된 URL 미전파 (b8·b9 출처 존재, 주 문서 미반영)

| # | 위치 (Line) | 문제 수치 | 백업 파일 내 URL | 판단 |
|---|-------------|---------|----------------|------|
| A-1 | 285 (AI Admin) | MS Copilot $21/user/월 | b8: https://www.microsoft.com/en-us/microsoft-365-copilot/pricing-new | URL 미전파 |
| A-2 | 285 | Motion Pro $19/월 | b8: https://get-alfred.ai/blog/motion-pricing | URL 미전파 |
| A-3 | 285 | Notion AI Business $20/user/월 | b8: https://www.eesel.ai/blog/notion-pricing | URL 미전파 |
| A-4 | 285 | Google Gemini for Workspace $14/user/월 | b8: https://www.eesel.ai/blog/gemini-workspace-pricing | URL 미전파 |
| A-5 | 286 (Browserbase) | Browserless Starter $50/월 | b8: https://www.browserless.io/pricing | URL 미전파 |
| A-6 | 286 | Apify Starter $29/월 | b8: https://apify.com/pricing | URL 미전파 |
| A-7 | 286 | Steel $29/월 | b8: https://steel.dev/ | URL 미전파 |
| A-8 | 288 (Composio) | Zapier Pro $29.99/월 | b8: https://zapier.com/pricing | URL 미전파 |
| A-9 | 288 | Composio 자체 $29/월(200K calls) | b8: https://checkthat.ai/brands/composio | URL 미전파 |
| A-10 | 294 (Zeffy) | Givebutter 무료(팁 모델) | b9: https://givebutter.com/pricing | URL 미전파 |
| A-11 | 294 | Aplos $79/월→Core $129/월→Advanced $189/월 | b9: https://www.aplos.com/pricing | URL 미전파 |
| A-12 | 298 (Tonic AI) | MOSTLY AI Free→Team $1,860+/월→Enterprise $3,100+/월 | b9: https://www.trustradius.com/products/mostly-ai/pricing | URL 미전파 |

---

### 그룹 B — 수치 불일치 + URL 누락 (데스크 리서치로 수정 가능)

| # | 위치 (Line) | 주 문서 수치 | 백업 확인 수치 | 비고 |
|---|-------------|------------|-------------|------|
| B-1 | 244 (Hosthub) | Lodgify $79~ | b5 (staystra.com): $16~$59/listing/월 | 수치 불일치 + URL 없음 |
| B-2 | 244 | Beds24 €9~ | b4~b9 어디에도 Beds24 가격 URL 없음 | 원본 URL 누락 |
| B-3 | 247, 297 (Kea AI) | Presto Automation $299~/월 | b5: "기업 맞춤 견적", b9: $299 미언급 | 수치 불일치 + URL 없음 — **가장 심각** |
| B-4 | 271 (Tripo AI) | Meshy $20~150/월 | b7 (sloyd.ai): $19/mo (200 크레딧) | 수치 불일치. Sloyd URL은 Tripo를 위해 이미 인용됐으나 Meshy 수치 다름 |

**B-3 상세**: b5 (Kea AI 섹션) Presto Automation 열은 "기업 맞춤 견적"으로 기재됨. 주 문서의 "$299~/월"은 b4~b9 어느 백업에도 출처 URL이 없고, b5 데이터와 직접 모순됨. 데스크 리서치로 Presto 공식 가격 확인 후 수정 필요.

---

### 그룹 C — URL 누락 (b5~b7 출처 있음 또는 원본 URL 전무)

| # | 위치 (Line) | 문제 수치 | 상태 |
|---|-------------|---------|------|
| C-1 | 43 (GEO 경쟁사) | Otterly.ai $29~$489/월 (가격) | GetLatka URL은 트랙션용. 가격 자체 URL 없음. b7 체크리스트에도 가격 URL 별도 없음 |
| C-2 | 71 (TikTok 경쟁사) | Kalodata $49.99~$349.99/월 | b4~b9 전체에서 Kalodata 가격 URL 없음 — 원본 URL 누락 |
| C-3 | 220 (AI interview) | Yoodli $8~20/월 | b4 체크리스트 [x] yoodli.ai/pricing 있으나 테이블 URL 미전파 |
| C-4 | 220 | Final Round AI $25~/월 | b4 체크리스트 [x] finalroundai.com/pricing 있으나 테이블 URL 미전파 |
| C-5 | 245 (Tiphaus) | Kickfin $8~/직원/월 | b5: kickfin.com URL 있음. 주 문서 URL 없음 |
| C-6 | 245 | Toast Tips Manager 무료(Toast POS 고객) | b5: pos.toasttab.com URL 있음. 주 문서 URL 없음 |
| C-7 | 247 | Kea AI $450/월 | b5: kea.ai URL 있음. 주 문서 URL 없음 |
| C-8 | 249, 261 | Tidio $29~79/월 | fin.ai URL은 Intercom용. Tidio 자체 인라인 URL 없음 |
| C-9 | 250 (Briefly AI) | Otter $8/월, Fireflies $10/월 | b5: itsconvo.com URL 있음. 주 문서 URL 없음 |
| C-10 | 308 (AEO) | 구글 제로클릭 69%(2024: 56%) | b4~b9 전체에서 URL 없음 — 원본 URL 누락 |

---

### 그룹 D — b1~b3 파일 미열람으로 검증 제한된 항목 (별도 플래그)

이번 라운드 검증 범위는 b4~b9이었음. 아래 항목은 주 문서에 인라인 URL이 없으며, 대응 백업(b2-tts-presentation.md, b3-resume-meeting.md)에 URL이 있을 수 있으나 이번 라운드에서 확인 불가. 모두 데스크 리서치로 URL 확인 가능.

| # | 위치 | 항목 |
|---|------|------|
| D-1 | 97 | ElevenLabs Free/$6/$22/$99/$299/월 가격 URL 없음 |
| D-2 | 98 | OpenAI TTS $15/백만 chars, $30/M(HD) URL 없음 |
| D-3 | 99 | Murf AI $19/$26/$75/월 URL 없음 |
| D-4 | 126 | Gamma Free/Plus $8/Pro $18/석/월 URL 없음 |
| D-5 | 128-129 | Beautiful.ai $12/$40, Tome $16/사용자/월 URL 없음 |
| D-6 | 155-157 | Rezi AI $29/월, Resume.io $29.95/4주 "직접 확인" — URL 없음 |
| D-7 | 182-184 | Otter.ai $8.33/월, Fireflies $10/월, Fathom Premium $16/월 "직접 확인" — URL 없음 |

---

## §4-2 전항목 점검 결과

| 항목 | 상태 | 비고 |
|------|------|------|
| 1. 목적 달성도 | ✅ 충족 | High/Very High 후보 전원 §4-2-6·7·8 데스크 조사 완료 |
| 2. 근거 최신성 | ✅ 충족 | 전반적으로 2025~2026 데이터. ProjectDiscovery [TechCrunch, 2023-08-17]은 3년 전 — 비추천 판정이므로 현재 판단에 영향 없음. 날짜 미상 표기 적절히 사용됨 |
| 3. 표본 적합성 | ✅ 충족 | Phase 1 시장 기회 스캔 목적에 부합 |
| 4. 표본 크기 | ✅ 충족 | 후보당 복수 경쟁사·반증 신호 확보. Phase 1 성격상 VOC ICP 인터뷰 요건과 별개 |
| 5. 데이터 독립성 | ✅ 충족 | ET 트렌드 + 경쟁사 가격 + 시장 리포트 교차 확인 |
| 6. 시장 규모 | ✅ 충족 | 전 후보 시장 규모+URL 보유 또는 "독립 수치 없음" 명기 |
| 7. 경쟁사 깊이 | ⚠️ 부분 충족 | 그룹 B-3: Presto $299~/월 — b5 "기업 맞춤 견적"과 모순, URL 없음. B-1: Lodgify $79~ vs b5 $16~$59 불일치 |
| 8. 확증편향/반대신호 | ✅ 충족 | 각 섹션 반증 신호 2~3개. Very High 후보들 능동 반증으로 ❌ 처리됨 |
| 9. 출처 추적성 | ❌ FAIL | 그룹 A(12개): D13-4 미해소 URL 미전파. 그룹 B(4개): 수치 불일치+URL 없음. 그룹 C(10개): URL 누락 |
| 10. 갭 명시 | ✅ 충족 | 비가역 갭(WTP 실측·트리거 이벤트·전환율) 명시됨 |

---

## 판정: FAIL

**FAIL 사유**: §4-2 항목 9(출처 추적성) — "데스크 리서치로 메울 수 있는데 안 메운 결함"이 다수 잔존.

**핵심 결함:**
1. **[최중요] B-3: Presto Automation $299~/월** — b5 백업 데이터("기업 맞춤 견적")와 직접 모순. 주 문서 어디에도 $299 근거 URL 없음. 데스크 리서치로 공식 가격 확인 후 수정 필요.
2. **[중요] A-1~A-12: b8·b9 URL 12개 미전파** — Round 13 D13-4 표에 명시된 "URL만 없는 항목" 8~14행이 그대로 잔존. b8·b9 백업에 URL이 명기되어 있음에도 주 문서에 미반영.
3. **[중요] B-1: Lodgify $79~ vs b5 $16~$59** — Staystra 2026 출처에서 $16~$59인데 주 문서는 $79~. 수치 불일치 + URL 없음.
4. **[중요] C-10: 구글 제로클릭 69%(2024: 56%)** — b4~b9 어느 파일에도 출처 URL 없음. AEO 섹션의 핵심 근거 수치.
5. **[중요] C-1: Kalodata $49.99~$349.99/월** — b4~b9 전체에서 URL 없음. 테마 G 카테고리 1위 경쟁사의 가격 데이터.

---

## 권고 조치 (우선순위 순)

| 우선순위 | 결함 | 조치 |
|---------|------|------|
| P1 | B-3 Presto $299~/월 | Presto Automation 공식 사이트에서 실제 가격 확인. b5 "기업 맞춤 견적"과 일치하면 주 문서를 "커스텀 견적"으로 수정 + URL 추가. $299 확인되면 출처 URL 추가 |
| P1 | B-1 Lodgify $79~ | b5의 staystra.com 수치($16~$59/listing/월)로 교체 후 `([Staystra, 2026](...))` URL 추가 |
| P1 | C-10 구글 제로클릭 69% | 해당 통계 출처(SparkToro, Semrush 등) 확인 후 인라인 URL 추가 |
| P2 | A-1~A-12 (b8·b9 URL 미전파 12개) | b8·b9 백업 파일에서 각 URL을 주 문서 해당 수치 뒤에 인라인 추가 (기계적 작업) |
| P2 | C-1 Kalodata 가격 URL | kalodata.com/pricing 또는 비교 사이트에서 가격 확인 후 URL 추가 |
| P3 | B-2 Beds24 €9~ | Beds24 공식 사이트에서 가격 확인 후 URL 추가 |
| P3 | B-4 Meshy $20~150/월 | b7 기준 $19/mo(200크레딧, sloyd.ai)로 수정 또는 현재 공식 사이트 가격 확인 후 URL 추가 |
| P3 | C-2~C-9 (b4~b7 URL 미전파 8개) | b4~b7 백업에서 각 URL 주 문서에 인라인 추가 |
| P4 | D-1~D-7 (b1~b3 미검증 항목) | b1~b3 백업 파일에 URL 있는지 확인 후 없으면 해당 공식 사이트에서 직접 확인하여 추가 |

**수정 후 Round 15 검증 실행 필요.**
