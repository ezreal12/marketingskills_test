# Phase 1 Progress Log — Indie Opportunity Scan (2026-06-30)

> ⚠️ **사후 보강 기록**: CLAUDE.md 규칙 5는 이 수집 에이전트 실행 이후에 추가됐다. 본 파일은 오케스트레이터가 에이전트 완료 후 실제로 생성된 스크랩 파일 목록을 기반으로 사후 작성한 것임. raw 백업(scrapes/)은 에이전트가 실시간 append로 저장했으며 모두 검증됨.

---

## 수집 순서 및 상태

| 순번 | 대상/작업 | 상태 | backup 파일 | 날짜/시각 |
|---|---|---|---|---|
| 01 | Trending Startups — 초기 로드 (All 카테고리) | 완료 | scrapes/00-startups-initial.md | 2026-06-30 |
| 02 | Trending Startups — category filter 옵션 확인 | 완료 | scrapes/01-category-options.md | 2026-06-30 |
| 03 | Trending Startups — AI 카테고리, growth=all | 완료 | scrapes/02-ai-startups-prefilter.md | 2026-06-30 |
| 04 | Trending Startups — Growth filter 옵션 확인 | 완료 | scrapes/03-growth-options.md | 2026-06-30 |
| 05 | Trending Startups — AI + Exploding (30행) | 완료 | scrapes/11-startups-ai-exploding.md | 2026-06-30 |
| 06 | Trending Startups — Software + Exploding (30행) | 완료 | scrapes/12-startups-software.md | 2026-06-30 |
| 07 | Startup 상세: Browserbase (desc + Related + Trends) | 완료 | scrapes/13-startup-browserbase.md | 2026-06-30 |
| 08 | Startup 상세: Composio | **실패 (404)** | scrapes/13-startup-composio.md | 2026-06-30 |
| 09 | Startup 상세: FastGPT | 완료 | scrapes/13-startup-fastgpt.md | 2026-06-30 |
| 10 | Startup 상세: Tiphaus | 완료 | scrapes/13-startup-tiphaus.md | 2026-06-30 |
| 11 | Startup 상세: Kalodata | 완료 | scrapes/13-startup-kalodata.md | 2026-06-30 |
| 12 | Startup 상세: GrowthBook | 완료 | scrapes/13-startup-growthbook.md | 2026-06-30 |
| 13 | Startup 상세: AIApply | 완료 | scrapes/13-startup-aiapply.md | 2026-06-30 |
| 14 | Trends Database — 랜딩 (카테고리 목록) | 완료 | scrapes/20-db-landing.md | 2026-06-30 |
| 15 | Trends DB — Technology, Sort=Growth, non-brands (Type 옵션 확인) | 완료 | scrapes/21b-type-options.md, scrapes/21-db-technology.md | 2026-06-30 |
| 16 | Trends DB — Productivity, Sort=Growth, non-brands | 완료 | scrapes/22-db-productivity.md | 2026-06-30 |
| 17 | Trends DB — Marketing, Sort=Growth, non-brands | 완료 | scrapes/23-db-marketing.md | 2026-06-30 |
| 18 | Topic 상세: Generative Engine Optimization (GEO) | 완료 | scrapes/24-topic-geo.md | 2026-06-30 |
| 19 | Topic 상세: AI customer service | 완료 | scrapes/25-topic-ai-customer-service.md | 2026-06-30 |
| 20 | Topic 상세: AI Presentation Maker | 완료 | scrapes/26-topic-ai-presentation-maker.md | 2026-06-30 |
| 21 | Reports: 23 Jun 2026 (전문) | 완료 | scrapes/31-report-23-jun-2026.md | 2026-06-30 |
| 22 | Reports: 16 Jun 2026 (전문) | 완료 | scrapes/32-report-16-jun-2026.md | 2026-06-30 |
| 23 | Meta Trend: Everything is AI | 완료 | scrapes/41-meta-everything-is-ai.md | 2026-06-30 |
| 24 | Meta chip: AI calendar | 완료 | scrapes/41b-chip-ai-calendar.md | 2026-06-30 |
| 25 | Meta chip: AI Voice Recorder | 완료 | scrapes/41c-chip-ai-voice-recorder.md | 2026-06-30 |
| 26 | Meta Trend: AI Marketing Tools (전문) | 완료 | scrapes/42-meta-ai-marketing-tools.md | 2026-06-30 |
| 27 | Meta chip: AI note taking | 완료 | scrapes/42b-chip-ai-note-taking.md | 2026-06-30 |
| 28 | Meta chip: AI editor | 완료 | scrapes/42c-chip-ai-editor.md | 2026-06-30 |

