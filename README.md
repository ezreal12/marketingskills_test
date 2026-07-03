# marketingskills_test

Claude Code 기반 마케팅 스킬 툴킷 + 인디해커용 시장기회 리서치 워크플로우 프로젝트.

## 프로젝트 구성요소

```
.
├── CLAUDE.md                  # 리서치 작업 규칙 (규칙 1~6) — 이 프로젝트의 핵심 지침 문서
├── .claude/
│   ├── settings.json           # 프로젝트 공유 설정 — 훅(hooks) 등 팀 전체 적용 설정
│   ├── settings.local.json     # 개인 전용 설정 (git 추적 제외)
│   └── skills/                 # 46개 마케팅 스킬 모듈 (SKILL.md + references/)
├── .agents/
│   └── product-marketing.md   # 제품/오디언스/포지셔닝 공통 컨텍스트
├── .mcp.json                   # MCP 서버 설정 (sparktoro, browsermcp, playwright)
├── skills-lock.json            # 스킬 출처·버전 잠금 파일
├── sessions/                    # 진행 중인 리서치 세션 (세션별 폴더, raw 백업 포함)
└── legacy/                      # 완료·아카이브된 과거 리서치 세션 (git 이력 보존)
```

### CLAUDE.md — 리서치 작업 규칙

`customer-research`·`competitor-profiling`·`deep-research`·시장조사류 작업을 수행할 때마다 적용되는 6개 규칙:

1. **접근 실패 체크리스트** — 열람 못 한 자료는 세션 파일에 규칙1 형식으로 기록
2. **browsermcp 재조사** — 규칙1 체크리스트를 실제 브라우저로 순차 재시도
3. **최신성 검증** — 모든 인용에 `(출처, YYYY-MM, 최신/오래됨/날짜미상)` 표기
4. **적대적 검증** — 매 페이즈 종료 시 신규 에이전트(fork 아님)로 PASS/FAIL 판정, PASS 없이는 다음 페이즈 진입 금지
5. **파일 백업 + 실시간 진행기록** — 서브에이전트·브라우저 작업은 raw 백업과 progress.md 갱신을 의무화 (5-5: 재료 추적표로 "수집만 하고 방치" 방지)
6. **도구별 프로세스** — Exploding Topics(ET)·SparkToro 각각의 세부 절차 + 백지상태 인디해커용 통합 워크플로우(6-3)

### `.claude/settings.json` — 자동 재발 방지 훅 (신규)

과거 세션(`legacy/2026-07-02-indiehacker-blank-slate/`)에서 두 가지 문제가 규칙4 적대적 검증 10라운드를 전부 통과하고도 끝까지 안 잡혔다:

- **소스 방치**: Meta Trends 83개 카드를 수집해놓고 다음 단계 입력에 안 넣어서 방치 (예: "MLOps Toolchain" 같은 관련성 높은 항목이 조사도 못 받고 사장됨)
- **스킬적합성 부재**: 최종 후보들의 "1인개발 적합성" 채점 근거가 사용자의 실제 특기(예: LLM 양자화·엣지서빙)와 연결된 적이 한 번도 없었음

두 문제 모두 검증 체크리스트(§4-2, 11개 항목)에 애초에 관련 항목이 없어서, 아무리 여러 번 검증해도 못 잡힌다는 게 원인이었다. 이를 위해 **agent 기반 `Stop` 훅**을 추가했다:

```json
{
  "hooks": {
    "Stop": [{
      "hooks": [{
        "type": "agent",
        "prompt": "...(sessions/*/ 파일 변경 감지 → candidates.md/progress.md/gaps.md 읽고 소스 방치·스킬적합성 두 가지 확인)...",
        "timeout": 120
      }]
    }]
  }
}
```

- **발동 시점**: Claude가 매 턴을 마칠 때(`Stop` 이벤트)마다 자동 실행.
- **동작**: 이번 턴에 `sessions/*/` 파일이 안 바뀌었으면 즉시 통과(`ok:true`, 비용 최소화). 바뀌었으면 서브에이전트가 실제로 candidates.md/progress.md/gaps.md를 읽고 (a) 수집된 소스가 다음 단계로 안 넘어간 게 있는지, (b) 생존 후보들의 스킬적합성 근거가 구체적인지 판단. 문제 발견 시 `ok:false` + 사유를 반환해 Claude가 계속 작업하도록 강제.
- **한계 (중요)**: `type: "agent"` 훅은 Claude Code 공식 문서상 **실험적(experimental)** 기능이며, `Stop` 이벤트는 매처(matcher)를 지원하지 않아 리서치와 무관한 턴에도 항상 발동한다(비용/지연 완화를 위해 훅 프롬프트 첫머리에서 자체적으로 조기 종료하도록 설계함). 또한 이 훅은 **보조 안전망**이지 CLAUDE.md 규칙 5-5(재료 추적표)·6-3 "0. 스킬적합성 사전 게이트"를 대체하지 않는다 — 두 문제의 근본 대응은 CLAUDE.md 본문 개정으로 이루어졌고, 훅은 그 위에 얹힌 자동 이중 점검이다.
- **설정 위치**: `.claude/settings.json`(프로젝트 공유, git 추적) — 팀 전체에 적용된다. 새로 추가된 훅이 실제로 반영되려면 `/hooks` 메뉴를 한 번 열거나 세션을 재시작해야 할 수 있다(파일 감시자가 세션 시작 이후 새로 생긴 설정 파일을 못 볼 수 있음).

### `.claude/skills/` — 마케팅 스킬 46종

`ab-testing`부터 `video`까지, 마케팅 업무 전 영역(광고·카피·CRO·이메일·SEO·프라이싱·리퍼럴 등)을 커버하는 스킬 모듈. `exploding-topics`·`sparktoro`는 트렌드/오디언스 리서치 전용 스킬로 CLAUDE.md 규칙 6과 직접 연동된다. 출처·버전은 `skills-lock.json`에 잠겨 있다(대부분 `coreyhaines31/marketingskills` 저장소 기준).

### `.mcp.json` — 연동 MCP 서버

| 서버 | 용도 |
|---|---|
| `sparktoro` | 오디언스 리서치 (HTTP, `mcp.sparktoro.com`) |
| `browsermcp` | 브라우저 재조사(규칙 2), 사용자 익스텐션 활성화 필요 |
| `playwright` | Exploding Topics Pro 조작 전용(규칙 6-1), 영구 프로필 `.playwright-mcp/`(git 추적 제외) |

### `sessions/` vs `legacy/`

- `sessions/<날짜>-<주제>/`: 진행 중인 리서치. `candidates.md`(후보 SSOT)·`progress.md`(실시간 진행기록)·`gaps.md`(접근실패/미해결 갭)·`decisions.md`(규칙4 검증 라운드 기록)·`raw/`(단계별 원본) 구조를 따른다.
- `legacy/`: 완료되어 아카이브된 세션. **새 세션은 이 폴더를 참조하지 않고 처음부터 시작한다**(CLAUDE.md 메모 지침).

## 시작하기

새 리서치 작업을 시작하려면 CLAUDE.md의 관련 규칙을 먼저 읽고, `sessions/<YYYY-MM-DD>-<주제>/` 폴더를 만들어 `progress.md`/`candidates.md`/`gaps.md`/`decisions.md`를 SSOT 원칙에 따라 분리해 시작한다.
