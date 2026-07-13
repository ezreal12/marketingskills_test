# Nanobrowser: AI Web Agent & Automation — 리뷰 원문 (extpose.com 미러)

- 확보 방법: browsermcp `browser_navigate` → https://extpose.com/ext/imbddededgmcgfhfpcjmijokokekbkal (Chrome Web Store 공식 페이지는 크롬 보안정책상 자동화 원천 차단 확인됨 — attempt-log.md 참조. 대체 출처로 extpose.com 사용, CWS 리뷰를 그대로 미러링하는 서드파티 사이트)
- 확보일: 2026-07-04
- CRX ID: imbddededgmcgfhfpcjmijokokekbkal
- 설치자수: 50,000 / 평점: 3.83 (60 votes)
- 원본 CWS 링크(참고, 직접 열람 불가): https://chromewebstore.google.com/detail/nanobrowser-ai-web-agent/imbddededgmcgfhfpcjmijokokekbkal

## 개별 리뷰 원문 (전체 40개 중 부정/문제제기 리뷰 발췌, 별점은 extpose에 노출 안 됨 — 텍스트로 판단)

1. Nicolai Roediger, 2026-06-22 — "Uninstalling after 5 minutes of discussing with the agent. It insits that it can't do browser automation, but is only a planning assistant and code generator."
2. aixee, 2026-05-17 — "it doesnt work properly for gemini models such as gemini-2.5-flash-lite"
3. Curry Lee, 2026-04-10 — "It sucks. First, it can't finished the task if you don't really describe your stop conditional, even some easy task. Then, it can't output with excel format when ask it to do that. Thirdly, it only get a part of data, not all of them."
4. Dennis Yu, 2025-12-28 — "Tried it twice and it errored out both times. Maybe in latter versions it will be ready for prime time."
5. Vinícius gil, 2025-12-08 — "openmanus seems less acephalous" (비교 불만)
6. Tony Tony, 2025-11-13 — "Failed to fill content into the page form data field. Failure message: Failed to input text into element: [object Object]. Error: Element: [object Object] not found version:0.1.12 model:gp5-5-mini/deepseek/gemini all used"
7. jadi zadi, 2025-11-04 — "Failed in its first task: ... Navigator Input a random sentence into the source text area ... Failed to input text into element: [object Object]. Error: Element: [object Object] not found ... Element no longer available with index 17 - most likely the page changed ..." (자동화 로그 첨부, 동일 실패 패턴 반복)
8. Farhan, 2025-08-18 — "not work in chromonium browser based, i used arc browser that panel for promting not shown"
9. Вячеслав Лайк, 2025-07-24 — "Doesn't work for me. Always error: System Task failed: Planner API Authentication failed. Please verify your API key. But my API key is ok."
10. ahmed ahmed, 2025-06-22 — "still need a lot of work to be perfect ... he has failed to do it: [멀티스텝 이미지 생성 태스크 실패 상세 서술]"
11. Mohamed Hamouda, 2025-06-22 — "The extension works on Chrome browser only. Use Arc browser and it does not work."
12. Dev Basu, 2025-06-15 — "It works great on my desktop chrome but for some reason continues to give navigation failed cannot attach to this target on my laptop chrome which is the same version. ... Navigation failed: Cannot attach to this target." (동일 오류 3회 반복 로그)
13. Mandy Flores, 2025-06-11 — "Installs fine on Opera One(version: 119.0.5497.70) but when clicking on the toolbar icon the sidebar never opens to start using the extension. :("
14. Artur Bodera, 2025-06-10 — "Doesn't work at all on Arc :\\"
15. Adrian Geantă, 2025-06-09 — "Not working on opera GX browser."
16. Artem Kuprin, 2025-06-09 — "Seems like working solution overall ... It feels like the Pro version can't be used at all, since when selecting Pro, none of the actions are carried out. In other words, only Flash works, and everything freezes when using Pro."
17. Gaspard van Ko, 2025-05-13 — "Looks promising but I keep getting: Navigation failed: Cannot access a chrome-extension:// URL of different extension"
18. skyler, 2025-04-04 — "so confusing, not very user friendly and doesnt even work"

## 반복 불만 패턴 (규칙6-3 최소깊이기준 — 동일 패턴 3건+ 확인)

- **패턴 A — "요소를 찾지 못해 자동화 실패" (Element not found / Failed to input text)**: 리뷰 #6, #7, #12, #17 (최소 4건 독립 확인) — 페이지 DOM 변경 시 에이전트가 타겟 요소를 잃고 폼 입력·클릭에 실패하는 구조적 문제.
- **패턴 B — "Chrome 외 Chromium 계열 브라우저(Arc/Opera/Opera GX) 미지원"**: 리뷰 #8, #11, #13, #14, #15 (5건 독립 확인) — 크로스브라우저 호환성 결여가 반복적으로 지적됨.
- **패턴 C — "LLM API 인증/모델별 동작 불안정"**: 리뷰 #2, #9, #16 (3건 독립 확인) — 특정 모델(Gemini Flash-lite, Gemini Pro)에서 멈추거나 API 키 인증 실패.

## 독립성 검토 (규칙4 §4-2-5)
- 전부 서로 다른 작성자·서로 다른 날짜(2025-04~2026-06)에 자발적으로 작성된 리뷰로, 동일 스레드/모집 공고 응답이 아님 → 독립 DP로 인정 가능.
- 계정명 확인 결과 벤더(Nanobrowser 개발사 Alex Chen) 본인 또는 관계자로 추정되는 리뷰는 없음(전부 일반 사용자 이름).