---

## 접근 실패 항목 (규칙 1 연동)

- [ ] scrapes/13-startup-composio.md — Composio 스타트업 상세 페이지 — 404 ("This Page Does Not Exist"), 두 슬러그(`composio-d2byej`, `composio`) 모두 실패. 테이블 행 데이터(설명/성장/자금/인원)는 11-startups-ai-exploding.md에 포착됨. 규칙 2에 따라 browsermcp로 재시도 필요. — 2026-06-30

---

## 산출물

- `10-phase1-longlist.md`: 16개 테마, ~100개 후보, 모든 항목 설명 직접 열람 확인.
- 총 스크랩 파일: 30개 (위 표 참조, Composio 1건 404 포함).

---

## ET 결함 4 보강 (2026-06-30)

- [x] HR Trends DB 초기 로드 (Growth=all) — 완료 — backup: scrapes/51-db-hr-initial.md — 2026-06-30 09:29
- [x] HR Trends DB — Growth=Exploding 필터 적용 후 — 완료 — backup: scrapes/51-db-hr.md — 2026-06-30 09:31
- [x] Cybersecurity Trends DB 초기 로드 (Growth=all) — 완료 — backup: scrapes/52-db-cybersecurity-initial.md — 2026-06-30 09:31
- [x] Cybersecurity Trends DB — Growth=Exploding 필터 후 — 완료 — backup: scrapes/52-db-cybersecurity.md — 2026-06-30 09:32

---

## Round 2 FAIL 보강 작업 (2026-06-30)

- [x] R1: WebSearch — 시장 규모 테이블 Themes A/F/Q/R 출처 URL 추가 — 완료 — 11-phase1-market-research.md 인라인 업데이트 — 2026-06-30
- [x] R2+R3: Sub-agent B4 (general-purpose) — Tavily/GrowthBook/Infisical/Projectdiscovery/AI career coach/AI interview practice 경쟁사 가격·트랙션·반증 조사 — 완료 — backup: market-research/b4-high-fit-candidates.md + market-research/progress-b4.md — 2026-06-30
- [x] 11-phase1-market-research.md 섹션 2 업데이트 — B4 결과 통합 (6개 후보 표) — 완료 — 2026-06-30
- [x] 갭 명시 섹션 확장 — Phase 2 후보 명시, 비가역 갭, 필터 갭 문서화 — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 2 FAIL 로그 + R1/R2/R3 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 4 FAIL 보강 작업 (2026-06-30)

- [x] Sub-agent B5 (general-purpose) — Hosthub/Tiphaus/Topmate/Kea AI/Spellbook AI/AI customer service/Briefly AI 시장규모·경쟁사·반증 조사 — 완료 — backup: market-research/b5-group1.md + market-research/progress-b5.md — 2026-06-30
- [x] Sub-agent B6 (general-purpose) — appwrite/OpenReplay/Relevance AI/LoRA tooling/Deepfake detection/Crisp.chat 조사 — 완료 — backup: market-research/b6-group2.md + market-research/progress-b6.md — 2026-06-30
- [x] Sub-agent B7 (general-purpose) — AI calendar/AI note taking/VanceAI/AIApply/Tripo AI/Gretel AI + F-7a/F-7b/F-9a 타겟 픽스 — 완료 — backup: market-research/b7-group3-plus-fixes.md + market-research/progress-b7.md — 2026-06-30
- [x] F-7a 픽스: Otterly ARR ~$770K; Profound $6.8M ARR + $35M Series B → 11-phase1-market-research.md GEO 섹션 인라인 추가 — 완료 — 2026-06-30
- [x] F-7b 픽스: Fastmoss 3.8M users; Shoplus 800K users → 11-phase1-market-research.md TikTok 섹션 인라인 추가 — 완료 — 2026-06-30
- [x] F-6a 픽스: appwrite·OpenReplay·Briefly AI·Crisp.chat 시장 규모 B5/B6로 커버 — 완료 — 2026-06-30
- [x] F-9a 픽스: GlobeNewswire 2026-04-27 URL → b4-high-fit-candidates.md AI coaching 수치 업데이트 — 완료 — 2026-06-30
- [x] F-8a 통합: 11-phase1-market-research.md "나머지 High-fit 후보 조사 (B5·B6·B7)" 섹션 추가 (19개 후보 요약 표, 시장규모 URL·경쟁사 가격·반증·판단 포함) — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 4 FAIL 로그 + 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 5 FAIL 보강 작업 (2026-06-30)

