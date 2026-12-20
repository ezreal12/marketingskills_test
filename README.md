# marketingskills_test

Last updated: 2026-12-20

Claude Code 기반 마케팅 스킬 툴킷(`.claude/skills/` 47종)과 인디해커용 시장기회 리서치 워크플로우(`CLAUDE.md` 규칙 1~6 + 훅 게이트)를 함께 담은 리서치·실험 저장소입니다.

## 주요 기능 및 용도

이 저장소는 3층 구조로 규칙을 강제합니다.

```text
1층: CLAUDE.md                 → 리서치 작업 규칙 (Claude Code가 대화 시작 시 자동으로 읽음)
2층: .claude/skills/           → 도구·업무별 작업 매뉴얼 (필요할 때 키워드로 로드)
3층: .claude/hooks/ + settings → 규칙 위반을 기계적으로 감지해 Edit/Write를 차단
```

### CLAUDE.md — 리서치 작업 규칙

`customer-research`·`competitor-profiling`·`deep-research`·시장조사 등 리서치 작업에 적용되는 6개 규칙입니다.

1. **접근 실패 기록**: 열람에 실패한 사이트/자료는 해당 세션 파일에 `- [ ] URL/검색쿼리 — 조사 목적 — 실패 사유 — YYYY-MM-DD` 형식으로 기록합니다.
2. **browsermcp 재조사**: 본 조사 후 막힌 목록을 `browsermcp` MCP로 위에서부터 순차 재조사하고, 성공 시 `[x]`, 실패 시 `재시도 실패: <사유>`와 대체 출처를 남깁니다.
3. **최신성 검증**: `date +%F`로 오늘 날짜를 확인하고, 12개월 이내 자료를 우선하며, 오래됐거나 날짜 미상인 자료는 표시와 함께 신뢰도를 조정합니다.
4. **적대적 검증**: 매 페이즈 종료 시 fork가 아닌 새 에이전트로 PASS/FAIL 이진 판정을 받습니다. 조건부 PASS는 금지이며, PASS 전까지 다음 페이즈로 넘어가지 않습니다.
5. **백업·실시간 기록**: 서브 에이전트·브라우저 자동화 작업은 `raw/` 파일 백업과 `progress.md` 실시간 갱신을 의무로 하며, 수집 재료가 다음 단계로 전달됐는지 재료 추적표로 남깁니다.
6. **도구별 프로세스**: Exploding Topics(ET) Depth Ladder와 SparkToro 사용 규칙, 백지상태 인디해커용 입구 A/B/C 통합 워크플로우를 정의합니다.

### PreToolUse 훅 4종 (`.claude/hooks/*.sh`)

`Edit|Write` 시도 시 실행되며, 조건에 맞으면 `exit 2`로 편집을 차단합니다.

| 훅 | 대상 파일 | 차단 조건 |
|---|---|---|
| `gaps-retry-gate.sh` | `gaps.md` | 새 `- [ ]` 항목을 추가하려는데 `재시도 실패` 기재 없이 남은 항목이 5개 이상일 때 |
| `progress-timestamp-gate.sh` | `progress.md` | 기록한 타임스탬프가 현재 시각과 15분 이상 차이 날 때(`(회고 기록)` 명시 시 예외) |
| `dp-evidence-gate.sh` | `candidates.md` | `HOLD`/`REJECT` 등 판정을 적으려는데 같은 편집의 서로 다른 출처 도메인이 5개 미만이고 예외 표기가 없을 때 |
| `stage2-3-scope-gate.sh` | `candidates.md` | Stage2/3(딥다이브) 스코프를 선언하면서 `스코프 대조표`와 필수 키워드(`WTP`, `유통`, `1인개발적합성`, `타이밍`, `리스크게이트`, `과금`)가 없을 때 |

### Stop 훅 (`.claude/settings.json`)

매 턴 종료 시 `type: "agent"` 훅이 실행되어 세션 파일 변경 여부를 확인한 뒤, 관련이 있으면 다음을 점검합니다: 수집 자료 방치(규칙 5-5), 후보의 스킬적합성, Stage2/3 스코프-루브릭 대조의 실질성. 문제가 있으면 `{"ok": false, "reason": "..."}`를 반환합니다.

### 마케팅 스킬 `.claude/skills/`

`ab-testing`부터 `video`까지 마케팅 업무 전 영역을 다루는 스킬 디렉터리 47개가 있습니다. `skills-lock.json`에는 46개 항목이 잠겨 있으며, 45개는 `coreyhaines31/marketingskills` 출처, `exploding-topics`는 `local`입니다. `sparktoro` 스킬 디렉터리는 `skills-lock.json`에 없습니다.

- `exploding-topics`: ET 트렌드 발굴 절차(Sweep → Triage → Mid-dive → Deep-dive), 함정 목록, 리스크 게이트, `references/opportunity-evaluation.md` 기반 스코어링.
- `sparktoro`: SparkToro MCP·Playwright 사용 경로, 제외 데이터, 리포트 생성 금지 규칙.

### 연동 MCP 서버 (`.mcp.json`)

