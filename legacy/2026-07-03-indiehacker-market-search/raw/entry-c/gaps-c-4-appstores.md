# Gaps/실패 체크리스트 — Entry C 하위 태스크: 앱스토어 리뷰마이닝

형식: `- [ ] URL/검색쿼리 — 조사 목적 — 실패 사유 — YYYY-MM-DD`

## Chrome Web Store

- [x] Page Assist - A Web UI for Local AI (jfgfiigpkhlkbnfnbobbkinehhfdhndo) — 1-3점 리뷰 10개 이상 확보 — 실패 사유: 전체 리뷰 235개(4.8점 평균)로 볼륨 자체가 작음. WebFetch 다국어(hl=en/de/fr/ja/es/zh-CN/pt-BR) 7개 언어로 조사했으나 명시적 1점 리뷰 2개(Sanjar Afaq, Vasily)만 확인. 최소 10개 기준 미달로 명시적 기록, Sider로 대체 — 2026-07-03
- [x] Playwright MCP 브라우저 세션 — Monica 리뷰 "낮은 평점순" 정렬 클릭 — 실패 사유: Playwright MCP 브라우저 인스턴스가 병렬 실행 중인 다른 서브에이전트(Reddit 조사, ET Stage0 스윕)와 공유되어, 탭이 반복적으로 재사용/네비게이션 당함(7회 이상 재시도 후 구조적 충돌로 판단). WebFetch/WebSearch로 완전 전환 — 2026-07-03

## Shopify App Store

- [x] apps.shopify.com/rep-ai — 슬러그 검증 필요했음 — WebSearch로 정확 슬러그(`rep-ai-sales-associate`) 확인되어 실패 아님, 참고 기록 — 2026-07-03
- [x] apps.shopify.com/rep-ai-sales-associate/reviews — 10개 이상 1~3점 리뷰 확보 목적 — 저평점 리뷰 절대량 부족: 전체 112개 중 1~3점 합계 4개뿐. 필터(`?ratings[]=1`)·페이지네이션 모두 시도했으나 물리적으로 4개 초과 확보 불가 — App 1 후보에서 제외, Chatty로 대체 — 2026-07-03
- [x] apps.shopify.com/gobot-1/reviews — App 2 후보 볼륨 확인 — 전체 20개 중 1~3점 합계 5개뿐. 10개 미달로 제외, SmartBot으로 전환 — 2026-07-03
- [x] apps.shopify.com/shopai-assistant/reviews — 후보 검토 — 전체 리뷰 3개뿐, 후보에서 제외 — 2026-07-03
- [x] apps.shopify.com/chatty/reviews?ratings%5B%5D=3 — Chatty 3점 리뷰 5건 원문 확보 시도 — 접근 실패: 필터 페이지에 3점 리뷰 개별 텍스트가 렌더링되지 않음(히스토그램 카운트만 표시). 1~2점 18건으로 최소 깊이 기준은 이미 충족했으나 3점대 원문은 미확인으로 남음 — 2026-07-03
- [x] SmartBot Clovermead 리뷰 정확 별점 확인 (taranker.com, shopify-spy.com, apps.shopify.com sort_by=oldest) — 목적: 프라이버시 우려 리뷰의 정확 별점 확인 — 재시도 실패: taranker.com 403 Forbidden, shopify-spy.com 개별 리뷰 미표시, sort_by=oldest 페이지에서도 해당 리뷰 미발견. 대체 출처(WebSearch)로 리뷰 실재와 개발사 대응은 확인했으나 별점은 확정 불가 — 개별신호(비확정)로만 기록 — 2026-07-03

## Zapier App 디렉터리

