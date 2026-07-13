# Entry C-3 — VS Code Marketplace Review Mining — Progress Log

Method note: used VS Code Marketplace public Gallery API directly via curl (reviews endpoint +
extensionquery statistics endpoint) rather than scraping rendered HTML — same underlying data the
marketplace UI displays. All timestamps below are real (`date` command), recorded during this
session on 2026-07-03.

- [x] Search marketplace for candidate extensions (ollama/local LLM/llama.cpp/GGUF/quantization/offline copilot terms) — 완료 — backup: (search results captured inline above, no dedicated file) — 2026-07-03 20:35
- [x] Continue (Continue.continue) — 완료 (39 of 64 low-star reviews read in full; 100 total reviews fetched) — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/vscode-marketplace.md#1-continue — 2026-07-03 20:37
- [x] Cline (saoudrizwan.claude-dev) — 완료 (15 of 58 low-star reviews read in full; 100 total reviews fetched) — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/vscode-marketplace.md#2-cline — 2026-07-03 20:37
- [x] CodeGPT (danielsanmedium.dscodegpt) — 완료 (27 of 63 low-star reviews read in full; 100 total reviews fetched) — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/vscode-marketplace.md#3-codegpt — 2026-07-03 20:37
- [x] Blackbox AI (Blackboxapp.blackbox) — 완료 (all 16 low-star reviews read in full — negative control, no narrow pattern found) — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/vscode-marketplace.md#4-blackbox-ai — 2026-07-03 20:37
- [x] Windows AI Toolkit (ms-windows-ai-studio.windows-ai-studio) — 완료 BUT flagged insufficient volume (only 4 of 16 total reviews are ≤3 star; all 4 read) — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/vscode-marketplace.md#5-windows-ai-toolkit — 2026-07-03 20:37
- [x] Twinny (rjmacarthy.twinny) — 완료 BUT flagged insufficient volume (only 2 of 11 total reviews are ≤3 star; both read) — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/vscode-marketplace.md#6-twinny — 2026-07-03 20:37
- [x] llama-vscode (ggml-org.llama-vscode) — checked, 0 of 6 total reviews are ≤3 star (all 5-star) — not investigated further, no complaint data exists — logged in gaps — 2026-07-03 20:36
- [x] TabbyML (TabbyML.vscode-tabby) — checked, only 1 of 12 total reviews is ≤3 star — not investigated further (insufficient volume) — logged in gaps — 2026-07-03 20:36
- [x] Write candidates-c-3-vscode.md summary — 완료 — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/candidates-c-3-vscode.md — 2026-07-03 20:40
- [x] Write gaps-c-3-vscode.md — 완료 — backup: /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/gaps-c-3-vscode.md — 2026-07-03 20:40

## Summary counts
- Extensions investigated total: 8 (Continue, Cline, CodeGPT, Blackbox, Windows AI Toolkit, Twinny, llama-vscode, TabbyML)
- Extensions meeting the 10+ review reading bar: 4 (Continue, Cline, CodeGPT, Blackbox)
- Extensions with confirmed 3+ independent repeated-complaint pattern: 3 (Continue, Cline, CodeGPT) — all narrow-skill relevant (local model integration pain)
- Extensions with no narrow pattern found (negative control): 1 (Blackbox — broad billing/quality complaints only)
- Extensions flagged insufficient review volume (documented as limitation, not scored as confirmed): 3 (Windows AI Toolkit, Twinny, llama-vscode) + 1 additional checked-only (TabbyML)

## 재료 추적표 (규칙 5-5)

| 이 단계에서 수집한 재료 | 개수 | 다음 단계(candidates-c-3-vscode.md)에 실제로 넘겼나? | 안 넘겼다면 사유 |
|---|---|---|---|
| Continue 낮은별점 리뷰 (읽음) | 39 | Y | — |
| Cline 낮은별점 리뷰 (읽음) | 15 | Y | — |
| CodeGPT 낮은별점 리뷰 (읽음) | 27 | Y | — |
| Blackbox 낮은별점 리뷰 (읽음, 전수) | 16 | Y (부정 대조군으로 명시) | — |
| Windows AI Toolkit 낮은별점 리뷰 (읽음, 전수) | 4 | N | 10개 미만이라 확정 후보로 등록하지 않음 — vscode-marketplace.md에 한계로만 기록, candidates 파일에는 "미확정" 각주로만 언급 |
| Twinny 낮은별점 리뷰 (읽음, 전수) | 2 | N | 10개 미만이라 확정 후보로 등록하지 않음 — vscode-marketplace.md에 한계로만 기록, candidates 파일에는 "미확정" 각주로만 언급 |
| llama-vscode 전체 리뷰 (6개, 전수 확인) | 6 | N | 낮은 별점 리뷰 자체가 0개 — 불만 마이닝 불가능, 조사 대상에서 제외하고 gaps에만 기록 |
| TabbyML 전체 리뷰 (12개, 전수 확인) | 12 | N | 낮은 별점 리뷰가 1개뿐 — 조사 대상에서 제외하고 gaps에만 기록 |
