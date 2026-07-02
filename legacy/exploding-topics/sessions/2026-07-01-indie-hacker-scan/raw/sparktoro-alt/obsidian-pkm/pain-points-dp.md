# Obsidian PKM 파워유저 — 페인포인트/오디언스 실재성 raw 백업

조사일: 2026-07-02 (오늘 날짜 `date +%F` 확인 완료)
조사자: SparkToro-alt 서브에이전트 (Obsidian PKM 후보 심층조사)
도구: WebSearch, WebFetch, Playwright MCP(reddit 봇차단 확인) → browsermcp MCP(성공, 규칙2 폴백)

## 접근 경과 메모 (규칙1/2)
- Playwright MCP로 `https://old.reddit.com/r/ObsidianMD/top/?t=year` 접근 시도 → **차단됨**("You've been blocked by network security" reddit 자체 봇탐지 메시지, file a ticket 안내). 스냅샷: `.playwright-mcp/page-2026-07-02T10-22-25-914Z.yml` (Claude Code 프로젝트 루트 기준)
- 규칙2에 따라 browsermcp MCP로 전환 → **성공**. 이후 모든 reddit 접근은 browsermcp 사용.
- WebFetch로 `www.reddit.com` 직접 접근 시도 → "Claude Code is unable to fetch from www.reddit.com" 에러(사전 차단). `old.reddit.com`은 browsermcp로 정상 접근.
- `site:reddit.com` 형태의 WebSearch 쿼리는 사이트 연산자 미지원으로 실패 → 일반 키워드 검색 + browsermcp 직접 탐색으로 대체.

---

## DP1 — r/ObsidianMD "What do you feel Obsidian is currently lacking?"
- URL: https://old.reddit.com/r/ObsidianMD/comments/1snrrrz/what_do_you_feel_obsidian_is_currently_lacking/
- 게시: 2달 전 (기준일 2026-07-02 → 약 2026-05, **12개월 이내, 최신**)
- 점수: 126점 (93% upvoted), 작성자 king-of-kutiyas
- 질문 원문: "What features, workflows, or functions do you feel Obsidian is currently lacking? Are there things you find clunky, limiting, or frustrating to use?... Also, are there plugins you rely on heavily that you think should just be core features at this point?"
- 핵심 인용(상위 댓글, VineTabris 141점): "really needs a better search function, and while I know it's a burden on the app I think it'd be really cool if bases could read the note body for things like inline properties"
- EnkiiMuto(13점): "After 900 notes I'm having to be very careful with the order pattern of my titles. If I have a note called 'Recipe - Spaghetti', and I search 'Spaghetti Recipe' it will simply tell me there are no results."
- anmr(16점, 최다 상세): "Currently search in Obsidian is borderline unusable. For example: if you have a note on 'Recommendations and Preferred Names' and you search for 'Preferred Names and Recommendations' - you get nothing; if you have a note on 'Amoxycillin' and search for 'Amoxicillin' - you get nothing... I would strongly suggest replicating all of Omnisearch plugin as base functionality."
  - 추가: 이미지 풀스크린 미리보기 부재, 기본 텍스트 색상 서식 부재, HTML 내 마크다운 파싱 미지원 등 다수 구체적 결함 나열.
- Far_Note6719(145점): "modal settings dialogue [불편함], lack of security in plugin ecosystem" — 이에 대해 공식 모더레이터 kepano(Team, Obsidian 개발자 본인)가 직접 답변: "Both of these are actively being worked on. See https://obsidian.md/roadmap/" — **공식 팀이 실재 문제로 인정한 근거**.
- 신뢰도: 원문 직접 열람·인용 확인. 독립 DP로 인정(스레드 전체 = 1 DP, 규칙4 데이터독립성 준수).