| 서버 | 방식 | 용도 |
|---|---|---|
| `sparktoro` | HTTP (`https://mcp.sparktoro.com/mcp`) | 오디언스 리서치 (조회성 도구 중심, `create_report`와 무료 예시 리포트는 원칙적으로 금지) |
| `browsermcp` | stdio (`npx -y @browsermcp/mcp@latest`) | 규칙 2 재조사용 브라우저 제어. 사용자가 브라우저 익스텐션을 활성화해야 동작 |
| `playwright` | stdio (`npx -y @playwright/mcp@latest --browser chrome --user-data-dir .playwright-mcp/profile --viewport-size 1920x1080`) | Exploding Topics Pro 조작 전용 |

## 사용법

별도 빌드·테스트 스크립트나 패키지 매니페스트는 없습니다. Claude Code에서 이 저장소 루트를 열고 리서치를 요청하면 됩니다.

1. Claude Code가 저장소의 `CLAUDE.md`를 자동으로 읽어 규칙 1~6을 적용합니다.
2. 리서치 요청에 맞는 스킬이 로드됩니다. 예: "exploding topics", "트렌드", "trending startups" → `.claude/skills/exploding-topics/SKILL.md`; SparkToro 작업 → `.claude/skills/sparktoro/SKILL.md`.
3. 새 리서치 세션은 저장소 루트에 `<YYYY-MM-DD>-<주제>/` 폴더를 만들어 시작합니다. 세션 폴더에는 `progress.md`(실시간 진행 기록), `gaps.md`(접근 실패·미해결 체크리스트), `candidates.md`(후보 SSOT), `raw/`(원본 백업)를 둡니다.
4. `.claude/settings.json`의 훅 변경 사항은 Claude Code 세션을 재시작하거나 `/hooks` 메뉴를 열어 반영을 확인합니다.

## 저장소 구조

```text
.
├── CLAUDE.md                                   # 리서치 작업 규칙 1~6 (핵심 지침)
├── README.md
├── .gitignore
├── .agents/
│   └── product-marketing.md                    # 제품/오디언스/포지셔닝 공통 컨텍스트
├── .claude/
│   ├── settings.json                           # PreToolUse·Stop 훅 설정
│   ├── hooks/
│   │   ├── gaps-retry-gate.sh
│   │   ├── progress-timestamp-gate.sh
│   │   ├── dp-evidence-gate.sh
│   │   └── stage2-3-scope-gate.sh
│   └── skills/                                 # 스킬 디렉터리 47개
├── .mcp.json                                   # sparktoro / browsermcp / playwright MCP 설정
├── skills-lock.json                            # 스킬 출처·해시 잠금 파일 (46개 항목)
├── 2026-07-03-shotgun-painpoints/              # ET 스윕·Method D·Stage 3 딥다이브·제품 스펙·검증 라운드
├── 2026-07-05-solopreneur-operating-practices/ # 5개 축 딥리서치 세션
├── 2026-07-07-ai-for-ai-agent-tooling-gutcheck/ # AI 에이전트 툴링 gut-check synthesis
├── backups/                                    # 이전 세션 백업
├── handoff/                                    # 세션 핸드오프 문서
├── legacy/                                     # 아카이브된 과거 리서치 세션
└── raw-stage1-self-hosting-snapshot.md         # 초기 스냅샷 원본
```

세션 폴더는 `sessions/` 하위가 아니라 저장소 루트에 날짜별로 직접 생성됩니다. `2026-07-03-shotgun-painpoints/raw/`에는 `et-sweep`, `methodd-*`, `stage3-*`, `product-spec-*` 등 단계별 폴더가 남아 있습니다.

## 요구사항 및 주의사항

- **환경**: Claude Code에서 사용하는 구성을 전제로 합니다. 훅 스크립트는 `bash`·`jq`를 사용하고, `progress-timestamp-gate.sh`는 GNU `date -d`를 사용합니다.
- **MCP 실행**: `browsermcp`와 `playwright` 서버는 `npx`로 실행되므로 Node.js/npx가 필요합니다. `playwright`는 `--browser chrome` 옵션을 사용합니다. `browsermcp`는 사용자가 브라우저 익스텐션을 직접 활성화해야 합니다.
- **git 추적 제외**: `.claude/settings.local.json`(개인 설정)과 `.playwright-mcp/`(브라우저 프로필·쿠키·토큰)는 `.gitignore`에 등록되어 있으므로 커밋하지 않습니다.
- **Stop 훅 경로 불일치**: `.claude/settings.json`의 Stop 훅 프롬프트는 `sessions/*/` 경로를 언급하지만, 실제 세션 폴더는 저장소 루트의 `<YYYY-MM-DD>-<주제>/`에 생성됩니다.
- **훅의 한계**: PreToolUse 훅 4종은 파일 경로와 키워드·도메인 개수만 확인하는 프록시이며, 내용의 실제 타당성은 규칙 4 적대적 검증과 Stop 훅이 보조합니다.
- **도구 경계**: Exploding Topics 작업은 Playwright MCP만 사용하고 `https://ko.semrush.com/app/exploding-topics/` 밖으로 나가지 않습니다. SparkToro는 `create_report`와 Help Hub 무료 예시 리포트 사용이 원칙적으로 금지되며, 두 금지 모두 사용자 명시 승인이 있을 때만 예외입니다.
- **스킬 출처**: 대부분의 마케팅 스킬은 `coreyhaines31/marketingskills`에서 가져왔으며 출처와 해시는 `skills-lock.json`에 기록되어 있습니다.
