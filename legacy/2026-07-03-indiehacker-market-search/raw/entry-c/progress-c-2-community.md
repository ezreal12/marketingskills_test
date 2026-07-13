# Progress Log — Entry C-2: Community scan (r/LocalLLaMA + Hacker News)

Purpose: Source recurring friction points / unmet needs / repeated complaints about running, quantizing,
or serving LLMs on local/edge hardware (consumer GPU, RPi, phones, embedded, privacy-sensitive on-prem)
from r/LocalLLaMA (Reddit) and Hacker News. Candidate SOURCING only — no scoring/Method D/Stage1 in this pass.
Rule 5 compliant — raw backups (this dir) + this live progress log updated as work proceeds.

Runs in parallel with entry-c/progress-c-1-github.md (GitHub OSS issue scan) — different channel, no overlap.

- [x] Setup — 완료 — backup: raw/entry-c/progress-c-2-community.md — 2026-07-03 20:35
- [x] r/LocalLLaMA WebSearch pass — 완료 (거의 전부 0건 — 인덱싱 한계, gaps 파일 기록) — 2026-07-03 20:38
- [x] r/LocalLLaMA Playwright direct-browse pass (WebSearch 대체 방법) — 완료 3개 스레드 — backup: raw/entry-c/reddit-localllama.md — 2026-07-03 20:38
- [x] Hacker News WebSearch + WebFetch pass — 완료 다수 스레드 — backup: raw/entry-c/hn-discussions.md — 2026-07-03 20:40
- [x] r/LocalLLaMA 추가 딥다이브 (doctor/enterprise 패턴 교차검증 등) — 일시중단 후 재개 완료 (browsermcp 익스텐션 복원됨 — ToolSearch로 재확인) — backup: raw/entry-c/reddit-localllama.md ("RESUMED via browsermcp" 섹션) — 2026-07-03 20:58
- [x] HN Algolia API 보강 검색 — 완료 — backup: raw/entry-c/hn-discussions.md — 2026-07-03 20:45
- [x] Consolidate candidates — 완료 — backup: raw/entry-c/candidates-c-2-community.md — 2026-07-03 20:50
- [x] 오케스트레이터에게 상태 회신 (SendMessage) — 완료 — 2026-07-03 20:52
- [x] browsermcp 재개 후 gaps-c-2-community.md 2건 [x] 처리 (doctor/enterprise 패턴 교차검증 성공) — 2026-07-03 20:58
- [x] candidates-c-2-community.md Candidate 4/5 갱신 (대폭 보강된 근거 반영) — 2026-07-03 20:59
- [x] 오케스트레이터에게 최종 결과 재보고 (SendMessage) — 완료 — 2026-07-03 21:00

## 요약 (규칙4 라운드4 수정본 — 2026-07-03, 이전 버전의 "13개"/"25개"가 라운드2 숫자정정(13→11) 이후 이 파일에만
정정 누락돼있던 것을 라운드4 검증에서 지적받아 수정함)

채널 커버리지: r/LocalLLaMA(Playwright로 3개 스레드 완독 + browsermcp로 2개 검색결과 페이지(의료 13개/법률·컴플라이언스
11개 결과 목록 확인) + 그 중 2개 스레드 완전 열람) + Hacker News(6개 스레드/약 20개 댓글, WebSearch+WebFetch+Algolia).
총 조사한 Reddit 스레드: 완전 열람 5개(Playwright 3 + browsermcp 2) + 검색결과 목록으로만 확인한 스레드 21개
(의사/의료 11개, 법률/컴플라이언스 10개 — 각 검색의 전체 목록 중 1개씩은 위 "완전 열람 5개"에 이미 포함되므로 중복
제외) — 이 21개는 제목·투표수·댓글수만 확인, 본문 완독은 안 함(§4-2-4 "증거≠존재확인" 기준상 이들은 "반복성 확인"의
근거로만 쓰고 개별 DP로는 미카운트, candidates-c-2-community.md에 명시).
후보: 6개, 이 중 narrow 앵커 4-5개. **Candidate 4(프라이버시민감 버티컬 미해결니즈)는 확인 DP 6건**(규칙4 라운드2/3
검증에서 벤더 자기홍보 2건(krunkworx=friendAI, justagoat=GoatDB)이 확인 DP 목록에서 추가로 제외돼 8건→7건→6건으로
정정됨 — §4-2-4의 5건 기준은 유지) + 미독 보조신호 21건으로 세션 내 상위권 근거. **Candidate 5(온프렘 플릿오케스트레이션)는
원 소스 2건(allaffa/infinitetape)이 각각 자기제품홍보(EdgeFoundry Show-HN)/채용공고 오분류로 무효화돼 "강함으로
격상"에서 "Candidate 4 산하 서브테마, 독자 근거로는 §4-2-4 기준 미달"로 하향 재평가됨** — candidates-c-2-community.md
Assessment 참조.
gaps-c-2-community.md 중 재시도 대상 2건 모두 [x] 성공 처리(의사 패턴, 엔터프라이즈 컴플라이언스 패턴).
0건 검색 총 10회+(전부 WebSearch reddit 쿼리) — 전부 인덱싱 한계로 판정, browsermcp 직접열람으로 실제 존재 확인.

**규칙4 라운드4 추가 캐비엇(권고, FAIL 사유 아님):** Specific-Act-6622(컴플라이언스 증명 워크어라운드 댓글 작성자)의
댓글이력을 라운드4 검증에서 전수 열람한 결과, r/AI_Agents·r/SaaS·r/dropshipping 등 무관한 다수 서브레딧에 걸쳐
개인 경험 없이 획일적 "숫자목록형 조언"을 반복하는 패턴이 관찰됨 — krunkworx/justagoat 같은 명시적 "I built X" 자기홍보
문구는 없어 확인DP 제외 기준에는 해당하지 않으나, 이 코멘트를 "실무자의 매뉴얼"로 과대해석하지 않도록 유의할 것
(candidates-c-2-community.md Candidate 5 근거로 인용됨).
