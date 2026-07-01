# Round 13 검증 결과 — 2026-06-30

**에이전트**: 독립 general-purpose 에이전트 (Round 13, fork 아님)
**판정**: FAIL
**확인된 D12 보강**: D12-1 ✅ / D12-2 ✅ / D12-3 ✅ / D12-4 ✅ / D12-5 ✅ — 전원 수정 완료
**신규 결함 수**: 4개 (D13-1~D13-4, D13-4는 다수 세부 항목 포함)

---

## D12-1~D12-5 수정 확인

| 결함 ID | 위치 | 수정 상태 |
|---------|------|-----------|
| D12-1 (Tavily Nebius 인수 URL) | `11-phase1-market-research.md` B4 Tavily 행 | ✅ PASS — `([Bloomberg 2026-02-10](https://www.bloomberg.com/news/articles/2026-02-10/nebius-agrees-to-buy-ai-agent-search-company-tavily-for-275-million))` 추가됨 |
| D12-2 (GrowthBook Series A URL) | B4 GrowthBook 행 | ✅ PASS — `([Signalbase, 2025-06-17](https://www.trysignalbase.com/news/funding/growthbook-raises-226m-to-power-the-future-of-data-driven-feature-flagging-and-ab-testing))` 추가됨 |
| D12-3 (Infisical Series A URL) | B4 Infisical 행 | ✅ PASS — `([Infisical 공식, 2025-06](https://infisical.com/blog/series-a))` 추가됨 |
| D12-4 (Projectdiscovery Series A URL) | B4 Projectdiscovery 행 | ✅ PASS — `([TechCrunch, 2023-08-17](https://techcrunch.com/2023/08/17/projectdiscovery-raises-25m-to-launch-a-cloud-version-of-its-threat-scanning-platform/))` 추가됨 |
| D12-5 (Stan Store ARR URL) | B5 Topmate 행 | ✅ PASS — `([Sacra, 2025](https://sacra.com/c/stan/))` 추가됨 |

---

## 신규 결함 목록

---

### D13-1 (HIGH): Profound ARR `⚠️ 출처 미확인` — b7 확인 URL 미전파

**위치**: `11-phase1-market-research.md`, 테마 J 경쟁사 가격 표, Profound 행

**문제 구절**: `ARR $6.8M ⚠️ 출처 미확인`

**상세**:
- `b7-group3-plus-fixes.md` F-7a 섹션에 "ARR $6.8M (Latka 2025 기준)" 수치와 출처 URL이 명시됨: `[GetLatka, 2025](https://getlatka.com/companies/tryprofound)`
- b7 파일의 판정란에도 "출처 확인됨 — URL + 수치 보완 가능"이라고 명기돼 있음 — 보강 의무가 이미 인식됨
- 그럼에도 불구하고 `11-phase1-market-research.md`의 해당 칸은 여전히 `⚠️ 출처 미확인`으로 남아 있음
- 결함 유형: URL 미전파 (백업에 URL 있음, 합성에 미적용)
- 판정 영향: Profound가 $6.8M ARR를 가진 벤처로서 경쟁 심화 근거로 사용됨. 핵심 경쟁사 트랙션 수치에 ⚠️ 태그 잔존은 §4-2-9 위반.
- 해결: `ARR $6.8M` 뒤에 `([GetLatka, 2025](https://getlatka.com/companies/tryprofound))` 인라인 추가, ⚠️ 태그 제거

---

### D13-2 (HIGH): Profound `유니콘 달성 ⚠️ 미확인` — b7 확인 URL 미전파

**위치**: `11-phase1-market-research.md`, 테마 J Profound 행

**문제 구절**: `유니콘 달성 ⚠️ 미확인`

**상세**:
- `b7-group3-plus-fixes.md` F-7a 섹션에서 다음이 확인됨:
  - Series C $96M (2026.02, Lightspeed 리드)
  - $1B 밸류에이션 (유니콘 달성)
  - 출처: `[PR Newswire Series B, 2025.8](https://www.prnewswire.com/news-releases/profound-raises-35m-series-b-as-ai-search-becomes-the-next-platform-shift-302527764.html)`, `[Sacra, 2025](https://sacra.com/c/profound/)`
- b7 파일의 판정란: "출처 확인됨 — URL + 수치 보완 가능"
- 그럼에도 `11-phase1-market-research.md`에는 `유니콘 달성 ⚠️ 미확인` 잔존. 유니콘 달성은 비추천 근거가 아니라 트랙션 수준(경쟁 상대 규모) 판단에 쓰임
- 결함 유형: URL 미전파
- 해결: `유니콘 달성` 뒤에 `([Sacra, 2025](https://sacra.com/c/profound/))` 추가, ⚠️ 태그 제거 또는 갱신. Series C $96M (Lightspeed, 2026.02, $1B valuation) 내용 반영.

---

### D13-3 (MEDIUM-HIGH): Shoplus 가격 열 데이터 불일치 + 가격 URL 미전파

**위치**: `11-phase1-market-research.md`, 테마 G TikTok Shop 분석 툴, 경쟁사 가격 표 Shoplus 행

