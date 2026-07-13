# Decisions / 규칙4 적대적 검증 라운드 기록 — 2026-07-03 인디해커 시장기회 리서치

각 라운드: 페이즈, 검증 에이전트 판정(PASS/FAIL), 결함 목록, 수정 내역을 기록한다.

## 라운드 1 — 입구 A/C 소싱 페이즈 검증 — 2026-07-03 21:09 (agentId=ababb917f134c471f, 신규 general-purpose, fork 아님)

**판정: FAIL**

검증자가 raw 파일 원문을 직접 대조해 확인한 solid 항목: Pass B 40.7% 재검산 일치, MLOps Toolchain 포함 확인, Zapier "18DP" 숫자(13+5) 일치, GitHub/HN 인용 실물 확인, 디스크 파일 실재 확인(탭충돌로 인한 데이터 오염 없음).

**결함 4건 (전부 데스크work로 고칠 수 있는 결함 → 조건부 PASS 불가, FAIL)**:
1. §4-2-9/확증편향 — Candidate 4(C-2, 프라이버시민감 버티컬)의 "25+ 게시물" 중 다수가 검색결과 제목만 확인(본문 미독), 실제 완독은 소수인데 candidates.md에는 이 구분 없이 "세션 전체 최강 근거"로 단정.
2. §4-2-4 — Zapier "18DP" 중 Fireflies 13건 중 실제 1-3점 리뷰는 1건뿐, 나머지 12건은 고평점 리뷰의 "단점" 섹션 채굴 — gaps-c-4-appstores.md엔 정확히 기록됐으나 candidates.md SSOT로 전파 안 됨.
3. 규칙1/SSOT — gaps-c-4-appstores.md 하단 "오케스트레이터 차원 남은 갭" 3건이 최상위 gaps.md에 병합 누락.
4. 규칙3 불균등 적용 — C-4는 12개월초과 자료를 "오래됨" 태깅했는데 C-2의 HN 인용(2024-07~12월, 일부 날짜 없음)은 미태깅.

**조치**: 오케스트레이터(나)가 4건 전부 직접 수정 후 재검증 예정.

## 라운드 2 — 재검증 — 2026-07-03 21:20 (agentId=a6d84d212349725f6, 신규 general-purpose, fork 아님)

**판정: FAIL**

라운드1 결함 4건은 전부 원문대조로 해소 확인됨(HN 날짜 재조회 일치, 갭 롤업 확인, Fireflies 캐비엇 전파 확인). **신규 결함 2건 발견**:
5. §4-2-5(데이터 독립성/벤더자기홍보) — HN krunkworx(comment 47968484) 전문 재조회 결과 뒷부분에 "I built friendAI (friendai.pro)" 자기제품 홍보 발견 — 벤더 당사자 발언을 유기적 신호로 오카운트. hn-discussions.md의 "vendor self-promotion 없음" 단정도 사실과 다름.
6. §4-2-9(출처 추적성/숫자 불일치) — reddit-localllama.md가 "13 independent posts"라 주장하나 실제 나열은 11개뿐. candidates-c-2-community.md/gaps-c-2-community.md에도 "13"이 그대로 전파. 같은 파일 내 다른 섹션은 이미 올바르게 "10개"(11개 중 1개 opened 제외)로 계산 — 내부 불일치.

**조치**: (1)(2) 수정 완료 — krunkworx를 확인DP 목록에서 제외(8건→7건), hn-discussions.md의 잘못된 벤더체크 단정 정정. (3) "13"→"11" 전 파일(reddit-localllama.md/candidates-c-2-community.md/gaps-c-2-community.md) 일관 정정.

