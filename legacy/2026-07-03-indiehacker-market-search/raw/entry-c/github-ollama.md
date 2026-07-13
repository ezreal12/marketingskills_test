# Raw backup — GitHub scan: ollama/ollama

Method: GitHub REST search API (`api.github.com/search/issues`, unauthenticated). Queries:
`repo:ollama/ollama type:issue state:open` sorted by reactions and comments, plus keyword-scoped searches
(`npu in:title`, `quantization in:title`, `OOM in:title`, `vram in:title`). Bodies fetched via
`api.github.com/repos/ollama/ollama/issues/{n}`. Access date: 2026-07-03.

Total open issues in repo at scan time: 2,376.

---

## Theme 1 — On-device NPU support: unmet across virtually every hardware vendor (narrow skill: edge-serving)

This is the single strongest cross-vendor recurring theme found in the entire scan. A dedicated title search
for `npu in:title` on open issues returned **14 independent issues**, each for a different NPU vendor/chip
family, spanning March 2024 through May 2026, none resolved:

- **#5186 — "AMD Ryzen NPU support"** — https://github.com/ollama/ollama/issues/5186
  Opened 2024-06-20, last activity 2026-04-20. 157 reactions, 60 comments.
  Excerpt: "Do you will to add AMD Ryzen NPU support to Ollama on Linux and Windows? ... AMD Ryzen NPU driver
  for Linux is already available on Github: https://github.com/amd/xdna-driver.git" — i.e. the low-level
  driver exists, but there's no ollama/llama.cpp-side integration.

- **#11199 — "Request for Support of AMD Ryzen AI Platform NPU"** — https://github.com/ollama/ollama/issues/11199
  Opened 2025-06-25 (a full year after #5186, i.e. the same ask resurfacing independently), last activity
  2026-04-18. 152 reactions, 56 comments.
  Excerpt: "AMD has provided an initial implementation in their open-source project [RyzenAI-SW]... based on
  community feedback, this implementation may still have room for improvement in terms of performance and
  usability... different platforms support varying quantization precisions: STX (e.g., HX370) supports both
  W8A16 and W4ABF16, PHX (e.g., 7840HS), HPT (e.g., 8845HS) support W4ABF16, but NOT W8A16." — this issue
  explicitly ties the NPU-support gap to quantization-format compatibility per chip, i.e. it needs someone
  with both quantization AND edge-serving expertise to solve well, not just a generic driver binding.

- **#3004 — "Does ollama support accelerated running on npu?"** — https://github.com/ollama/ollama/issues/3004
  Opened 2024-03-08, last activity 2025-12-20. 108 reactions, 32 comments. (Intel Ultra NPU.)

- **#5747 — "Support to Intel NPU by Intel NPU Acceleration Library"** — https://github.com/ollama/ollama/issues/5747
  Opened 2024-07-17, last activity 2026-05-16 (still getting activity ~2 years later). 98 reactions, 33 comments.
  Excerpt: "There is already a library for this https://github.com/intel/intel-npu-acceleration-library and i.e.
  for Phi-3 is great. I am sure that NPUs will be everywhere, and they will be a viable alternative to CUDA
  and Nvidia GPUs."

- **#5360 — "Support for Snapdragon X Elite NPU & GPU"** — https://github.com/ollama/ollama/issues/5360
  Opened 2024-06-28, last activity **2026-07-01** (2 days before this scan — actively discussed right now).
  81 reactions, 43 comments. Excerpt: "I just got a Microsoft laptop... Snapdragon X Elite, NPU, Adreno GPU...
  But I found that NPU is not running when using Ollama."

- Also found, same theme, lower individual signal but confirming breadth across vendors: #5001 "please add
  support for rk3588 NPU" (Rockchip, 27 reactions), #15393 "Add Rockchip NPU support" (23 reactions, opened
  2026-04-07 — i.e. Rockchip request resurfaces again ~2 years after #5001), #8281 "Running ollama on Intel
  Ultra NPU or GPU", #8661 "Will Ollama run on the NPU(ANE) of Apple M silicon?", #3498 "Teflon (Mesa) NPU
  delegate support", #5315 "Support for Ascend NPU hardware" (Huawei), #9899 "add hiascend atlas 300i duo npu
  support", #9268/#15917 similar Rockchip/Intel duplicates.

**Repeats elsewhere:** Yes — this is the strongest, broadest-vendor-coverage recurring theme in this entire
scan (AMD, Intel, Qualcomm/Snapdragon, Rockchip, Apple ANE, Huawei Ascend all independently requested, 14
total open issues). Confirms the same gap found in llama.cpp Theme 1. Directly maps to the narrow edge-serving
skill anchor — a wrapper/adapter layer (or a hosted service that auto-selects/optimizes quantized models per
NPU vendor) is a plausible product; cloud-hosted competitors structurally cannot address this (it's inherently
an on-device problem).

---

## Theme 2 — VRAM/memory estimation and detection is unreliable, causing OOM/silent-CPU-fallback (narrow skill: edge-serving + quantization)

Title search `vram in:title` returned 45 open issues; multiple independent, unresolved reports converge on
"users can't reliably know or control how much VRAM a (quantized) model + context length will need before/while
running it":

- **#3166 — "Please add the memory requirement estimate if run with cpu and vram request for run with GPU for
  each model in model list"** — https://github.com/ollama/ollama/issues/3166
  Opened 2024-03-15, last activity 2026-03-23 (open 2 years). 10 reactions, 4 comments.
  Excerpt: "I want to know if my computer can support the model or not, but currently no one can tell me...
  All users had to download each model and test, this will be a big waste of resources."

- **#9774 — "Estimate of VRAM needs based on context length and quantization"** — https://github.com/ollama/ollama/issues/9774
  Opened 2025-03-14, last activity 2025-05-10. 4 reactions, 3 comments.
  Excerpt: "It would really help to know what is the VRAM necessary to load and run the models... The needs
  are enormous when larger context window is set... this also depends on quantization of the model."

- **#12353 — "Feature Request: Auto-size num_ctx to a user VRAM budget (and recalc on model switch)"** — https://github.com/ollama/ollama/issues/12353
  Opened 2025-09-20. 6 reactions, 0 comments.
  Excerpt: "Right now, users must guess a safe num_ctx. If it's too high, VRAM overflows and Ollama may slow
  down or fall back to CPU, with no clear feedback. A --fit-vram option would auto-size context length to stay
  within GPU memory... This prevents silent CPU fallback... removes trial-and-error for users."

- **#10128 — "Incorrect VRAM estimation"** and **#13677 — "AMD GPU incorrect VRAM-detection"**
  (https://github.com/ollama/ollama/issues/10128, https://github.com/ollama/ollama/issues/13677)
  #13677 opened 2026-01-11, last activity **2026-07-03** (today). Excerpt: "My system is using an AMD 780m
  iGPU with 16GB VRAM allocated in bios, running with vulkan. However ollama always sets available VRAM only
  to about 8GB... VRAM detection was supposedly fixed with #13196, but clearly it is not!" (i.e. a prior fix
  attempt already failed, bug persists).

- Also same theme: **#16462 — "AMD Strix Halo VRAM Detection Regression in Ollama 0.30+ (Container
  Deployment)"** (opened 2026-06-03, 25 comments — a regression of the same underlying detection problem);
  **#4809 — "Add information on RAM and VRAM requirements of model quantization in library"** (2024-06-04).

