# Entry C-3 — VS Code Marketplace — Gaps / Access Failures / Volume Limitations

- [x] llama-vscode (ggml-org.llama-vscode) — wanted to mine complaints about llama.cpp-based local completion — checked all 6 available reviews via Gallery API, 0 are ≤3 stars (all 5-star, praising offline/low-VRAM performance) — this is not an access failure, it is a genuine absence of negative-review data; resolved (no further action possible, no complaint pattern exists to mine) — 2026-07-03
- [x] TabbyML (TabbyML.vscode-tabby) — wanted to mine complaints about this self-hosted AI coding assistant — checked all 12 available reviews via Gallery API, only 1 is ≤3 stars ("Siempre responde lo mismo, aunque el código cambie" / "always answers the same thing even though the code changes") — insufficient volume to read 10+ or confirm any repeated pattern; resolved as a volume limitation, not pursued further — 2026-07-03
- [x] Windows AI Toolkit (ms-windows-ai-studio.windows-ai-studio) — only 4 of 16 total reviews are ≤3 stars — all 4 read in full (see vscode-marketplace.md #5) — one review (Nicholas Steblay, NPU-optimized model failures on ARM64 Copilot+ PCs) is exactly the narrow-skill-relevant failure mode sought, but 1 occurrence cannot clear the 3-independent-repeat bar — flagged as insufficient volume, not registered as a confirmed candidate — 2026-07-03
- [x] Twinny (rjmacarthy.twinny) — only 2 of 11 total reviews are ≤3 stars — both read in full (see vscode-marketplace.md #6) — both describe the same abandonment issue (GitHub repo archived, download certificate expired) but 2 reviews is explicitly the known-bad thin-evidence pattern called out in the task instructions — flagged as insufficient volume, not registered as a confirmed candidate — 2026-07-03

No true access failures occurred in this investigation — the VS Code Marketplace Gallery API
(`https://marketplace.visualstudio.com/_apis/public/gallery/publishers/{pub}/extensions/{ext}/reviews?count=N`)
returned clean JSON for every extension queried, so no fallback to WebFetch/WebSearch/browsermcp
was needed and no 403/429/5xx/robots/paywall/JS-render failures were encountered. All items above
are volume limitations (extension has genuinely few low-star reviews), not failures to access data
that exists.