- [x] verification/round5-result.md — Round 5 검증 에이전트 결과 파일 저장 — 완료 — 2026-06-30
- [x] Sub-agent B8 (general-purpose) — R5-1~R5-5 (AI Admin Assist/Browserbase/FastGPT/Composio/pSEO) 시장규모·경쟁사·반증 조사 — 완료 — backup: market-research/b8-r5-critical.md + market-research/progress-b8.md — 2026-06-30
- [x] Sub-agent B9 (general-purpose) — R5-6~R5-9 (Zeffy/Relevance AI/Kea AI 출처 교체/Tonic AI) 조사 — 완료 — backup: market-research/b9-r5-minor.md + market-research/progress-b9.md — 2026-06-30
- [x] 11-phase1-market-research.md — "Round 5 결함 해소 보강 (B8·B9)" 섹션 추가 (9개 항목 요약 표) — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 5 FAIL 로그 + 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 6 FAIL 보강 작업 (2026-06-30)

- [x] verification/round6-result.md — Round 6 검증 에이전트 결과 파일 저장 — 완료 — 2026-06-30
- [x] R6-3: 11-phase1-market-research.md B5 Kea AI 행 — 자사 블로그 "$10B→$49B" 교체 → Market.us $915.3M→$12.0B + GVR, 판정 ⚠️ 통일 — 완료 — 2026-06-30
- [x] R6-1: WebSearch 비영리 SW 시장 규모 → Mordor/R&M $4.59B(2025) + GGI $4.74B 확보, Zeffy B9 행 업데이트 — 완료 — 2026-06-30
- [x] R6-2: WebSearch 라이브 챗 SW 시장 규모 → Mordor $1.21B(협의)/Fortune BI $6.96B(광의, 2025) 확보, Crisp.chat B6 행 업데이트 — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 6 FAIL 로그 + 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 7 FAIL 보강 작업 (2026-06-30)

- [x] verification/round7-result.md — Round 7 검증 결과 저장 — 완료 — 2026-06-30
- [x] R7-1: AEO WebSearch — 시장 규모(SEO SW $84.94B 상위 시장, AEO 전용 독립 수치 없음 기록), 경쟁사 가격(RankMath $59/년, Yoast €118/년, Schema App 비공개, AEO Engine 무료), 반증(Google 무료 도구·Yoast/RankMath 무료 플러그인) — 완료 — 2026-06-30
- [x] 11-phase1-market-research.md — "Round 7 결함 해소 (R7-1 AEO)" 섹션 추가 — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 7 FAIL 로그 + 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 12 FAIL 보강 작업 (2026-06-30)

- [x] verification/round12-result.md — Round 12 검증 결과 저장 — 완료 — 2026-06-30
- [x] D12-1: WebSearch Tavily Nebius $275M → Bloomberg URL 확인 + 11-phase1-market-research.md line 215 + b4 Tavily 표 셀 업데이트 — 완료 — 2026-06-30
- [x] D12-2: WebSearch GrowthBook $22.6M Series A → Signalbase URL 확인 + 11-phase1-market-research.md line 216 + b4 GrowthBook 표 셀 업데이트 — 완료 — 2026-06-30
- [x] D12-3: WebSearch Infisical $16M Series A → Infisical 공식 블로그 URL 확인 + 11-phase1-market-research.md line 217 + b4 Infisical 표 셀 업데이트 — 완료 — 2026-06-30
- [x] D12-4: WebSearch ProjectDiscovery $25M Series A → TechCrunch URL 확인 + 11-phase1-market-research.md line 218 + b4 ProjectDiscovery 표 셀 업데이트 — 완료 — 2026-06-30
- [x] D12-5: WebSearch Stan Store $35M ARR → Sacra URL 확인 + 11-phase1-market-research.md line 246 + b5-group1.md Stan Store 행 업데이트 — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 12 FAIL 로그 + 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 13 FAIL 보강 작업 (2026-06-30)