**오케스트레이터 자체발견 추가결함 (검증에이전트가 지적한 건 아니나, krunkworx 건을 계기로 같은 파일 나머지 HN 인용도 전문 재조회해 자체 점검함):** Candidate 5(온프렘 플릿오케스트레이션)의 원 소스 2건 중 allaffa(story 45456345)는 본인이 만든 오픈소스 프로젝트 EdgeFoundry의 Show-HN 런칭포스트(자기홍보, 유기적 수요신호 아님), infinitetape(story 38842977)는 아예 "Who is Hiring" 채용공고로 성격이 다른 콘텐츠를 수요신호로 오인용한 것이었다. 둘 다 무효화하고 Candidate 5를 "강함으로 격상" → "Candidate 4 산하 서브테마, 독자적으로는 §4-2-4 5개 기준 미달"로 하향 재평가. candidates.md 요약도 갱신함. — 이건 라운드2 검증자가 발견한 게 아니라 그 결함을 고치던 중 같은 유형의 문제가 더 있는지 스스로 점검하다 발견한 것 — 검증 라운드가 다 잡지 못한 결함도 있을 수 있다는 방증이라 정직하게 기록.

## 라운드 3 — 재검증 — 2026-07-03 21:33 (agentId=a99755d8ab3ede994, 신규 general-purpose, fork 아님)

**판정: FAIL**

라운드1/2 결함은 전부 원문대조로 해소 확인됨. 지시받은 "세션 내 모든 HN 코멘트 전수 재조회" 스윕 중 **신규 벤더자기홍보 1건 추가 발견**: justagoat(comment 43425101)는 GoatDB/goatplatform 제작자 본인이며(제출이력 전체가 자사 제품 Show-HN 홍보), 인용문 뒷부분에 자사 제품 "GoatDB"가 스택으로 언급됨. parent story(43425100) 자체가 HN에 의해 dead:true(스팸/프로모션) 판정됨. §4-2-5/§4-2-9 위반, 데스크로 고칠 수 있는 결함 → FAIL.

그 외 라운드1/2 수정사항 전부 일관성 재확인됨(13→11, krunkworx 제외, allaffa/infinitetape 하향 등). §4-2 11개 항목 재적용 결과 5번(데이터독립성)만 FAIL, 나머지는 양호. C-1/C-3/C-4에 동일 엄격도 적용한 결과 신규 벤더자기홍보 패턴 없음 확인.

**조치**: justagoat를 확인DP 목록에서 추가 제외(7건→6건), hn-discussions.md의 "Author/vendor cross-check notes"를 정확한 이력(3라운드에 걸쳐 6명 중 3명 벤더/1명 오분류로 밝혀짐)으로 전면 재작성, candidates.md의 DP 카운트도 6건으로 정정.

**패턴 관찰(정직하게 기록):** "확인 DP"가 8건→7건→6건으로 두 라운드 연속 벤더자기홍보 발견 때마다 하향됐다. §4-2-4 5개 기준은 계속 충족하지만 여유폭이 크게 줄었고, 매 라운드 "이번엔 다 잡았다"고 생각했다가 다음 라운드에서 같은 유형의 결함이 또 나온 패턴 — 라운드4에서도 이 리스크를 염두에 두고 검증할 것.

## 라운드 4 — 재검증 — 2026-07-03 21:44 (agentId=aec371af6618acf1f, 신규 general-purpose, fork 아님)

**판정: FAIL**

지시받은 "Reddit 저자 재크로스체크"(라이브 Playwright로 실제 프로필 조회)와 HN 4건 원문 재대조, C-1/C-3/C-4 재점검을 전부 수행했고, **벤더 자기홍보 패턴의 반복 발견은 이번엔 없었음**(mambo_cosmo_/xandep/accordion__/ForsookComparison/Ok_Card_2823/robertpro01/chatsgpt 전부 정상 확인, krunkworx/justagoat 제외 결정 타당성 재확인). 다만 별도 결함 1건 발견:

- §4-2-9 — `raw/entry-c/progress-c-2-community.md`에 라운드2의 "13→11" 숫자정정이 누락돼 있었음(정정 대상 파일 목록에서 이 progress 파일이 빠짐). "25개"도 정정 후 값(21개)과 불일치.

