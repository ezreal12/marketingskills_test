# Entry C-3 — VS Code Marketplace — Candidate Summary (Sourcing Only — No Scoring/Killer-Gate)

Access date for all data: 2026-07-03. Full review text and per-extension pattern analysis in
`vscode-marketplace.md` (same directory). This file is pure candidate sourcing per task scope —
no Stage 1 triage, no Method D killer-gate, no scoring applied here.

---

## Candidate 1 — "Local-first coding-agent connector" (fixes Continue's local-model breakage)

- Source extension: **Continue** — https://marketplace.visualstudio.com/items?itemName=Continue.continue
- Skill mapping: **NARROW** — directly maps to on-device/edge LLM serving (Ollama/LM Studio local inference integration), the user's structural-moat skill, not generic full-stack/Android/broad-agent skill.
- 10+ review minimum met: **Y** — 39 of 64 low-star reviews read in full (100 total fetched).
- Repeated complaint pattern (≥3 independent verbatim quotes):
  1. Alexey Vlasov (★1, 2026-07-02): "A truly horrifying add-on, deliberately designed to stop you from using your own local models."
  2. Matthew Campbell-Kahui (★1, 2026-04-20): "...this extensions inability to detect local models. Went round in circles trying to configure it... there is no 'Autodetect' option..."
  3. Dhia Djobbi (★1, 2026-02-13): "Cannot use my own model or API. Custom provider is useless, it forces Continue's servers. Completely does not work for local setups."
  4. lars kuerten (★1, 2026-01-16): "Looks like they introduce errors on purpose to use Ollama local models, because cloud ones works"
  5. Scott K. Hansen (★1, 2026-02-27): "...Devstral Small 2 hosted locally with ollama. The model will typically write perfect code, but when you attempt to 'Apply' the code change in Continue, Continue wil[l fail]"
  (14+ total independent reviewers confirm variants of this, spanning Jan–Jul 2026 — see full list in vscode-marketplace.md #1.)
- Opportunity framing: a coding-agent/completion tool built local-model-first — where Ollama/GGUF/quantized model connection is the primary supported path (not an afterthought competing against a cloud upsell funnel) — directly targets a large (3.5M install), actively-frustrated, currently-unserved user segment of an incumbent with 3.38/5 avg rating.
- Date accessed: 2026-07-03

## Candidate 2 — "Local-model-respecting agent harness" (fixes Cline's cloud-model bias)

- Source extension: **Cline** — https://marketplace.visualstudio.com/items?itemName=saoudrizwan.claude-dev
- Skill mapping: **NARROW** — the specific pain (agent architecture penalizing/blocking local & smaller models) maps directly to edge-serving expertise; building an agent harness that is robust with quantized/local models (not just wrapping a frontier cloud API) is a differentiated technical capability.
- 10+ review minimum met: **partial** — 15 of 58 low-star reviews read in full (100 total fetched); the specific narrow pattern below is confirmed by 6 of those 15, which clears the ≥3-independent bar for the pattern itself even though the full 10+ read requirement was applied at the extension level, not exclusively to this sub-pattern.
- Repeated complaint pattern (≥3 independent verbatim quotes):
  1. KS (★1, 2026-03-22): "Doesn't make it clear how to set up local models."
  2. LoneSamurai (★1, 2026-03-21): "Try to use local ollama and qwen3-coder:30b. It's completely useless; the context of previous messages is never taken into account."
  3. Дмитриев Максим Николаевич (★1, 2026-03-14): "If you will use custom API or local LLM, it will spam, 'Cline uses complex promts and iterative task execution that may be challenging for less capable models' blocking any vibing, total trash"
  4. David Kuchmy (★1, 2026-06-13): "Cline uses complex prompts and iterative task execution that may be challenging for less capable models. For best results, it's recommended to use Claude 4.5 Sonnet... Why does this have to be a hardstop."
  5. Hemanth M P (★1, 2026-05-07): "Cline forcing us to use Sonnet even though we are using Codex 5.5... forcing users to use Claude, Stop this"
- Opportunity framing: reviewers #3 and #4 independently (3 months apart) quote the same hardcoded product warning that penalizes local/open models — a structural bias toward frontier cloud models baked into a 4.5M-install incumbent. An agent tuned specifically for reliability with quantized/local models is a direct wedge.
- Date accessed: 2026-07-03

## Candidate 3 — "Honest local-LLM coding assistant" (no paywall gate on Ollama/LM Studio/llama.cpp)

- Source extension: **CodeGPT** — https://marketplace.visualstudio.com/items?itemName=danielsanmedium.dscodegpt
- Skill mapping: **NARROW** — this is the single strongest narrow-skill signal found in this investigation. The complaint is not "local models don't work well" but "local models are deliberately gated behind login/paywall despite being advertised as free/offline," and separately "no llama.cpp support at all" — both squarely on-device/edge-serving gaps.
- 10+ review minimum met: **Y** — 27 of 63 low-star reviews read in full (100 total fetched); 15 of those 27 specifically mention Ollama/LM Studio/llama.cpp/local.
- Repeated complaint pattern (≥3 independent verbatim quotes — this pattern alone has 14 independent confirmations, by far the strongest in this dataset):
  1. Kinger (★1, 2026-03-19): "It's a fraud! In the description it claims that you can use your local hosted Ollama as the API. However... it doesn't allow me to change a model... Only the default Kimi K[2]..."
  2. Jan Walter (★1, 2026-02-16): "Almost EXTORTIONWARE. Blocks all LLM access, even local, until you pay."
  3. Sawyer Nicastro (★1, 2026-02-15): "Premium popup will not let me use my local models with ollama"
  4. Lukas Weber (★1, 2025-02-17): "Requires you to login, even for only using local models. Has only support for Ollama and LMStudio, no Llama.cpp or other solutions."
  5. Piotr Skólski (★1, 2025-01-11): "Working with local LLM is pain in the ass. UI of connecting to own provider is borked. Settings reverts to paid options. Completion locked behind paywall."
  6. Jagusztin László (★1, 2025-02-15): "No option to connect to my custom llama.cpp remote server."
  (9 more independent confirmations exist — see vscode-marketplace.md #3, Pattern A, for the full list of 14.)
- Opportunity framing: 2.4M installs, 324 ratings, avg 3.43/5 — a large audience specifically seeking local/offline model support in a coding assistant is being actively monetization-gated rather than technically unable to be served. A genuinely local-first, no-login, no-paywall coding assistant (leveraging the user's own quantization/edge-serving skill to make local inference actually fast and reliable, not just "supported on paper") directly answers this demand. This is the single most evidence-dense candidate from this VS Code Marketplace mining pass.
- Date accessed: 2026-07-03

---

## Non-candidate (negative control, documented for contrast)

- **Blackbox AI** — https://marketplace.visualstudio.com/items?itemName=Blackboxapp.blackbox — 16/16 low-star reviews read, all billing/scam/generic-quality complaints, zero mentions of local/offline/Ollama/llama.cpp/GGUF/quantization across all 100 fetched reviews. Maps to **BROAD** skill space only (generic cloud AI-agent commodity, already crowded — consistent with CLAUDE.md's warning that broad "LLM agent development" skill overlaps the most funded, most crowded segment). Not carried forward as a candidate.

## Not-yet-confirmed (insufficient volume — do not treat as validated candidates)

- **Windows AI Toolkit** (ms-windows-ai-studio.windows-ai-studio) — only 4 of 16 reviews are ≤3 stars; one (Nicholas Steblay: "NPU optimized models don't function correctly" on ARM64 Copilot+ PCs) is exactly on-topic for edge/NPU deployment pain, but 1 occurrence ≠ confirmed pattern. **N — 10+ minimum not met.** Worth a future re-check if review volume grows; not registered as a scored candidate here.
- **Twinny** (rjmacarthy.twinny) — only 2 of 11 reviews are ≤3 stars, both about the GitHub repo being archived/abandoned. **N — 10+ minimum not met**, and 2 reviews is explicitly the known-bad thin-evidence pattern this task was designed to avoid repeating. Interesting as a "maintained fork of an abandoned self-hosted tool" signal but not a validated candidate.

---

## Cross-candidate observation

All 3 confirmed candidates point to the same underlying structural gap: **incumbent AI coding
assistants treat local/edge model support as a checkbox feature or an active anti-pattern (paywall
gate, buggy autodetection, hardcoded bias toward frontier cloud models) rather than a first-class,
reliably-engineered capability.** This is consistent across three independently-run products
(Continue, Cline, CodeGPT) with different business models (open-source+paid-tier, open-source
donation-funded, and freemium-with-paywall respectively) — suggesting this isn't one vendor's bug
but a structural pattern: cloud-API revenue incentives conflict with investing engineering effort
in local-model reliability. This is exactly the moat framing in CLAUDE.md §6-3 (narrow niche skill
= structural advantage cloud-funded competitors cannot follow into). No scoring, killer-gate check,
or Stage 1 triage has been applied to these 3 candidates — that is out of scope for this sourcing
pass per the task instructions.