**문제 구절**: `| Shoplus | $45.30~$91.50/월 | **800K 사용자** ([shoplus.net/about-us 공식](https://www.shoplus.net/about-us)), $49~99/월 3단계 플랜 |`

**상세**:
- 가격 열에 `$45.30~$91.50/월` 기재, 같은 행 비고 칸에 `$49~99/월 3단계 플랜` 기재 — 동일 행 내 두 수치가 불일치
- `b7-group3-plus-fixes.md` F-7b 섹션에서 Shoplus 공식 가격을 직접 확인: Basic $49/월, Premium $69/월, Professional $99/월
  - 출처 URL: `[Shoplus 공식 가격, 2025](https://www.shoplus.net/pricing)` 및 `[SoftwareSuggest, 2026](https://www.softwaresuggest.com/shoplus)`
- 주 문서의 가격 열(`$45.30~$91.50/월`)은 b7 확인값(`$49~$99/월`)과 불일치하며, b7 확인 URL(shoplus.net/pricing)이 주 문서에 없음
- 현재 주 문서의 shoplus URL은 `shoplus.net/about-us` (800K 사용자 근거용)이고, 가격 확인 URL(shoplus.net/pricing)은 누락됨
- 결함 유형: 가격 데이터 불일치 + URL 미전파
- 해결:
  1. 가격 열을 `$49~$99/월`(3단계: Basic $49, Premium $69, Professional $99)로 수정
  2. 가격 출처 URL `([Shoplus 공식, 2025](https://www.shoplus.net/pricing))` 인라인 추가

---

### D13-4 (MEDIUM): B5~B9 요약표 경쟁사 가격 대량 URL 미전파

**위치**: `11-phase1-market-research.md`, §2 "나머지 High-fit 후보 조사" B5·B6·B7·B8·B9 그룹 요약표

**문제**:
B5~B9 섹션 헤더에 `> 백업: market-research/b5-group1.md` 등 백업 파일이 명시돼 있으나, 각 후보 행의 경쟁사 가격·트랙션 수치에 인라인 URL이 없다. §4-2 항목 9("모든 주장이 실제 출처(URL·인용문)로 추적 가능한가") 기준상 개별 수치 수준의 추적이 불가하다. b5~b9 백업에는 해당 URL이 모두 존재한다.

**확인된 세부 항목 (대표 사례, 전수 미열거)**:

