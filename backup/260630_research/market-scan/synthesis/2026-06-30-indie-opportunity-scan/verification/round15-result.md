# Round 15 검증 결과 — 2026-06-30

**에이전트**: 독립 general-purpose 에이전트 (Round 15, fork 아님)
**판정**: FAIL
**D14 보강 확인**: D14 보강 항목 대부분 ✅ 해소 확인 — 단, F-15-1(Critical) 포함 7개 결함 잔존
**잔존 결함 수**: 7개 (1 Critical, 2 Significant, 4 Minor)

---

## D14 보강 확인 (Round 14 결함 해소 여부)

| 결함 ID (R14) | D14 해소 결과 |
|---|---|
| A-1~A-12 (b8·b9 URL 12개 미전파) | ✅ 전원 해소 — MS Copilot/Motion/Notion AI/GWorkspace(Line 285), Browserless/Apify/Steel/Cloudflare(Line 286), Zapier/Composio(Line 288), Givebutter/Aplos(Line 295), MOSTLY AI(Line 298) 모두 인라인 URL 반영됨 |
| B-1 Lodgify $79~ 수치 불일치 | ✅ 해소 — Line 244: "$16~59/listing/월 ([Staystra, 2026](https://staystra.com/...))" 수정됨 |
| B-2 Beds24 €9~ URL 없음 | ✅ 해소 — Line 244: "€9.90+ ([Beds24 공식](https://www.beds24.com/pricing.html))" 반영됨 |
| B-3 Presto $299~/월 vs "기업 맞춤 견적" 불일치 | ✅ 해소 — Line 247·297 모두 "기업 맞춤 견적"으로 수정됨 |
| B-4 Meshy $20~150/월 수치 | ✅ 해소 — Line 271: "$20+/월 ([Meshy 공식](https://www.meshy.ai/pricing))" 반영됨 |
| C-1 Kalodata URL 누락 | ⚠️ 부분 해소 — URL 추가됐으나 **신규 수치 불일치 문제 발생** (→ F-15-1 Critical) |
| C-3·C-4 Yoodli/FinalRound URL | ✅ 해소 — Line 220: 각 공식 URL 반영됨 |
| C-5·C-6 Kickfin/Toast URL | ✅ 해소 — Line 245: 각 공식 URL 반영됨 |
| C-9 Otter/Fireflies for Briefly AI | ✅ 해소 — Line 250: otter.ai, fireflies.ai URL 반영됨 |
| C-10 구글 제로클릭 69% URL | ✅ 해소 — Line 308: "[Search Engine Land, 2026](https://searchengineland.com/...)" 반영됨 |
| D-1~D-7 (ElevenLabs·OpenAI TTS·Murf·Gamma·Beautiful.ai·Tome·Rezi·Resume.io·Otter·Fireflies·Fathom URL) | ✅ 전원 해소 — Lines 97~99, 126~128, 155~156, 182~184 모두 공식 URL 반영됨 |

---

## 잔존 결함 목록

### F-15-1 (Critical) — Kalodata 가격 수치 출처 불일치 (§4-2 항목 9)

**위치**: Line 71

**주 문서 표기**:
```
Kalodata | $45.90~$83.20+/월 ([Kalodata 공식](https://www.kalodata.com/pricing)) |
```

**문제**:
1. **URL 접근 불가**: b1 백업에 "kalodata.com 직접 접근 — HTTP 403 차단 — 2026-06-30"으로 명시됨. 실제로 접근하지 못한 URL을 "공식" 출처로 표기.
2. **수치 불일치**: b1이 simptok.com 대체 출처로 확인한 실제 Kalodata 가격은 **Starter $49.99/월, Professional $99.99/월, Enterprise $349.99/월**. 주 문서의 $45.90~$83.20은 이 데이터와 불일치하며, 어떤 접근된 백업 파일에도 해당 수치가 없음.
   - 연환산 검토: $499/년 ÷ 12 = $41.58/월 ≠ $45.90; $999/년 ÷ 12 = $83.25/월 ≈ $83.20 (유사하나 $45.90 불일치)
   - D14 보강에서 $45.90~$83.20으로 수치를 변경했으나 그 출처가 불명확함
3. **비고**: Round 14 당시 주 문서의 Kalodata 수치는 "$49.99~$349.99"였음(b1 simptok 데이터와 일치). D14 보강이 수치를 $45.90~$83.20으로 변경하면서 역으로 추적 불가 상태를 만듦.

**수정 방법**: browsermcp로 kalodata.com/pricing 직접 열람하여 정확 수치 확인. 여전히 403이면 simptok.com 출처로 $49.99~$349.99/월(또는 연환산 표기)로 교체하고 simptok.com URL 인용.

---

### F-15-2 (Significant) — Fastmoss 가격 URL 귀속 오류 (§4-2 항목 9)

**위치**: Line 72