- [x] verification/round13-result.md — Round 13 검증 결과 저장 — 완료 (에이전트 a46ef0a50a6a1d961) — 2026-06-30
- [x] D13-1: Profound ARR $6.8M — GetLatka URL 추가 + ⚠️ 제거 — 11-phase1-market-research.md line 45 — 완료 — 2026-06-30
- [x] D13-2: Profound 유니콘 달성 — Series C $96M + Sacra URL 추가 + ⚠️ 제거 — 11-phase1-market-research.md line 45 — 완료 — 2026-06-30
- [x] D13-3: Shoplus 가격 $45.30~$91.50→$49~$99 수정 + shoplus.net/pricing URL — 11-phase1-market-research.md line 73 — 완료 — 2026-06-30
- [x] D13-4a: Hostaway $199/월→$20~40/listing/월 + Staystra URL — line 244 — 완료 — 2026-06-30
- [x] D13-4b: Linktree $27→$24/월 + Influencers.club URL; Kajabi $149+→$55~$319/월 + Kajabi 공식 URL — line 246 — 완료 — 2026-06-30
- [x] D13-4c: Intercom $29/석→Fin $39~139/월+$0.99/resolution + fin.ai URL — line 249 — 완료 — 2026-06-30
- [x] D13-4d: Kickresume $19→$10/월(연간) + CheckThat.ai URL — line 270 — 완료 — 2026-06-30
- [x] D13-4e: Tripo AI $15~80/월→무료/Pro $19.90/월 + Sloyd URL — line 271 — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 13 FAIL 로그 + 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 14 FAIL 보강 작업 (2026-06-30)

- [x] verification/round14-result.md — Round 14 검증 결과 저장 (에이전트 a0f57d8f1423dbf35) — 완료 — 2026-06-30
- [x] P1: Presto $299→기업맞춤견적 (lines 247,297), Lodgify $79→$16~59+URL (244), Meshy URL (271), Google제로클릭 URL (308) — 완료 — 2026-06-30
- [x] P2: MS Copilot/Motion/Notion AI/GWorkspace URL (285), Browserless/Apify/Steel URL (286), Zapier/Composio URL (288), Givebutter/Aplos URL+가격수정 (295), MOSTLY AI URL (298) — 완료 — 2026-06-30
- [x] P3: Kalodata $45.90~83.20+URL (71), Beds24 URL (244), Otterly URL (43), Yoodli/FinalRound URL (220), Kickfin/Toast URL (245), Otter/Fireflies URL (250) — 완료 — 2026-06-30
- [x] P4: ElevenLabs/OpenAI TTS/Murf URL (97-99), Gamma/Beautiful.ai/Tome URL (126-128), Rezi/Resume.io 직접확인→URL (155-156), AI note taking Otter/Fireflies/Fathom URL (268), Rezi URL (270) — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 14 FAIL 로그 + 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 15 FAIL 보강 작업 (2026-06-30)

- [x] verification/round15-result.md — Round 15 검증 결과 저장 (에이전트 a286810f4e46f3450) — 완료 — 2026-06-30
- [x] F-15-1: Kalodata 가격 $45.90~$83.20→$49.99~$349.99/월 + simptok.com URL (※kalodata.com HTTP 403 대체) — 11-phase1-market-research.md line 71 — 완료 — 2026-06-30
- [x] F-15-2: Fastmoss URL fastmoss.com/pricing→simptok.com + ※JS 실패 메모 — 11-phase1-market-research.md line 72 — 완료 — 2026-06-30
- [x] F-15-3: "월 15개 신규 플랫폼 출시" → ⚠️ 출처 미확인 추가 — 11-phase1-market-research.md line 219 — 완료 — 2026-06-30
- [x] F-15-4: Cognitive Market Research, Intel Market Research → 날짜 미상 추가 — 11-phase1-market-research.md lines 257, 260 — 완료 — 2026-06-30
- [x] F-15-5: Notion AI $10/월→$20/user/월 + eesel.ai URL + ※$10 구 add-on 2025-05 폐지 메모 — 11-phase1-market-research.md line 268 — 완료 — 2026-06-30
- [x] F-15-6: Kickresume URL checkthat.ai/brands/aiapply→kickresume.com/en/pricing/ — 11-phase1-market-research.md line 270 — 완료 — 2026-06-30
- [x] F-15-7: Relevance AI "독립 $규모 미확인"→$7.63B~$7.84B + Grand View/MarketsandMarkets URL — 11-phase1-market-research.md line 258 — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 15 FAIL 로그 + 보강 완료 기록 (D-15) — 완료 — 2026-06-30

---

## Round 16 FAIL 보강 작업 (2026-06-30)

