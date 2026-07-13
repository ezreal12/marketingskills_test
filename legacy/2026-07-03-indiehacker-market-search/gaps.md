# Gaps / 미확인 체크리스트 — 2026-07-03 인디해커 시장기회 리서치

규칙 1: 접근 실패한 모든 사이트/자료를 아래 형식으로 기록한다.
```
- [ ] URL/검색쿼리 — 조사 목적 — 실패 사유 — YYYY-MM-DD
```

## 접근 실패 목록

- [x] ET Meta Trends 카드 6개(226개 중) — slug 확인 — **재조사 성공**(Playwright로 라이브러리 페이지 재방문, ET는 규칙6-1에 따라 browsermcp 대신 Playwright 사용 — 크로스오리진 iframe 구조) — 원래 파싱 스크립트가 heading과 sibling link 요소를 잘못 매칭했던 것으로 확인, 6개 전부 slug 실재: natural-anti-inflammatories / skin-barrier-strengthener / ai-protection / home-decor / viral-hair-protection / coffee-accessories — raw/et-stage0/gaps-a.md도 동일하게 갱신 — 2026-07-03
- [x] r/LocalLLaMA 의사/엔터프라이즈 프라이버시 패턴 심층조사 — Playwright 봇차단 대신 browsermcp로 재시도 성공 (2년간 12+게시물, 13게시물 각각 재확인) — 2026-07-03

## 방법론적 갭 (실행 전 사전 체크, §6-3 "후보 소싱 전 필수 사전 체크")

- [x] 입구 C-4 앱스토어 리뷰마이닝 범위 협소, 특히 Page Assist(Chrome) — **재조사 완료**: 오케스트레이터가 Playwright+WebFetch(hl=en/de)로 직접 추가 재방문, 총 12개 리뷰 확보했으나 3건 이상 반복되는 단일 불만 패턴 여전히 미발견 — "조사범위 협소"가 아니라 "이 익스텐션 자체의 서술형 리뷰 절대량이 적어서"로 결론 재확인. 상세: raw/entry-c/gaps-c-4-appstores.md
- [x] Playwright MCP 동시세션 탭 충돌 — 접근실패 아닌 프로세스 관찰사항(재시도 대상 아님) — 발생 시점에 매 네비게이션 후 URL 검증으로 이미 완화 조치 적용해 데이터 오염 없이 처리 완료(규칙4 검증에서도 오염 없음 확인됨). 향후 세션을 위한 운영 노트로만 유지.
- [x] Shopify SmartBot Clovermead 표본 1건(프라이버시 우려) — **재시도 실패: 대체 출처(taranker.com 403, shopify-spy.com 미표시, sort_by=oldest 미발견) 전부 소진** — 개별신호(비확정)로 최종 종결, 추가 앱 발굴은 별도 본조사 규모라 이번 세션 범위 밖으로 이월(Stage1/2 갭). 상세: raw/entry-c/gaps-c-4-appstores.md
- [x] Chrome Web Store Page Assist(로컬 AI UI) 표본부족 — 위 첫 줄과 동일 재조사로 종결(12개 리뷰 확인, 반복패턴 없음)
- [x] Zapier Candidate 1(오토조인 프라이버시 마찰, 18DP)의 표본 구성 캐비엇 — candidates.md/decisions.md에 이미 명시적으로 전파·기록 완료(규칙4 라운드1에서 처리) — 추가 조사 불요, 문서화 완료 상태로 종결
- [ ] (규칙4 라운드6 롤업) C-2 Candidate 3(폰/모바일 배터리 마찰) 독립 DP 2건뿐(§4-2-4 기준 5개 미달, 둘 다 규칙4 라운드6에서 URL·원문 확인 완료) — 재시도 실패: 세션 내 추가 폰/모바일 전용 스레드 발굴 시도 안 함(시간상 이번 라운드에선 기존 2건 검증만 완료) — Stage1/Method D 진입 전 추가 DP헌팅 필요, 상세는 raw/entry-c/gaps-c-2-community.md 참조
- [x] (규칙4 라운드8 롤업) G2.com Fireflies.ai 리뷰 — 원래 "HTTP 403(WebFetch)"로 종결 처리됐던 게 규칙2 위반(browsermcp/대체 브라우저 재시도 없이 방치)이었음을 라운드8에서 지적받음 — **재시도 성공(Playwright)**: 751개 리뷰, 별점분포 5★695/4★34/3★6/2★3/1★13(1-3점 22개) 확보, TrustRadius도 접근 성공(9.4/10, 32리뷰). **재시도 실패: 개별 1-3점 리뷰 원문 10개 이상 완독은 이번 라운드 시간 내 미완료**(별점필터 UI클릭 실패, 집계수치만 확보) — candidates 파일 갱신은 보류(§4-2-4 최소깊이 미충족 상태를 candidates에 반영 안 함으로써 방치 방지), Stage1/2 진입 전 후속 딥다이브 필요. Trustpilot은 아예 미시도로 남음. 상세: raw/entry-c/gaps-c-4-appstores.md
