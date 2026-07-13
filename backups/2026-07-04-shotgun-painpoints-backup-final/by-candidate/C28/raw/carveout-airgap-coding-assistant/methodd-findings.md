# Method D 킬게이트 — 결합 카브아웃 "에어갭 전용 코드어시스턴트(로컬LLM연결+컨텍스트품질+zero-egress검증 통합)"

작업일: 2026-07-04. 도구: WebSearch만 (browsermcp/Playwright 미사용, 다른 서브에이전트 간섭 방지).
대상: C24+C27+C28 카브아웃 결합 신규 아이디어.

## 1. 에어갭 전용 코드어시스턴트 직접 겨냥 펀딩$10M+ 경쟁사

**Tabnine — 결정적 발견.** Tabnine(누적 펀딩 $102M, 2017~2023 5라운드, 최신 Series B 2023-11)이 "the only air-gapped AI software development platform for mission-critical engineering"라는 카피로 **정확히 이 결합 아이디어를 이미 자사 플래그십 포지셔닝으로 운영 중**이다.
- 블로그: "Tabnine Stands Alone: The Only Air-Gapped AI Software Development Platform for Mission-Critical Engineering" (tabnine.com/blog, 2026 게시 추정)
- "Code that's Secure, Reliable, and Mission-Ready" — 위성 payload, 미사일방어, 보안통신, 항공전자 소프트웨어 등 정부/국방 미션크리티컬 명시 타겟
- "no external data access, no cloud dependency, complete control over IP" — zero-egress 포지셔닝 그대로
- 출처: tabnine.com/blog/the-only-airgapped-ai-software-development-platform/ , tabnine.com/blog/ai-built-for-mission-critical-software-development/ , tabnine.com/blog/what-it-really-takes-to-be-air-gapped/ (날짜 불명확이나 2026 서비스 페이지, "최신" 취급)
- 펀딩: clay.com/dossier/tabnine-funding, tracxn.com — $102M 확인

**OutcomeOps.ai** — "single-tenant Context Engineering platform" 국방/항공/금융/헬스케어 대상, AWS GovCloud(ITAR) + 완전 air-gapped(no license phone-home, no external connectivity) 지원. 펀딩액은 검색으로 미확인(비공개 추정)이나 제품이 이미 이 정확한 포지셔닝으로 존재. 출처: outcomeops.ai/blogs/air-gapped-ai-coding-defense-aerospace (2026)

**AirgapAI(Iternal Technologies)** — 기존 C31 Method D에서 이미 확인: Intel 공식 파트너(builders.intel.com), Dell/AWS 파트너. 저비용 turnkey 에어갭 배포로 동일 공간에서 경쟁.

## 2. 정부/국방/금융 클라우드 인가(FedRAMP/IL5) 코드어시스턴트 벤더

**GitHub Copilot — 2026-04-13 공식 발표.** "Data residency (US + EU) and FedRAMP-authorized models now available in Copilot" — US 정부 고객 대상 모델 호스트/인프라가 FedRAMP Moderate 인가 획득, Copilot 자체도 GHEC-DR 인가 경로로 FedRAMP 인증 진행 중. Agent mode·inline·chat·PR summary 등 전체 기능이 정부고객에 지원됨.
- 출처: github.blog/changelog/2026-04-13-copilot-data-residency-in-us-eu-and-fedramp-compliance-now-available/ (2026-04, 최신)
- docs.github.com/copilot/concepts/fedramp-models
- 단, 이는 "완전 air-gapped(zero external egress)"가 아니라 "FedRAMP 인가 클라우드 리전"이라는 점에서 결합 아이디어의 zero-egress 요구와는 결이 다름 — 그러나 정부 조달 관점에서는 대체재로 작동(구매 담당자가 "이미 FedRAMP 인가된 Copilot"을 놔두고 신생 zero-egress 툴을 검토할 유인이 줄어듦).

**ibl.ai** — FedRAMP-High/IL4/IL5 대상 air-gapped AI 포지셔닝 확인 (ibl.ai/blog/air-gapped-ai-for-federal-agencies, 2026).

## 3. 빅테크 로드맵 겹침

- **GitHub/Microsoft**: 위 FedRAMP Copilot 발표 (2026-04) — 정부용 코드어시스턴트 로드맵 명시.
- **Google**: Google Distributed Cloud air-gapped (cloud.google.com/distributed-cloud-air-gapped) — 코드어시스턴트 전용은 아니나 정부/주권 클라우드 인프라 로드맵에 air-gapped 배포 옵션 존재, Gemini Code Assist가 이 인프라 위에서 구동 가능한 경로 존재(augmentcode.com 비교 아티클에서 "Tabnine vs Gemini Code Assist: Air-Gapped Deployment" 비교 대상으로 언급됨 — 즉 시장에서 이미 두 제품이 이 축으로 직접 비교되는 카테고리로 굳어짐).
- **DoD 수요 확인**: DefenseScoop(2026-02-26) "DOD wants AI-enabled coding tools for 'tens of thousands' of users" — 수요는 실재하나 이미 Tabnine/OutcomeOps/Copilot(FedRAMP)이 공급 경쟁 중.