부가 권고(FAIL 사유 아님, 캐비엇으로 반영): Specific-Act-6622의 댓글이력에서 여러 무관 서브레딧에 걸친 획일적 "숫자목록형 조언" 패턴 관찰 — 명시적 자기홍보 문구는 없어 제외 대상은 아니나 "실무자 매뉴얼"로 과대해석 말 것.

**조치**: progress-c-2-community.md의 요약 섹션을 전면 재작성(13→11/13, 25→21 정정, Candidate4/5 최신 상태 반영)하고, candidates-c-2-community.md의 Specific-Act-6622 인용부에 캐비엇 추가.

**패턴 관찰 갱신**: 라운드4에서 처음으로 "같은 유형(벤더자기홍보)"이 아니라 "숫자 롤업 누락"이라는 다른 유형의 결함이 나왔다 — 벤더자기홍보 스윕 자체는 이번 라운드로 충분히 철저해진 것으로 판단되나, 여러 파일에 흩어진 숫자 동기화는 여전히 취약점이다.

## 라운드 5 — 재검증 — 2026-07-03 21:53 (agentId=aba2936150ccef81f, 신규 general-purpose, fork 아님)

**판정: FAIL — 이번 세션에서 가장 심각한 결함(§5-4 자동FAIL 사유)**

라운드4 결함 해소 확인 + 4대 핵심숫자(확인DP6건/미독신호21건/PassB40.7%/18DP) 전 파일 일치 확인은 통과. 그러나 신규 결함 발견:

**`candidates-c-2-community.md`의 Candidate 1(양자화 포맷 선택 혼란 — 이 파일이 "세션 내 최강 근거"로 자평하는 후보)과 Candidate 2(라즈베리파이/엣지서빙 마찰)가 인용하는 Reddit 스레드 4개(ByteShape/GGUF, "The Great Quant Wars of 2025", "MagicQuant: Hybrid Evolution GGUF", "Qwen3.5-35B-A3B on Raspberry Pi 5")가 지정 raw 백업 파일(`reddit-localllama.md`)에 URL·인용원문·접근일이 전혀 없다** — 세션 전체 grep으로도 candidates-c-2-community.md 자기인용 외 어디에도 등장하지 않음. 규칙5-2(1)(raw 백업 의무) 명백 위반, §5-4에 따라 자동 FAIL. 이 4개 인용이 실재하는지 창작(환각)인지 현재 검증 불가능한 상태.

**조치**: 이 4개 스레드를 실제로 재방문해 존재/내용을 확인하고 raw 백업을 즉시 생성하는 별도 작업을 오케스트레이터가 직접 지시. 결과에 따라 존재+일치 시 출처각주 보강, 불일치/미존재 시 해당 인용 수정·제외 후 candidates.md의 "narrow-skill 매치 5/6"(C-2) 카운트 재조정 예정.

**결과 (오케스트레이터가 Playwright MCP로 직접 재방문, 2026-07-03, fork 아닌 직접 조치):** 4개 스레드 전부 실재 확인:
1. "We did years of research so you don't have to guess your GGUF datatypes" (1pj7wjd, 7개월전, 281votes) — 인용문 2개 원문과 정확히 일치.
2. "The Great Quant Wars of 2025" (1khwxal, u/VoidAlchemy, 1년전) — "Q: Who provides the best GGUFs now? A: They're all pretty good." 원문 일치.
3. "MagicQuant - Hybrid Evolution GGUF" (1piasv8, 7개월전, 108votes/74comments) — 제목 실재 확인.
4. "Qwen3.5-35B-A3B running on a Raspberry Pi 5" (1rg87bj, u/jslominski, 4개월전) — 인용문 3개(swapping on SD/price squeeze/throttling+cooler) 전부 원문과 정확히 일치.