## DP2 — r/ObsidianMD "I finally figured out why Obsidian search is still deeply unintuitive after all these years."
- URL: https://old.reddit.com/r/ObsidianMD/comments/1pmxhvh/i_finally_figured_out_why_obsidian_search_is/
- 게시: 6달 전 (≈2026-01, **12개월 이내, 최신**), 151점, 61댓글, 작성자 Llew2
- 원문 TLDR 인용: "Obsidian has two separate search engines, and they work completely differently... Search itself... even after 4 years of using this program, it frustrates me. Every. Single. Time... It seems to prioritizes the Contents of notes before the Filename of notes, and this feels very wrong."
- 구체 사례: "Take my contact list for example: I need to search for the file with my wife's name. It's a very old file... But the next search entry I make is for a brand new file I just made last week... This is feels frustrating every single time."
- 상위 댓글(BlossomingBeelz, 59점)은 우회 팁 제공("file:" 접두어, 북마크 검색 등) — 즉 네이티브 기능으로는 해결 안 되고 우회책이 필요함을 방증.
- 독립 DP로 인정 (DP1과 다른 스레드/다른 작성자/다른 시점).

## DP3 — r/ObsidianMD "Obsidian desperately needs native manual drag-and-drop sorting"
- URL: https://old.reddit.com/r/ObsidianMD/comments/1nqwa2h/obsidian_desperately_needs_native_manual/
- 게시: 9달 전 (≈2025-10, **12개월 이내**), 146점, 작성자 Last_Type_9096
- 원문 인용: "there's no native way to manually drag-and-drop sort items in Bases, tables, or other lists. You can only sort alphabetically or by date... relying on plugins for something this fundamental makes organizing notes and workflows extremely frustrating. Notion and other tools handle this natively — it's a core organizational feature, not a 'nice-to-have.'"
- 공식 포럼 피처리퀘스트로 연결: https://forum.obsidian.md/t/add-native-drag-and-drop-sorting-across-obsidian/106149/1
- 독립 DP로 인정 (다른 스레드, 다른 작성자, 다른 시점).

## DP4 — forum.obsidian.md 공식 포럼 (다른 플랫폼/맥락)
- URL: https://forum.obsidian.md/t/add-native-drag-and-drop-sorting-across-obsidian/106149/1
- 게시일: 2025-09-26 (**12개월 이내, 최신**), 작성자 dy66, 8개 답글
- 핵심 인용(WebFetch 요약): "manual sorting is a fundamental organizational tool — not a niche extra" — Notion 대비 "rigid in comparison"이라는 비교 언급.
- 별도 플랫폼(reddit이 아닌 공식 포럼)에서 자발적으로 같은 불만이 재현됨 — reddit DP3과 다른 맥락의 corroboration이므로 별도 독립 DP로 카운트.
- Feature Requests 카테고리 최상위 노출 게시물 다수 확인(WebFetch, forum.obsidian.md/c/feature-requests/8): "Allow [[links]] to folders" (113replies/81,046views), "Canvas — Drawing and Pencil support" (105replies/52,579views), "Edit transcluded (embedded) notes in place" (205replies/30,529views) — 모두 "valuable" 마킹, 수년간 미해결 장기 요청.

## DP5 — Obsidian Community 플러그인 생태계 규모 (에코시스템 파편화 근거)
- 출처: WebSearch 결과 종합(2026-04 시점 데이터, **12개월 이내, 최신**), Obsidian 공식 "Obsidian Community" 디렉터리(2026-05-12 신규 런칭, GitHub obsidianmd/obsidian-releases 대체)
- 수치: **커뮤니티 플러그인 5,252개, 테마 599개**
- 해석: 코어 기능 공백(검색·드래그정렬·이미지·색상서식 등, DP1-DP4)을 서드파티 플러그인이 메우는 구조 — 파워유저가 플러그인 조합·유지보수에 상당한 시간을 쓰는 시장임을 시사. Far_Note6719(DP1)의 "plugin ecosystem 보안 부족" 지적과 연결됨(플러그인 수가 많을수록 보안 검수 부담 커짐).
- 한계: 이 수치 자체는 "페인포인트"가 아니라 시장 규모/파편화 정황 증거. 별도 정성적 DP로 집계하지 않고 보조 근거로만 사용.