## 결론: KILL

결합 아이디어("에어갭 전용, 로컬LLM연결+컨텍스트품질+zero-egress검증 통합 코드어시스턴트")는 Tabnine이 $102M 펀딩으로 정확히 이 포지셔닝("the only air-gapped AI software development platform for mission-critical engineering")을 이미 시장 리더로 점유하고 있어 Method D 킬 조건 충족. 추가로 OutcomeOps(GovCloud/air-gapped 전용 신생 경쟁사), AirgapAI(turnkey 저비용), GitHub Copilot(FedRAMP 클라우드 대체재), Google Distributed Cloud air-gapped(빅테크 인프라 로드맵) 4중 겹침.

## C24/C27/C28 단독킬과의 차이점

- C24(로컬LLM연결유틸) 단독킬 사유: MS Copilot의 **Ollama 네이티브 통합**(2026-03) + Cline/Cursor 초대형자본 — "연결 안정성"이라는 좁은 기능 단위에서의 경�쟁.
- C27(로컬모델 컨텍스트품질) 단독킬 사유: Tabnine($102M)/Codeium(Google DeepMind $2.4B 인수)/Supermaven(Cursor 인수) — "일반 코드 컨텍스트 품질"이라는 넓은 시장에서의 경쟁.
- C28(에어갭 egress감시) 단독킬 사유: CalypsoAI/HiddenLayer/Protect AI — "AI 보안 égress 모니터링 SaaS"라는 별도 보안카테고리 벤더와의 경쟁.
- **결합 아이디어 킬 사유는 이 셋과 다르다**: 개별 기능 단위 경쟁이 아니라, "에어갭+코드어시스턴트"라는 결합 그 자체를 이미 Tabnine이 정확히 동일한 문구("air-gapped mission-critical")로 자사 핵심 카테고리 포지셔닝으로 마케팅 중이라는 것 — 즉 개별 재료(C24/C27/C28)를 합쳐도 "새로운 백지 시장"이 아니라 "이미 시장 리더가 있는 기존 카테고리"에 그대로 들어가는 것으로 확인됨. C27 킬 당시 남겼던 카브아웃 메모("에어갭/규제산업 특화 로컬 컨텍스트 도구 — C28 트랙과 통합검토 필요")가 실제로 검증해보니 Tabnine이 이미 이 통합을 상품화했다는 뜻.

## 더 좁은 카브아웃 검토

1. **독립 제3자 zero-egress 인증/감사 서비스 (벤더불문)**: Tabnine/OutcomeOps/Copilot 등 "우리 air-gapped입니다" 자기선언을 신뢰하지 않는 조달담당자를 위해, 실제 배포 환경에서 네트워크 트래픽을 캡처해 zero-egress를 독립 검증·인증서 발급하는 1회성 감사 서비스. 이는 코드어시스턴트를 만드는 게 아니라 "이미 있는 여러 벤더 중 뭘 선택할지"의 신뢰층을 파는 것 — Tabnine과 경쟁하지 않고 오히려 Tabnine 영업에 도움을 주는 포지션. 단, 이는 C28 카브아웃(1회성 zero-egress 컴플라이언스 인증 서비스)과 사실상 동일하며 이미 위 표에 "미검증(N)" 플래그로 등록돼 있음 — 신규 발견 아님, 재확인만 됨.
2. **법무 버티컬 특화 (C29 연장)**: candidates.md C29(법무업계향 온프레미스 LLM 배포)는 이미 Method D PASS 판정을 받음(Harvey/Legora 모두 클라우드, 온프레미스 경쟁사·로드맵 겹침 미확인). "에어갭 코드어시스턴트" 대신 "법무법인 전용 온프레미스 LLM(코드 아닌 문서/계약 리뷰)"으로 방향을 좁히면 Tabnine의 defense/aerospace 코드어시스턴트 시장과 겹치지 않을 가능성. 단 이는 이미 C29로 별도 등록돼 있어 "새 카브아웃"이 아니라 기존 PASS 후보를 재확인한 것.

**신규로 검증되지 않은 상태로 남길 카브아웃 없음** — 위 두 각도 모두 기존 candidates.md 항목(C28 카브아웃, C29)과 동일 각도로 흡수됨.