- [x] `zapier.com/apps/chatgpt/integrations`, `zapier.com/apps/chatgpt`, `zapier.com/apps/fireflies/integrations` — Zapier 네이티브 리뷰 존재 여부 검증 — **부재 확인**(실패 아님, 의도된 검증 결과) — 방법론 피벗을 zapier-directory.md에 문서화 — 2026-07-03
- [x] `https://www.g2.com/products/fireflies-ai/reviews` — Fireflies.ai 개별 리뷰 확보 — **규칙4 라운드8 결함수정: 재시도 성공.** WebFetch는 403이었으나 Playwright MCP(실제 브라우저 세션)로 재방문하니 정상 로드됨(Reddit과 동일 패턴 — WebFetch가 아니라 브라우저 자동화가 필요한 봇차단이었음). 실제 데이터 확보: 총 751개 리뷰, 별점분포 5★695/4★34/3★6/2★3/1★13(1-3점 합계 22개). 스냅샷: `snaps/g2-fireflies-check.md`. **단, 개별 1-3점 리뷰 원문 10개 이상 완독까지는 이번 라운드에서 못함**(별점필터 UI클릭이 라운드 시간 내 성공 못함) — 집계 수치만 확보, 개별 원문 완독은 후속 갭으로 명시(§4-2-4 최소깊이기준 미충족 상태로 candidates 파일에 반영 안 함, 방치 아님을 명확히 함) — 2026-07-03
- [x] `https://www.g2.com/products/fireflies-ai/reviews?qs=pros-and-cons` — 위와 동일 재시도 성공(Playwright), Cons 태그 집계 확인: AI Inaccuracy(39)/Expensive(26)/AI Limitations(23)/Poor Summarization(21) 등 — 개별 리뷰 원문 완독은 미완료(위와 동일 사유) — 2026-07-03
- [x] `https://www.trustradius.com/products/fireflies-ai/reviews/all` — **재시도 성공(Playwright)**: 스코어 9.4/10, 32개 리뷰 — 표본 자체가 작고 매우 고평점이라 Capterra/G2 대비 추가 가치 낮다고 판단, 개별 리뷰 완독은 이번 라운드에서 보류 — 2026-07-03
- [ ] `https://www.trustpilot.com/review/fireflies.ai` — 재시도 안 함(이번 라운드는 G2/TrustRadius 접근성 확인에 시간을 씀) — 여전히 미탐색, 재시도 실패 아닌 "미시도"로 정직하게 구분 — 2026-07-03
- [x] Fireflies.ai Capterra 리뷰 기반 — **데이터 품질 갭(접근 실패 아님)**: 150개 중 4점 미만 리뷰가 단 1개뿐. "10개 이상 1-3점 리뷰" 기준을 이 앱에서는 전용 부정 리뷰로 충족 불가 — 대신 4-5점 리뷰의 "Cons" 섹션에서 불만을 마이닝(13개 독립 반복은 확인됐으나 방법론적으로 약한 신호). 이 사실을 그대로 기록, 은폐하지 않음. **(규칙4 라운드8 갱신) G2 데이터(1-3점 22개 실재)로 볼 때 Capterra만으로는 부정신호가 적었을 뿐 실제 부정 리뷰 모집단 자체는 G2 쪽에 더 있다는 게 확인됨 — 개별 원문 미완독이라 candidates 파일 갱신은 보류, 후속 갭으로 이월** — 2026-07-03
- [x] Chrome Web Store — Fireflies 익스텐션 리뷰(WebSearch 스니펫상 3.1/5) — 여전히 실제 페이지 미방문(재시도 실패 아닌 미시도) — 2026-07-03
- [x] Otter.ai Capterra 리뷰 기반 (`capterra.com/p/202799/Otter/reviews/`, 1-4페이지) — **성공, 갭 아님**. 102개 중 100개 열람, 진짜 1-3점 14개 확보로 최소 깊이 기준 직접 충족 — 2026-07-03
- [x] Otter.ai G2/TrustRadius/Trustpilot 리뷰 — 시도 안 함(Capterra만으로 이미 충분한 1-3점 볼륨과 교차앱 패턴 확보됨) — **(규칙4 라운드8 갱신)** Fireflies에서 G2/TrustRadius가 실제로는 Playwright로 접근 가능함이 확인됐으므로 "동일 인프라가 403 차단"이라는 원래 판단 근거는 무효화됨 — 다만 Otter는 Capterra만으로 이미 충분한 볼륨(14개 1-3점)을 확보했으므로 추가 조사 실익이 낮다고 재판단, 미탐색으로 유지 — 2026-07-03

## 오케스트레이터(병합 에이전트) 차원의 남은 갭 — 정직하게 명시

- [x] 프라이버시/데이터 핸들링 반복 불만(3건 이상 독립 확인)이 **Shopify에서는 확정되지 못함** — narrow-skill 앵커에 가장 부합하는 신호(SmartBot Clovermead)가 표본 1건에 그침. 대체 출처(taranker.com/shopify-spy.com/sort_by=oldest) 전부 시도했으나 별점조차 확정 못함(위 17번 줄, 이미 재시도실패로 종결). 추가 Shopify AI 앱 조사는 이번 세션 범위를 넘어서는 별도 본조사(신규 앱 선정+10개 이상 리뷰 완독)가 필요한 규모라 이번엔 "미확정, 개별신호로만 기록"으로 명시 종결하고 Stage1/2에 갭으로 이월 — 2026-07-03
- [x] Chrome Web Store에서 narrow-skill과 가장 직접 연결된 후보(Page Assist, 로컬 AI UI)는 표본 부족(2건)으로 확정 후보에 오르지 못함 — **오케스트레이터가 규칙4 라운드6 결함처리 중 추가 재조사(Playwright 직접 방문 + WebFetch hl=en/de 2개 언어 추가)**: 총 12개 리뷰 확보(en 10개+de 2개), 압도적 다수가 긍정 리뷰. 경미한 비판 2건(온보딩 복잡함/특정 액션 미지원) 확인했으나 3건 이상 독립 반복되는 단일 불만 패턴은 여전히 못 찾음. **결론**: "조사범위가 좁아서"라기보다 이 익스텐션 자체가 실제로 리뷰 텍스트 볼륨이 작고(평점 235개 중 서술형 리뷰는 그보다 훨씬 적음) 반복 불만 패턴이 뚜렷하지 않은 것으로 재확인됨 — 추가 재조사로도 결론이 바뀌지 않아 미확정으로 최종 종결. — 2026-07-03
- [x] Zapier의 Candidate 1(오토조인 프라이버시 마찰)은 강한 근거(18 DP)이지만 대부분 "Cons 섹션"에서 나온 것이지 전용 저평점 리뷰가 아님 — Fireflies 자체의 순수 부정 리뷰 기반이 1건뿐이라는 구조적 한계를 반영해, 이 패턴을 다음 단계(Stage 1 트리아지 등)로 넘길 때 "표본 구성이 표준 저평점 리뷰와 다르다"는 점을 명시적으로 이월해야 함. — **규칙4 라운드7 검증에서 지적된 Tier B 정합성 결함 수정**: 이 캐비엇은 이미 candidates.md(C-4 행)에 정확히 전파돼 있었으나 이 체크박스 자체가 갱신 안 돼 있었음 — 실질 조치는 완료됐으므로 체크 — 2026-07-03