| 행 | 문제 수치 | 백업 확인 URL | 불일치 여부 |
|----|---------|-------------|------------|
| B5 Hosthub - Hostaway | `$199/월` | b5: `$20-40/listing/month` ([staystra.com](https://staystra.com/best-str-channel-manager-2026-hostaway-guesty-lodgify-ownerrez-beds24/)) | ⚠️ 수치 불일치 + URL 없음 |
| B5 Topmate - Linktree | `무료~$27/월` | b5: `무료~$24/월` ([influencers.club](https://influencers.club/blog/state-of-the-link-in-bio-market/)) | ⚠️ 수치 불일치 + URL 없음 |
| B5 Topmate - Kajabi | `$149+/월` | b5: `$55-319/월` ([kajabi.com](https://www.kajabi.com/blog/kajabi-vs-stan-store)) | ⚠️ 수치 불일치 + URL 없음 |
| B5 AI customer service - Intercom | `$29/석` | b5: `$39-139/월 + $0.99/resolution` ([fin.ai](https://fin.ai/learn/ai-customer-service-agent-pricing-comparison)) | ⚠️ 수치 불일치 + URL 없음 |
| B5 Briefly AI - Otter | `$8/월` | b5: `$16.99/월 (월정산)` / `$8.33/월 (연간)` ([itsconvo.com](https://www.itsconvo.com/blog/otter-vs-fireflies-vs-fathom)) | 연간 요금만 URL 없음 |
| B7 AIApply - Kickresume | `$19/월` | b7: `$10/mo (연간)` | ⚠️ 수치 불일치 + URL 없음 |
| B7 Tripo AI 자체 | `$15~80/월` | b7: `무료 300 크레딧/월; Pro $19.90/mo` ([sloyd.ai](https://www.sloyd.ai/blog/3d-ai-price-comparison)) | ⚠️ 수치 불일치 + URL 없음 |
| B8 AI Admin - MS Copilot | `$21/user/월` | b8: URL 있음 ([microsoft.com](https://www.microsoft.com/en-us/microsoft-365-copilot/pricing-new)) | 수치 일치, URL 없음 |
| B8 Browserbase - Browserless | `$50/월` | b8: URL 있음 ([browserless.io](https://www.browserless.io/pricing)) | 수치 일치, URL 없음 |
| B8 Composio - Zapier | `$29.99/월` | b8: URL 있음 ([zapier.com](https://zapier.com/pricing)) | 수치 일치, URL 없음 |
| B8 pSEO - Letterdrop | `~$199/월` | b8: URL 있음 ([getapp.com](https://www.getapp.com/all-software/a/letterdrop/)) | 수치 일치, URL 없음 |
| B9 Zeffy - Givebutter | `플랫폼 수수료 0% (팁 활성화 시 완전 무료)` | b9: URL 있음 ([givebutter.com](https://givebutter.com/pricing)) | 수치 일치, URL 없음 |
| B9 Zeffy - Aplos | `$79/월→$129/월→$189/월` | b9: URL 있음 ([aplos.com](https://www.aplos.com/pricing)) | 수치 일치, URL 없음 |
| B9 Tonic AI - MOSTLY AI | `Team $1,860+/월` | b9: URL 있음 ([trustradius.com](https://www.trustradius.com/products/mostly-ai/pricing)) | 수치 일치, URL 없음 |

**수치 불일치 항목은 특히 심각**: 단순 URL 누락이 아니라 백업 확인값과 주 문서 값이 달라 어느 것이 맞는지 불분명. 이는 출처 추적성 외에 데이터 무결성 문제이기도 함.

---

## §4-2 전항목 점검 결과

| 항목 | 상태 | 비고 |
|------|------|------|
| 1. 목적 달성도 | ✅ 충족 | 100개+ 후보 처리, High/Very High 전원 §4-2-6·7·8 조사 완료 |
| 2. 근거 최신성 | ✅ 충족 | 전반적으로 2025-2026 데이터. "날짜 미상" 표기 적절히 사용됨. 단, ProjectDiscovery TechCrunch URL은 2023-08 (오래됨) — 비추천 판정이라 현재 상태에 영향 없음 |
| 3. 표본 적합성 | ✅ 충족 | Phase 1 시장 수요 스캔 목적에 부합 |
| 4. 표본 크기 | ✅ 충족 | 후보당 복수 경쟁사·반증 신호 확보 |
| 5. 데이터 독립성 | ✅ 충족 | ET 4개 레이어 교차 확인 |
| 6. 시장 규모 | ✅ 충족 | High/Very High 후보 전원 시장 규모+URL 보유 또는 "독립 수치 없음" 명기 |
| 7. 경쟁사 깊이 | ⚠️ 부분 충족 | D13-4: B5~B9 경쟁사 가격에 URL 미전파. 수치 불일치 다수 포함 |
| 8. 확증편향/반대신호 | ✅ 충족 | 각 섹션에 반증 신호 2-3개, Very High 후보들이 능동적 반증으로 하향됨 |
| 9. 출처 추적성 | ❌ FAIL | D13-1·D13-2: ⚠️ 출처 미확인 태그 잔존 (b7 확인 URL 미전파). D13-3: 가격 데이터 불일치. D13-4: URL 대량 미전파 |
| 10. 갭 명시 | ✅ 충족 | 비가역 갭(WTP 실측·트리거 이벤트·전환율) 명시 |

---

## 판정: FAIL

**FAIL 사유**: §4-2 항목 9(출처 추적성) 위반 — "데스크 리서치로 메울 수 있는데 안 메운 결함" 4개 확인.

- D13-1·D13-2: b7 백업에 출처 확인 URL이 존재함에도 주 문서에 `⚠️ 출처 미확인`/`⚠️ 미확인` 태그가 잔존. b7 파일 자체에 "출처 확인됨 — URL + 수치 보완 가능"이라 명기됐음에도 반영 미완료.
- D13-3: Shoplus 가격 데이터가 b7 확인값과 불일치하고 가격 URL이 없음.
- D13-4: B5~B9 요약표 전반에 걸쳐 백업 파일에 존재하는 URL이 주 문서에 전파되지 않음. 특히 수치까지 불일치한 사례 다수(Hostaway, Linktree, Kajabi, Intercom, Kickresume, Tripo AI 등).

---

## 권고 조치

| 결함 ID | 대상 파일·위치 | 수정 내용 |
|---------|---------------|-----------|
| D13-1 | `11-phase1-market-research.md`, 테마 J Profound 행 | `ARR $6.8M` 뒤 `([GetLatka, 2025](https://getlatka.com/companies/tryprofound))` 추가, `⚠️ 출처 미확인` 제거 |
| D13-2 | 동일 행 | `유니콘 달성` 뒤 `([Sacra, 2025](https://sacra.com/c/profound/))` 추가, `⚠️ 미확인` 제거. Series C $96M (Lightspeed, 2026.02, $1B valuation) 내용 반영 |
| D13-3 | 테마 G Shoplus 행 | 가격 열을 `$49~$99/월`로 수정, `([Shoplus 공식, 2025](https://www.shoplus.net/pricing))` 추가 |
| D13-4 | B5~B9 요약표 전반 | 각 경쟁사 가격에 b5~b9 백업 확인 URL 인라인 추가. 수치 불일치 항목(Hostaway, Linktree, Kajabi, Intercom, Kickresume, Tripo AI 등)은 백업 확인값으로 교체 후 URL 추가. 우선순위: 수치 불일치 항목 > URL만 없는 항목 |

**처리 우선순위**: D13-1, D13-2 (비교적 단순, 즉시 처리) → D13-3 → D13-4 (범위 큼, 백업 파일과 대조하며 체계적 처리 필요)