## 참고(2차 출처, 낮은 신뢰도) — Obsidian 모바일 문제 블로그
- URL: https://codeculture.store/blogs/developer-culture/obsidian-mobile-problems-2025
- 날짜: 게시일 불명(블로그 자체), 인용 스레드는 "2022~2025년 지속" — **오래됨/날짜 미상 혼재, 신뢰도 낮음**. 원문 reddit 스레드 URL을 직접 제공하지 않아 출처 추적 불가 → 보조참고로만 사용, 독립 DP로 집계하지 않음.
- 인용: "The desktop experience is a 10. The mobile experience is a 4." / "Roughly 30% of [community plugins] do not have mobile-compatible implementations." / iCloud+Obsidian Sync 충돌로 "(Conflict)" 파일명 생성, 위키링크 깨짐.

## DP5(정성) — r/ObsidianMD "Please tell me there is a way!"
- URL: https://old.reddit.com/r/ObsidianMD/comments/1qfkwe0/please_tell_me_there_is_a_way/
- 게시: 5달 전(≈2026-02, **12개월 이내, 최신**), 94점, 74댓글, 작성자 Serious_Juice_4475(Obsidian 신규 유저 자칭)
- 원문 인용: "As an Obsidian newbie, this is my biggest road-block. I am extremely disoriented and frustrated with any top-down lists and searching info in them... the left sidebar will ALWAYS feel like going through a grocery store receipt... I'm beyond frustrated trying to research all this especially after I payed for a sync, but I'm not giving up just yet... it feels like being disorganized and regularly look for things in the mess of my computer would be an easier undertaking."
- 상위 댓글(kevin_w_57, 84점)은 "I hardly ever use the sidebar... Quick Switcher"로 우회 안내 — 즉 네이티브 UX로는 해결 안 되고 숙련자만 아는 단축키/우회에 의존함을 재확인.
- neuronnextdoor(16점): "I never, ever find myself searching through folders. 90% of my files don't even live inside a folder." — 폴더 기반 탐색 자체가 파워유저 사이에서도 사실상 폐기된 패턴임을 시사(신규유저 vs 파워유저 워크플로우 단절).
- 독립 DP로 인정 (DP1~DP4와 다른 스레드/다른 작성자/다른 시점, "유료 Sync 결제 후에도 좌절"이라는 WTP 신호 포함).

## 독립 DP 카운트 요약
- DP1~DP5: reddit 4개 스레드(서로 다른 작성자·시점) + forum.obsidian.md 1개 스레드(다른 플랫폼) = **5개 독립 DP, 규칙4 §4-2-4 기준(5개 이상) 충족**.
- DP(생태계 규모, 플러그인 5,252개)는 정성적 페인포인트 DP가 아닌 정량 보조근거로 별도 취급(카운트 외).

## 규칙1 체크리스트 — 접근 실패/한계
- [x] r/ObsidianMD (Playwright 차단 → browsermcp 재시도 성공) — 2026-07-02
- [x] "Please tell me there is a way!" (74댓글) — 본문·상위댓글 확인 완료, DP5로 등록 — 2026-07-02
- [ ] "Obsidian plugin review system is broken" (1댓글, reddit) — 시간 제약으로 본문 미확인 — 2026-07-02 — 재조사 필요 시 검색결과 목록에서 재탐색 필요(정확 permalink 미확보)
- [ ] Obsidian 모바일 블로그가 인용한 원 reddit 스레드(2022~2025) — 블로그가 URL 미제공, 원문 추적 불가 — 2026-07-02
- [x] 독립 DP 5개 기준 충족(DP1~DP5 확보, 2026-07-02) — 추가 조사(GitHub Issues 등)는 시간 여유 시 보강 가능하나 규칙4 최소기준은 달성.