- [x] verification/round16-result.md — Round 16 검증 결과 저장 (에이전트 adb1bc9e9f4335760) — 완료 — 2026-06-30
- [x] NF-1: Projectdiscovery TechCrunch 2023-08-17 인용 → `오래됨 34개월` 태그 + 웹검색 후속 투자 확인(없음) + ※메모 추가 — 11-phase1-market-research.md line 218 — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 16 FAIL 로그 + D-16 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 17 FAIL 보강 작업 (2026-06-30)

- [x] verification/round17-result.md — Round 17 검증 결과 저장 (에이전트 a19fcd32e6634cb58) — 완료 — 2026-06-30
- [x] NF-2: Semrush One 가격 $199~$399→$199~$549/월 (Starter $199, Pro+ $299, Advanced $549) — 11-phase1-market-research.md line 44 — 완료 — 2026-06-30
- [x] NF-3: Profound Series C Sacra 인용 연도 2025→2026 — 11-phase1-market-research.md line 45 — 완료 — 2026-06-30
- [x] NF-4: Otter $8/월→$8.33/월 (replace_all, 2곳) — 11-phase1-market-research.md lines 182·268 — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 17 FAIL 로그 + D-17 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 18 FAIL 보강 작업 (2026-06-30)

- [x] verification/round18-result.md — Round 18 검증 결과 저장 (에이전트 ad8434fdaebd6b623) — 완료 — 2026-06-30
- [x] NF-4b: Line 207 테마 L 요약 표 `Otter $8` → `Otter $8.33/월` — 11-phase1-market-research.md line 207 — 완료 — 2026-06-30
- [x] grep 전수 확인: `Otter $8` 잔재 없음 ✅ — 완료 — 2026-06-30
- [x] 00-synthesis.md — Round 18 FAIL 로그 + D-18 보강 완료 기록 — 완료 — 2026-06-30

---

## Round 19 PASS (2026-06-30)

- [x] verification/round19-result.md — Round 19 검증 결과 저장 (에이전트 ad627db093de58d8c) — PASS 판정 — 2026-06-30
- [x] NF-4b 수정 확인: Line 207 `Otter $8.33/월`, 전체 4곳 통일 ✅
- [x] §4-2 전 항목 통과, 꼬리표 0개 ✅
- [x] 00-synthesis.md — Round 19 PASS 로그 + Phase 1 게이트 해제 기록 — 완료 — 2026-06-30

**Phase 1 COMPLETE. Phase 2 진입 대기.**

---

## ET 스킬 개선 계획 백업 (2026-07-01)

- [x] 전체 논의(브리핑·근거비판·넓이/깊이/기준 개선안·웹조사·출처) 단일 md 백업 — exploding-topics-skill-improvement-plan.md — 완료 — 2026-07-01
- [x] 개선안 17개 통합: 절차(넓이 1~7, 깊이 8~10) + 평가기준(11~17, 웹조사 발견)
- [x] 웹 조사 7각도(ET 방법론·SaaS검증·마이크로SaaS·Why-now·유행vs트렌드·기회점수·검색의도·시장규모 신뢰출처) 출처 날짜 표기 포함
- [ ] 스킬 리팩토링 실행 — 사용자 승인 대기 — (미착수)

---

## 딥 리서치 — ET 스킬 추가 개선점 탐색 (2026-07-01)

- [x] Agent 1 (ET Pro 고급 활용법+툴조합) — 완료 — 검색 21회 — backup: deep-research-raw/agent1-et-advanced-usage.md (312줄) — 2026-07-01
- [x] Agent 2 (JTBD+기회발굴프레임워크) — 완료 — 검색 19회 — backup: deep-research-raw/agent2-jtbd-frameworks.md (325줄) — 2026-07-01
- [x] Agent 3 (인디SaaS 방어성+타이밍+규제) — 완료 (2개 실행 병합) — 검색 32회+ — backup: deep-research-raw/agent3-moat-timing.md (628줄) — 2026-07-01
- [x] Agent 4 (유통채널+커뮤니티) — 완료 — 검색 17회 — backup: deep-research-raw/agent4-distribution.md (485줄) — 2026-07-01
- [x] Agent 5 (ET 허위신호+B2B발굴) — 완료 — 검색 20회 — backup: deep-research-raw/agent5-blind-spots.md (376줄) — 2026-07-01
- [x] 딥 리서치 종합 결과 (37개 추가 후보, 중복제거, 우선순위 포함) — deep-research-synthesis.md — 완료 — 2026-07-01
- [x] 사용자 검토 후 통합 항목 결정 — Playwright 전용 필터(API·유료툴·유료애드온 제거), 나머지 34개 통합 승인 — 2026-07-01