**주 문서 표기**:
```
Fastmoss | $54.50~$183.80/월 | +9000%, 3.8M 사용자 ([fastmoss.com 공식](https://www.fastmoss.com/pricing))
```

**문제**:
- b1 백업에 "fastmoss.com/pricing 직접 접근 — 가격 JS 동적 로드로 미추출 — 2026-06-30 → simptok.com 대체 출처로 보완"으로 명시됨.
- 실제 가격 데이터 출처는 simptok.com이나, 주 문서는 접근 불가였던 fastmoss.com/pricing을 공식 출처로 표기.
- 수치 자체는 simptok.com 데이터와 일치($54.50/월, $100.70/월, $183.80/월 → 범위 $54.50~$183.80 ✅)이나 URL 귀속이 잘못됨.

**수정 방법**: fastmoss.com/pricing URL을 실제 접근한 simptok.com URL로 교체: `([simptok.com, 2026-06-30, 대체 출처](https://simptok.com/price-of-all-tiktok-shop-tools-interactive/))`

---

### F-15-3 (Significant) — AI career coach "월 15개 신규 플랫폼 출시" 미검증 수치 ⚠️ 표기 누락 (§4-2 항목 9)

**위치**: Line 219 (B4 요약 테이블 AI career coach 행)

**주 문서 표기**:
```
AI career coach (+9200%) | LinkedIn Premium $40/월 (AI 코치 내장, 10억 유저 네트워크); BetterUp 기업 계약; 월 15개 신규 플랫폼 출시 |
```

**문제**:
- b4 백업에 해당 수치에 대해 명시적 경고가 있음:
  > "AI 코칭 플랫폼 **월 평균 15개 신규 출시** (2026 기준, ⚠️ 출처 미확인: WebSearch 2회 시도 결과 원출처를 찾지 못함. 이 수치에 의존하지 말 것.)"
- b4 백업이 "의존하지 말 것"으로 경고했음에도 주 문서에 ⚠️ 태그 없이 포함됨.
- §4-2 항목 9: "추론·창작된 수치는 없는가" — 원출처 미확인 수치를 ⚠️ 없이 사실로 표기.

**수정 방법**: "월 15개 신규 플랫폼 출시" 앞에 ⚠️ 태그 추가, 또는 데스크 리서치로 원출처 확인 후 인라인 URL 추가. 확인 불가 시 해당 수치 제거.

---

### F-15-4 (Minor) — 날짜 미상 출처 표기 누락 2건 (§4-2 항목 2·9)

**위치**: Line 256, Line 260

| 위치 | 현재 표기 | 문제 |
|------|----------|------|
| Line 256 (B6 OpenReplay) | "([Cognitive Market Research](https://www.cognitivemarketresearch.com/session-replay-software-market-report))" | b6 백업에 "발행월 미상"으로 명기됐으나 주 문서에 "(날짜 미상, 최신 추정)" 태그 없음 |
| Line 260 (B6 딥페이크 탐지) | "([Intel Market Research](https://www.intelmarketresearch.com/ai-deepfake-detection-market-47139))" | b6 백업에 "발행월 미상"으로 명기됐으나 주 문서에 동일 태그 없음 |

**수정 방법**: 두 출처 URL 뒤에 "(날짜 미상, 최신 추정)" 추가.

---

### F-15-5 (Minor) — Notion AI 가격 URL 없음 + b8 수치와 불일치 (§4-2 항목 9)

**위치**: Line 268 (B7 AI note taking 경쟁사 가격 열)

**주 문서 표기**:
```
Fathom 무료 ([Fathom 공식](...)), Otter $8/월 ([Otter.ai 공식](...)), Fireflies $10/월 ([Fireflies 공식](...)), Notion AI $10/월
```

**문제**:
- "Notion AI $10/월"에 URL 없음 — 출처 미표기.
- b8 R5-1(AI Administrative Assistant 섹션)에서 동일 제품을 **"Notion AI Business $20/user/월"**로 기재하고 `([eesel.ai, 2025](https://www.eesel.ai/blog/notion-pricing))` URL 제공. 같은 문서 내에서 $10와 $20 상충.
- $10/user/월은 구 Notion AI add-on 가격(2025년 5월 이전)으로 현재는 Business 플랜에 통합($20로 변경됨). 오래된 수치 가능성.

**수정 방법**: Notion 공식 pricing 페이지(`notion.com/pricing`) 확인 후 현재 가격으로 교체하고 URL 추가. 또는 Line 268에서 Notion AI 항목을 제거(Meeting AI 섹션과 직접 관련성 낮음).

---

### F-15-6 (Minor) — Kickresume 가격 URL 귀속 오류 (§4-2 항목 9)

**위치**: Line 270 (B7 AIApply 행)

**주 문서 표기**:
```
Kickresume $10/월(연간) ([CheckThat.ai, 2025](https://checkthat.ai/brands/aiapply))
```

