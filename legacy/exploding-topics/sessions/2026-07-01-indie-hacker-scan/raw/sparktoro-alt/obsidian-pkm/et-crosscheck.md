# Obsidian PKM 파워유저 — ET 역검증 (Trend Analysis)

조사일: 2026-07-02
도구: Playwright MCP, `https://ko.semrush.com/app/exploding-topics/pro/search?query=obsidian&geo=ALL` (URL 경계 준수: ko.semrush.com/app/exploding-topics/ 내부)
스냅샷 raw: `/home/siusiu/marketingskills_test/et_result7.yml` (전체 accessibility snapshot 원본, 이 파일은 프로젝트 루트에 생성됨 — 세션 raw 폴더 밖이므로 아래에 핵심 수치를 텍스트로 전사해 보존)

## 접근 경과 메모(규칙1)
- Trend Analysis 검색창에 "obsidian ai note taking"(복합 쿼리) 입력 후 Enter → **"Loading Data..." 상태에서 55초+ 무한 대기, 응답 없음**. 5회 스냅샷 재확인(4초/8초/10초/15초/20초 대기) 모두 로딩 정체 확인됨.
- 재시도: 페이지 새로고침 후 단순 쿼리 "obsidian" 단독 검색 + Search 버튼 명시적 클릭 → **성공**(15초 내 데이터 로드 완료).
- 결론: ET Trend Analysis는 복합/장문 쿼리에서 응답 지연·실패 경향이 있음(도구 한계로 기록, 재조사 시 단순 키워드 우선 권장).
- [x] "obsidian" 단순쿼리 — 성공 — 2026-07-02
- [ ] "obsidian ai note taking" 복합쿼리 — 실패(무한로딩) — 재시도 실패 사유: 도구/쿼리 길이 한계로 추정, 대체로 "obsidian ai"(하위 Related Trends 행)에서 데이터 확보 — 2026-07-02

## 핵심 데이터 (Obsidian 메인 트렌드, 5-year 타임프레임)
- **Obsidian(전체)**: Volume 2.24M, Growth **+192%** (5년)
- 설명 텍스트(ET 자체 요약): "Obsidian is a knowledge management and note-taking application... local-first, markdown-based environment with powerful backlinking and graph visualization... primarily used by researchers, writers, and knowledge workers."

## Related Trends (파생 키워드, Growth 1Year / Volume 1Month)
| 키워드 | Growth(1Y) | Volume(1M) |
|---|---|---|
| obsidian and claude | **+5700%** | 2.9K |
| obsidian web clipper | +400% | 40.5K |
| obsidian ai | +309% | 33.1K |
| obsidian download | +124% | 74K |
| obsidian app | +83% | 49.5K |
| obsidian sync | +49% | 33.1K |
| obsidian vs notion | +49% | 14.8K |
| obsidian generator minecraft(오염, PKM과 무관) | +50% | 5.4K |
| obsidian tutorial | +22% | 4.4K |
| obsidian flames etb(오염, 카드게임과 무관) | +22% | 40.5K |
| obsidian lantern(오염, 게임아이템과 무관) | +14% | 1K |

## 해석
- "obsidian and claude"(+5700%, AI 어시스턴트 연동 수요)와 "obsidian ai"(+309%, 33.1K 볼륨)는 파워유저의 AI 결합 수요가 실재하고 급성장 중임을 강하게 뒷받침 — DP1(Far_Note6719의 플러그인 생태계 지적)·candidates.md에 기록된 "obsidian ai note taking +4900%"(1차 조사 결과, synthesis.md 937행)와 방향 일치.
- "obsidian vs notion"(+49%, 14.8K)은 사용자들이 실제로 두 제품을 직접 비교 검색하고 있음을 보여줌 — Method D에서 확인한 Notion의 2026 AI 로드맵 겹침 리스크가 실제 검색 행동으로도 나타남(경쟁 인지도가 이미 형성돼 있다는 방증).
- "obsidian sync"(+49%, 33.1K)는 Obsidian 공식 유료 애드온에 대한 수요 — 기존에 이미 돈을 쓰고 있는 세그먼트라는 WTP 방증(pain-points-dp.md DP5의 "payed for a sync" 언급과 일치).
- 카테고리 오염 항목(obsidian generator minecraft, obsidian flames etb, obsidian lantern)은 "옵시디언"이라는 광물/판타지 소재 다의어에서 기인 — PKM과 무관하므로 해석에서 제외.

## 규칙4 §6-3 정량 교차검증 기준 적용
- (a) SparkToro 오디언스의 관련 키워드가 ET에서도 검색량 데이터로 존재/추적 가능한가? → **충족**. "obsidian ai"(33.1K/월, +309%), "obsidian and claude"(2.9K/월, +5700%) 등 AI 관련 파생 키워드가 실측 검색량으로 확인됨.
- (b) ET 트렌드가 시사하는 잠재 구매자층을 SparkToro get_tam으로 추정한 잠재고객 수가 규칙4 시장규모 기준을 충족하는가? → **미확인**(이번 서브에이전트 태스크 범위에 SparkToro get_tam 호출이 포함되지 않음, 별도 라운드 필요).
- **종합: "부분 확인"** — (a)는 충족, (b)는 미확인 상태로 다음 단계 진입 보류 사유로 기록.