---

## ET 스킬 리팩토링 실행 (2026-07-01)

- [x] 백업 문서 v2 갱신 (Playwright 필터 + 최종 8섹션 구조) — exploding-topics-skill-improvement-plan.md 【v2】 섹션 — 완료 — 2026-07-01
- [x] SKILL.md v2.0.0 리팩토링 — methodology 8섹션 신설(발굴독트린/함정/신호해석/깊이사다리/가중점수표/리스크게이트/수요교차검증/핸드오프) + 기존 map 유지 — 완료 — 2026-07-01
- [x] references/opportunity-evaluation.md 신설 — 가중점수표·ODI·빈도×강도·검색의도·T점수·리스크게이트·방어성·수요사다리·신뢰출처·심화6 — 완료 — 2026-07-01
- [x] references/playwright-recipes.md 추가 — Recipe 0 전수스캔(snapshot 기반)·Recipe 0b 깊이사다리 클릭경로·규칙5 훅 — 완료 — 2026-07-01
- [x] 규칙 4 §4-2B 적대적 검증 Round 1 — **FAIL** (D1~D3 차단 + D4~D5) — verification/skill-refactor-round1.md — 2026-07-01
  - D1: playwright-recipes Recipe 11 "API Pricing" 삭제 — 완료
  - D2: Recipe 7 "TikTok Insights ADD-ON 탭" 단계 제거 + 페이월 경고로 강등 — 완료
  - D3: opportunity-evaluation SUBTRACT "−10~−20" → `⚠️ ASSUMPTION` 태그 + 미출처 명시 — 완료
  - D4: pro-data-fields / pro-buttons-and-filters API 섹션에 "⛔ OUT OF SCOPE" 표시 — 완료
  - D5: opportunity-evaluation T밴드 `T 8–12 = borderline(≈45%)` 구간 추가 — 완료
- [x] 규칙 4 §4-2B 적대적 검증 Round 2 — **FAIL** (D1~D5 해소 확인 + 신규 N1 차단 + O1·O2 권고) — verification/skill-refactor-round2.md — 2026-07-01
  - N1: TikTok Insights 유료 애드온이 pro-buttons-and-filters/pro-data-fields에 조작가능 기능으로 잔존 → 양쪽에 "⛔ OUT OF SCOPE" 표시 — 완료
  - O1: dark-funnel 72% "(Gartner)" 오귀속 → "directional figure, 비1차출처" 정정 + Gartner 61% rep-free 별도 표기 (opportunity-evaluation + SKILL) — 완료
  - O2: 5 vs 6 지표 불일치 → SKILL §3에 Forecast=6번째 별도 지표(Growing/Stationary/Declining) 명확화 — 완료
- [x] 규칙 4 §4-2B 적대적 검증 Round 3 — **FAIL** (D1~D5·N1·O1·O2 8건 해소 확인 + 신규 N2 차단) — verification/skill-refactor-round3.md — 2026-07-01
  - N2: T-Score "가중합" 축약이 밴드(곱/나눗셈 공식 유래)와 수학적 양립불가 + 7가중치 중 6개 공란 → 원 근거(agent3:418-433)의 실제 공식 `T=(MRS×DI)÷CAC변동성` + 7신호 가중치(15/15/15/20/15/10/10)·1~10 채점앵커 충실 복원. DI/CAC 스케일은 원문 미제공 → 창작 없이 `⚠️ source gap` 명시 + MRS 1~10 데스크 프록시(≥7 강함/4~7 경계/<4 약함) 제시. 밴드 성공률(70%fail/45%/78%/52%) 전사 — 완료
  - 관찰: Recipe 0b Stage 1에 Forecast=Declining kill 추가 — 완료
- [x] 규칙 4 §4-2B 적대적 검증 Round 4 — **PASS ✅ (꼬리표 0개)** — 9건(D1~D5·N1·O1·O2·N2) 전부 해소 확인, §4-2B 8항목 달성, 신규 차단 결함 없음 — verification/skill-refactor-round4.md — 2026-07-01
- [x] 커밋 — 완료 — 2026-07-01

**ET 스킬 리팩토링 COMPLETE. Round 4 PASS 게이트 통과.**