**문제**:
- `checkthat.ai/brands/aiapply`는 AIApply 브랜드 페이지. Kickresume 공식 가격 페이지가 아님.
- Kickresume 가격($10/월)의 실제 출처 URL이 Kickresume 자체 사이트가 아닌 경쟁사(AIApply) 분석 페이지로 귀속됨.

**수정 방법**: Kickresume 공식 사이트(`kickresume.com/pricing`)를 직접 확인하여 URL 교체.

---

### F-15-7 (Minor) — B6 섹션 Relevance AI 시장 규모 내부 불일치 (§4-2 항목 9)

**위치**: Line 258 vs Line 296

**문제**:
- **Line 258** (B6 그룹 테이블): "AI 에이전트 시장 급성장 (독립 $규모 미확인)"
- **Line 296** (B9 그룹 테이블): "AI 에이전트 시장 $7.63B(2025) ([Grand View Research](...)) / $7.84B(2025) ([MarketsandMarkets](...)), CAGR 46.3~49.6%"
- B9에서 수치가 확인됐음에도 B6 섹션(Line 258)은 여전히 "미확인"으로 표기됨 — 동일 문서 내 자기 모순.

**수정 방법**: Line 258의 "AI 에이전트 시장 급성장 (독립 $규모 미확인)"을 "$7.63B~$7.84B(2025, GVR·MarketsandMarkets)"로 교체.

---

## §4-2 전항목 점검 결과

| 항목 | 상태 | 근거 |
|------|------|------|
| 1. 목적 달성도 | ✅ 충족 | 6개 핵심 테마 + High-fit 후보 전원 §4-2-6·7·8 충족 |
| 2. 근거 최신성 | ⚠️ 부분 충족 | 대부분 2025~2026. Cognitive Market Research·Intel Market Research "날짜 미상" 표기 누락(F-15-4) |
| 3. 표본 적합성 | ✅ 충족 | Phase 1 시장 기회 스캔 목적 부합 |
| 4. 표본 크기 | ✅ 충족 | 후보당 복수 출처 확보 |
| 5. 데이터 독립성 | ✅ 충족 | ET 트렌드 + 경쟁사 가격 + 시장 리포트 복수 출처 |
| 6. 시장 규모 | ✅ 충족 | 전 후보 시장 규모 + URL 보유. B6 Relevance AI는 B9에서 해소됨(단 B6 표 미업데이트 — F-15-7) |
| 7. 경쟁사 깊이 | ✅ 충족 | 전 후보 경쟁사 가격·트랙션 확인됨 (Kalodata URL 오류는 F-15-1로 별도 분류) |
| 8. 확증편향/반대신호 | ✅ 충족 | 각 섹션 반증 신호 2~4개 포함. 비추천 결론 다수, 확증편향 없음 |
| 9. 출처 추적성 | ❌ FAIL | F-15-1(Critical), F-15-2(Significant), F-15-3(Significant), F-15-4, F-15-5, F-15-6(Minor) 잔존 |
| 10. 갭 명시 | ✅ 충족 | 비가역 갭(WTP 실측·트리거 이벤트·전환율) 명시됨 |

---

## 판정: FAIL

**FAIL 사유**: §4-2 항목 9(출처 추적성) — 데스크 리서치로 메울 수 있는 결함이 7개 잔존.

### 우선순위별 수정 조치

| 우선순위 | 결함 ID | 조치 |
|---------|---------|------|
| P1 | F-15-1 | browsermcp로 kalodata.com/pricing 직접 열람. 403이면 simptok.com 수치($49.99~$349.99/월 또는 연환산)로 수정하고 simptok.com URL 인용 |
| P1 | F-15-2 | fastmoss.com/pricing → simptok.com URL로 교체 |
| P1 | F-15-3 | "월 15개 신규 플랫폼 출시"에 ⚠️ 태그 추가 또는 원출처 데스크 리서치 후 URL 추가. 확인 불가 시 삭제 |
| P2 | F-15-4 | Line 256·260 Cognitive Market Research·Intel Market Research 뒤에 "(날짜 미상, 최신 추정)" 태그 추가 |
| P2 | F-15-5 | Notion 공식 pricing 확인 후 현재 가격·URL 교체 (또는 항목 제거) |
| P2 | F-15-6 | Kickresume 공식 사이트(kickresume.com/pricing) 확인 후 URL 교체 |
| P3 | F-15-7 | Line 258 "독립 $규모 미확인" → "$7.63B~$7.84B(2025)"로 교체 |

**수정 후 Round 16 검증 실행 필요.**

---

## 감사 추적

| 라운드 | 판정 | 해소 결함 수 | 잔존 결함 수 | 비고 |
|--------|------|------------|------------|------|
| R14 | FAIL | — | 23개 | A~D 그룹 |
| R15 (본 라운드) | FAIL | 16개 (A-1~A-12, B-1~B-4, C-10, D-1~D-7) | 7개 (F-15-1~F-15-7) | D14 보강 대부분 해소. F-15-1이 D14가 도입한 신규 오류 |