**결론: 창작/환각이 아니라 raw 백업 단계 누락이었다.** `reddit-localllama.md`에 4개 스레드 전부의 URL·인용원문·접근일을 신규 섹션으로 추가했고, `candidates-c-2-community.md` 상단에 교차참조를 달았다. 이번 세션에서 §4-2-9가 5라운드 연속 결함 진원지였지만, 이번엔 "숨겨진 사실은 없었고 단지 절차(백업) 누락"이었다는 점에서 이전 4건(벤더자기홍보/숫자오류)과 성격이 다르다.

## 라운드 6 — 재검증 — 2026-07-03 22:05 (agentId=a2239fcdde9c5e210, 신규 general-purpose, fork 아님)

**판정: FAIL**

라운드5의 4개 URL을 검증자가 독립적으로 재방문해 전부 실재·인용정확 재확인(오케스트레이터 결과를 신뢰하지 않고 스스로 확인). 지시받은 "C-2 나머지 후보 raw백업 전수대조"에서 신규 결함 발견:

- Candidate 3(폰/모바일 배터리 마찰) 인용 2건이 reddit-localllama.md에 교차참조 없음(원본 스냅샷엔 실재) — Candidate 1/2와 같은 수준의 추적성 없음.
- Candidate 3의 itsfoss/contentbuffer 인용은 **구체적 URL 자체가 없어** 라운드5보다 심각한 유형(검증 자체가 원천 불가능) — §5-2/§5-4 명백 위반.
- Candidate 6("Poor GPU Club") 두 번째 소스도 동일하게 교차참조 누락(원본엔 실재).

**조치**: 오케스트레이터가 직접 WebSearch로 itsfoss.com 실제 URL(`itsfoss.com/android-on-device-ai/`) 특정 후 WebFetch로 원문대조(발행일 2025-09-15 확인, 최신 태깅) — 완료. Pi5 배터리 인용 2건 + Poor GPU Club 인용 1건도 이미 확보된 스냅샷에서 URL·접근일과 함께 reddit-localllama.md에 정식 백업. candidates-c-2-community.md에서 원문에 없던 "GPU-via-Vulkan" 서술은 제거. Candidate 3의 독립DP 2건뿐(§4-2-4 미달) 사실을 gaps-c-2-community.md와 gaps.md에 정식 등록(이전엔 Assessment 문단에만 있었고 규칙1 형식의 체크리스트 항목이 아니었음).

**세션 전체 §4-2-9 이력 정리**: 6라운드 중 5라운드가 출처 추적성 결함이었다(라운드1 근거과장, 라운드2/3 벤더자기홍보 2건, 라운드5/6 raw백업 누락 6건). 매번 데스크에서 고칠 수 있는 결함이었고 조건부PASS 없이 FAIL로 처리해왔다.

## 라운드 7 — 재검증 — 2026-07-03 22:14 (agentId=ac8b15150a754495c, 신규 general-purpose, fork 아님)

**판정: FAIL**

itsfoss.com 독립재확인(발행일·인용문 전부 일치) 통과, gaps.md 종결항목 대부분 타당(경미한 Tier B 정합성 결함 1건: gaps-c-4-appstores.md 35번줄 체크박스 미갱신 — 내용은 이미 candidates.md에 반영돼 실질 문제 아님), C-1/C-3/입구A 출처는 실시간 API(GitHub REST/HN Firebase/VSCode Marketplace Extension Query)로 재검증해 전부 일치 확인. 그러나 신규 결함 발견:

**Meta Trends 후보의 슬러그 기준 중복 미제거.** `meta-trends-9sections.md`의 "All Meta Trends" 섹션이 표시명 문자열로만 중복판정을 해서, 슬러그(실제 URL)가 8개 named 섹션과 동일한 카드 5쌍(ai-attorneys, mobile-accessories, blog-post-to-video, ai-enhanced-learning, social-media-first-nails)이 여전히 중복 등재됨 — "226개 고유"가 실제로는 221개. 이 중 2쌍(ai-attorneys/mobile-accessories)이 Stage1 후보표(candidates-a.md §B)에도 각각 두 줄로 중복 등재돼 "34개"가 실제로 32개, "최종 454개"가 452개였음.

