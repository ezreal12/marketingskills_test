# 축1 — 가치창출 워크플로우 & AI/자동화 (deep-research 결과)

- runId: wf_4ea1e3b2-c0b / taskId: w65v52icm
- 완료: 2026-07-05
- 통계: 6개 search angle, 20개 소스 fetch, 83개 클레임 추출, 25개 검증, 10 confirmed / 14 refuted / 1 unverified

## 핵심 요약
**주의: 아래는 검증 통과한 개별 사례 4~5건(대부분 N=1~2 자기보고)에서 관찰된 패턴이며, 솔로프레너 전반의 통계적 대표값이 아니다.** 확인된 사례들에서는 AI 코딩 에이전트(특히 Claude Code, ChatGPT/Grok, Cursor)를 자동완성이 아니라 개발 파트너로 쓰는 모습(아키텍처 결정·백엔드 로직·전체 기능 빌드까지 위임, "vibe-coding")이 관찰됐고, 창업자 본인은 검증자/QA 백스톱/고객 이슈 직접 대응자 역할로 남는 경향이 보인다. 일반 개발자 대상 대규모 설문(Stack Overflow, N≈49,000)에서는 완전 자율 vibe coding이 드물다(72%가 업무에 안 씀)는 것이 확인됐으나 — **이 설문은 솔로프레너 전용 통계가 아니라 일반 개발자 대상이므로 인디해커 인구에 적용하는 것은 외삽**이다. 솔로 창업자 사례에서도 프롬프트의 대부분은 탐색/디버깅이지 실제 커밋 이어지는 건 5% 수준(단일 창업자 N=1 추적). 병목이 "코드 생성"에서 "AI 산출물 검증"으로 이동했다는 논지는 여러 2026년 독립 기술 논평이 수렴하지만, 눈에 띄는 실패(고객지원 봇의 할루시네이션) 사례는 개별 창업자 2명(Shlomo, Gallagher)의 자기보고에 근거한다.

## Confirmed Findings
1. **Claude Code 등 AI 코딩 에이전트가 진짜 개발 파트너 역할** [medium]
   - 출처: indiehackers.com(Bikash, Cuneiform Chat, 4개월 솔로빌드), every.to 팟캐스트(Henrik Werdelin)
   - "코드베이스 전체를 읽고 아키텍처를 이해하며 프로덕션 코드를 작성" — N=1 자기보고 2건이 같은 패턴으로 수렴.

2. **AI를 위한 문서화(사람이 아닌 AI가 읽는 문서) 관행 등장** [medium]
   - 출처: indiehackers.com(Bikash)
   - `.claude/` 디렉터리에 ~30개 레퍼런스 문서(아키텍처 결정, 서비스 패턴, API 컨벤션) — "AI를 위한 문서, 사람을 위한 게 아니다"라고 명시.

3. **완전 자율 vibe coding은 여전히 드묾, 프롬프트 대부분은 탐색/디버깅** [high]
   - 출처: Stack Overflow 2025 Developer Survey(약 49,000명, 2025-12 발행), indiehackers.com(31일간 Claude Code 프롬프트 2,300개 추적)
   - 일반 개발자 72%가 "vibe coding은 내 업무의 일부가 아니다"라고 응답, 66%는 "거의 맞는데 아닌" AI 코드 수정에 더 많은 시간 소요. 솔로 창업자 사례: 추적한 프롬프트 중 5%만 커밋/PR로 이어짐. **주의: SO 설문은 일반 개발자 대상이지 솔로프레너 전용 통계 아님(외삽).**

4. **병목이 "코드 생성"에서 "검증/리뷰"로 이동** [medium]
   - 출처: developersdigest.tech(2026)
   - SRLabs, AddyOsmani "Agentic Code Review", 2026-06 arXiv 프리프린트 등 독립 출처들이 같은 결론("supervisor는 여전히 대부분 인간")으로 수렴.

5. **AI 운영에도 인간이 최종 백스톱** [high]
   - 출처: Fortune(2026-05-18, Base44 창업자 Maor Shlomo), PYMNTS(2026, Medvi 창업자 Matthew Gallagher)
   - Shlomo는 AI 고객지원 봇을 2주 만에 폐기(직접 고객 접점이 필요해서). Gallagher는 챗봇이 약가를 조작(할루시네이션)해 수동 정정 필요 — "모든 시스템 실패의 유일한 인간 백스톱". **주의: Medvi의 "1인 유니콘" 서사 자체는 다른 매체(Drug Discovery and Development)가 "매우 의심스럽다"며 FDA 경고 이력을 지적함 — 이 할루시네이션 일화 자체는 별개로 유효.**

## Refuted (기각 — 인용 금지)
- "인디해커는 제품은 자동화하면서 유통은 자동화 안 한다"류 정량 주장(2h/day, 520시간/년 등) — 기각
- "$500K/월 완전 자율 사업" — 기각
- Cursor/Claude Code/Bolt.new 특정 스택 비용($73-205/월), 업무단계별 툴 매핑 — 전부 기각 (superframeworks.com, nxcode.io — 근거박약/창작 추정)
- "Vibe CEO" 8시간 분할 루틴 — 기각
- Claude Code가 특정 개발자 업무의 80% 처리 — 기각
- "orchestration"(다중 에이전트+인간 체크포인트)이 효과적이라는 주장 — 기각

## Unverified (검증 인프라 오류로 미확정)
- Shlomo가 서버 상태 확인을 위해 2-3시간마다(야간 포함) 알람 설정 — rate limit으로 2/3 투표 실패, 판정 불가.

## 미확인/재조사 필요
- 솔로프레너의 실제 대표적 하루/주 루틴 — 검증 통과 근거 없음(관련 주장 전부 기각).
- 자동화 vs 수작업 경계의 교차-창업자 패턴 — 개별 일화 3건 외 일반화 근거 없음.
- Claude Code의 상대적 시장점유율(vs Cursor/Codex) — 확인 안 됨.