**Repeats elsewhere:** Yes — at least 7 independent issues (#3166, #9774, #12353, #10128, #13677, #16462,
#4809) spanning Mar 2024 to Jul 2026 (today), all converging on the same underlying gap: no reliable
tool/feature to predict or correctly detect VRAM needs for a given (quantized model x context length x GPU/NPU
vendor) combination, leading to wasted downloads, OOM crashes, or silent CPU fallback. This is a very concrete,
buildable product angle (a memory/VRAM sizing calculator or pre-flight checker for local LLM deployment) that
squarely needs quantization + edge-hardware expertise.

---

## Theme 3 — KV-cache quantization: correctness/perf problems (narrow skill: quantization) — cross-confirms llama.cpp Theme 4

- **#8158 — "IBM Granite MoE & Dense-2b is very slow when KV Cache quantization is enabled"**
  https://github.com/ollama/ollama/issues/8158 (opened 2024-12-18, 2 reactions, 8 comments)

- **#11619 — "Context size above 512K breaks flash attention and KV cache quantization"**
  https://github.com/ollama/ollama/issues/11619 (opened 2025-08-01, 7 comments)

- **#10794 — "Support differentiated quantization of the KV cache"**
  https://github.com/ollama/ollama/issues/10794 (opened 2025-05-21) — feature request for per-tensor/mixed
  precision KV-cache quantization (finer control than today's uniform quant).

- **#15051 — "native ollama-go-engine: TurboQuant+RotorQuant implementation"**
  https://github.com/ollama/ollama/issues/15051, opened 2026-03-25, last activity 2026-06-01. **290 reactions,
  69 comments** — 3rd-highest-reacted open issue in the whole repo. Body links directly to Google's TurboQuant
  research blog and an arXiv paper (2504.19874), mirroring the identical #20977 TurboQuant ask independently
  filed on llama.cpp around the same date (2026-03-25) — i.e. this is the same underlying unmet demand
  appearing near-simultaneously in both flagship OSS inference projects.

**Repeats elsewhere:** Yes, and also cross-project: the TurboQuant ask (#15051 here, #20977 in llama.cpp) is
the same feature request landing independently in two different major repos within days of each other,
confirming this is a real, broad unmet demand rather than a single vocal user. Combined with #8158/#11619
(correctness/perf bugs in existing KV-cache quantization) this mirrors llama.cpp's Theme 4 closely.

---

## Lower-priority / broad-skill findings (noted, not prioritized)

- **#7865 — "Model Context Protocol (MCP) support"** — https://github.com/ollama/ollama/issues/7865, opened
  2024-11-27, 218 reactions, 60 comments. High signal but maps to the broad/commodity "LLM agent development"
  skill, not the narrow quantization/edge-serving anchor — noted per instructions but deprioritized.
- **#5800 — "Enable speculative decoding"** — https://github.com/ollama/ollama/issues/5800, opened 2024-07-19,
  63 reactions/64 comments. Serving-perf feature; touches edge-serving tangentially (speeds up local
  inference) but is more of a general inference-engine feature most cloud providers already have — medium
  priority, not written up as a standalone candidate.
- Multi-file GGUF import (#5245), reranking models (#3368), rate-limiting downloads (#2006), MLX backend
  (#1730) — high-reaction but general-purpose product/UX requests not specific to the narrow anchor; not
  pursued further in this scan.

## Notes on search coverage

- GitHub Discussions were not queried (GraphQL rate-limited to 0/hr unauthenticated in this environment) — see
  gaps log.
- Given rate limits (10 search calls/min unauthenticated), keyword searches were prioritized toward
  npu/vram/quantization/OOM rather than exhaustively covering every possible keyword (e.g. "battery",
  "offline", "privacy" were not separately queried) — noted as a coverage gap.