**조치**: `meta-trends-9sections.md`에서 슬러그 기준 중복 5건 제거(157→152, 226→221), `candidates-a.md`에서 후보표 중복 2줄 제거(34→32) + §C 요약통계 전체 정정(454→452) + 상단 방법론 메모도 갱신. `candidates.md`의 재료추적표/입구A요약/전체목록 설명도 221/32/452로 일관 정정. `gaps-c-4-appstores.md` 35번줄 체크박스 [x] 전환. 겸사겸사 라운드6에서 확인만 하고 원본에 백필 안 했던 슬러그 미확인 6건(natural-anti-inflammatories 등)도 `meta-trends-9sections.md`에 정식 백필함.

**세션 전체 숫자정정 이력 요약**: Pass B(라운드1 이전부터 정확), Candidate4 DP(8→7→6, 라운드2/3), 법률/컴플라이언스 검색건수(13→11, 라운드2), Meta Trends 카드수(226→221)·메타트렌드후보(34→32)·최종합계(454→452, 라운드7) — 이 세션은 "처음 집계한 숫자를 끝까지 안 의심하면 반드시 어딘가 부풀려져 있다"는 교훈을 여러 차례 반복 확인했다.

## 라운드 8 — 재검증 — 2026-07-03 22:23 (agentId=a77b6377819d343d0, 신규 general-purpose, fork 아님)

**판정: FAIL**

라운드7의 산술 정정(221/32/452)을 검증자가 스크립트로 독립 재검산해 전부 정확함을 확인했다. 신규 결함 2건 + 관찰사항 1건:

1. `candidates-a.md` §B 헤더가 "34개, 226개"로 stale — 라운드7 정정 시 본문/§C는 고쳤는데 이 헤더 한 줄만 누락됨(같은 세션에서 라운드4가 지적했던 "숫자 롤업 누락" 패턴 재발).
2. **규칙1/2 위반**: G2/TrustRadius/Trustpilot/Chrome Web Store의 Fireflies 관련 4~5건이 "HTTP 403"으로만 기록되고 browsermcp(또는 대체 브라우저) 재시도 없이 방치, 최상위 gaps.md에도 롤업 안 됨 — 라운드1 결함#3과 동일 유형이 다른 항목 집합에서 재발.
3. (관찰, FAIL 사유는 아니나 캐비엇 필요) 20카테고리 420행 중 고유 토픽 283개, 137행은 ET의 정당한 다중카테고리 태깅 — 결함은 아니지만 공시 필요.

**조치**: 헤더 정정. **오케스트레이터가 직접 Playwright로 G2/TrustRadius 재시도** — WebFetch는 403이었으나 Playwright(실제 브라우저)는 정상 로드됨(이 세션에서 Reddit 때와 동일한 패턴: 단순 HTTP fetch 차단이지 브라우저 자동화까지 차단하는 건 아니었음). G2에서 751개 리뷰 중 별점분포(5★695/4★34/3★6/2★3/1★13, 1-3점 22개) 확보, TrustRadius 접근 성공(9.4/10, 32리뷰). 단, 개별 저평점 리뷰 원문 10개 이상 완독은 이번 라운드 시간 내 완료 못해 candidates 파일 갱신은 보류하고 gaps.md에 정직하게 후속 갭으로 등록(집계수치와 개별원문 완독을 구분해 §4-2-4 최소깊이기준 미충족 상태를 얼버무리지 않음). Trustpilot은 미시도로 남김. 283/420 캐비엇도 candidates.md/candidates-a.md에 추가.
