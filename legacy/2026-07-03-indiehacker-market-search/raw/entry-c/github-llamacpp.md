# Raw backup — GitHub scan: ggml-org/llama.cpp

Method: GitHub REST search API (`api.github.com/search/issues`, unauthenticated, 10 req/min) — `gh` CLI not
available in this environment (checked 2026-07-03). Queries: `repo:ggml-org/llama.cpp type:issue state:open`
sorted by reactions and by comments, plus keyword-scoped searches (OOM, android, quantization). Bodies fetched
via `api.github.com/repos/ggml-org/llama.cpp/issues/{n}` (core resource, 60 req/hr).
Access date: 2026-07-03.

Total open issues in repo at scan time: 696.

---

## Theme 1 — No dedicated on-device NPU/accelerator backend (narrow skill: edge-serving)

Recurring pattern: llama.cpp only has CPU/CUDA/Metal/Vulkan/ROCm backends; every major on-device NPU vendor
has its own separate, independent open feature request asking for a `ggml` backend, all unresolved, spanning
Nov 2024 → Apr 2026.

- **#10453 — "ggml : add ANE backend"**
  URL: https://github.com/ggml-org/llama.cpp/issues/10453
  Opened: 2024-11-22, last activity: 2026-05-10 (18 months open, still active). State: open. 85 reactions, 21 comments.
  Excerpt: "According to this [discussion], there is a new CoreML API and an ANE backend might be possible to
  implement with latest Apple software/hardware." (i.e. Apple Neural Engine — on-device inference accelerator
  on all modern iPhones/Macs — has no llama.cpp backend at all.)

- **#7772 — "ggml : add DirectML backend"**
  URL: https://github.com/ggml-org/llama.cpp/issues/7772
  Opened: 2024-06-05, last activity: 2026-02-25 (still open, still getting activity ~20 months later). 40 reactions, 20 comments.
  Excerpt: "It seems like DirectML supports the upcoming NPU-enabled chips for Windows machines... I don't
  think there is any other way to tap into this hardware, so we should explore if it possible to add this
  library as a backend in ggml in order to run stuff on the NPUs."

- **#21725 — "Feature Request: XDNA backend"**
  URL: https://github.com/ggml-org/llama.cpp/issues/21725
  Opened: 2026-04-10, last activity: 2026-06-24. 22 reactions, 15 comments.
  Excerpt: "Add a ggml backend for AMD XDNA NPUs (ggml-xdna)... AMD ships an NPU in every Ryzen AI laptop but
  there's currently no way to use it from llama.cpp. The existing options are: FastFlowLM — closed-source,
  only supports ~35 pre-compiled models, no community extensibility; AMD [proprietary tooling]." (i.e. the
  ONLY current alternative to open llama.cpp NPU support is closed-source vendor software with a tiny model allowlist.)

**Repeats elsewhere:** Yes — 3 independent issues (Apple ANE, Microsoft DirectML/Windows NPU, AMD XDNA),
opened by different users, 18 months apart, all still open with sustained comment activity. This is the same
underlying pain (no path to the on-device accelerator baked into modern consumer/laptop silicon) recurring
per-vendor. Directly maps to the quantization/edge-serving anchor skill — building/maintaining a NPU backend
or a wrapper tool that makes existing partial NPU support (e.g. via vendor SDKs) usable with llama.cpp models
is a structural-moat angle cloud-hosted competitors cannot replicate.

---

## Theme 2 — KV-cache / prompt-reprocessing correctness & performance bugs (narrow-ish: serving optimization)

Recurring pattern across independently-reported bugs, different models/backends/OSes, Feb 2025 → Jun 2026:
llama-server's context/session caching breaks, forcing full prompt reprocessing (slow, and on edge/local
hardware this is a much bigger tax than on a cloud GPU) or producing outright wrong output.

- **#22746 — "Eval bug: Qwen 3.6 27B forcing full prompt re-processing due to lack of cache data"**
  URL: https://github.com/ggml-org/llama.cpp/issues/22746
  Opened: 2026-05-06, last activity: 2026-06-30. 28 reactions, **96 comments** (2nd most-commented open issue in repo).
  Hardware: AMD RX 7800 XT (ROCm/HIP), Ryzen 7700x, 32GB RAM — a real consumer local-inference rig, not a
  server. Excerpt (from log output shown in issue): cache is dropped and llama-server re-processes the whole
  prompt from scratch every turn, wasting the local GPU's limited compute repeatedly in agentic/long-context
  workflows (user was running it as a coding-agent backend, "opencode as the harness").

- **#21831 — "Server forces full prompt re-processing on subsequent requests (SWA/recurrent memory error)"**
  URL: https://github.com/ggml-org/llama.cpp/issues/21831
  Opened: 2026-04-13, last activity: 2026-06-18. 25 reactions, 46 comments.
  Excerpt: "The llama-server fails to reuse the KV cache for subsequent requests in the same chat session. On
  the second request..., it forces a full prompt re-processing, logging: 'forcing full prompt re-processing
  due to lack of cache data (likely due to SWA or hybrid/recurrent memory)'. As a result, the model 'forgets'
  the conversation history. This occurs on different models (Qwen3.5 MoE, Gemma4 MoE), different llama.cpp
  versions (b8025, b8769), and even with minimal context (e.g., 45 tokens)."

- **#11970 — "Misc. bug: The KV cache is sometimes truncated incorrectly when making v1/chat/completions API calls"**
  URL: https://github.com/ggml-org/llama.cpp/issues/11970
  Opened: 2025-02-20, last activity: 2026-06-07 (open 16+ months). 0 reactions, 49 comments.
  Excerpt: "When using the llama-server and its Web UI, sometimes parts of the KV cache are truncated when
  they shouldn't be." Reproduced specifically on DeepSeek-R1 low-bit quantized ggufs (UD-IQ1_S, 2.22-bit) but
  NOT on smaller distilled/full-precision models — i.e. the bug is entangled with aggressive quantization +
  long reasoning traces.

- Related (not deep-dived, same theme, found in comments-sorted search): **#17284** — "Eval bug: Server Fails
  with HTTP 400 (Context Size Exceeded) Instead of Truncating Chat History" (opened 2025-11-15, 50 comments).

**Repeats elsewhere:** Yes — 4 independent issues, different reporters, different backends (HIP/CUDA/CPU),
different models (Qwen, Gemma, DeepSeek), spanning Feb 2025 to Jun 2026, all still open, all describing the
same class of failure (server-side context/KV-cache management breaking silently). This is a serving-layer
reliability gap, not a one-off bug — strong candidate for a "context-cache reliability/diagnostics layer"
product wrapping llama-server for self-hosted/edge users.

---

## Theme 3 — Memory blowup / OOM tied to context checkpoints and multimodal (mmproj) on edge-class hardware (narrow: edge-serving)

- **#21690 — "Eval bug: Checkpoints and MMProj on Gemma 4 consume abnormal amounts of RAM, leading to llama-server going OOM"**
  URL: https://github.com/ggml-org/llama.cpp/issues/21690
  Opened: 2026-04-09, last activity: 2026-06-11. 12 reactions, 48 comments.
  Hardware: RTX3090 24GB + 64GB RAM (a serious local rig, still not enough). Excerpt: "checkpoints
  (ctx-checkpoints) on llama-server are consuming enormous (and increasing) amounts of RAM, to a point that on
  a machine with 64GB of RAM (and 24GB of VRAM), the entirety of the RAM space can be reached in 4 to 5 full
  prompt processing of about 16K tokens each... Workaround: Setting '--ctx-checkpoints' to 1 or 0 with '-np 1'
  will prevent the server from going out of RAM." (i.e. users are manually disabling a caching feature to
  avoid crashing — a workaround, not a fix.)

- Related, smaller/newer, same OOM class found via title search `OOM`: #23244 (MTP model + ROCm, always OOM),
  #23371 (Qwen3.6-27B MTP long-context checkpoint retention raises VRAM, MTP+Vision can OOM), #24232 (MTP +
  Vision/multimodal causes OOM), #25145 (CUDA OOM when loading fully on CPU with `-dev none`).

**Repeats elsewhere:** Yes — 5 separate OOM issues opened between Apr and Jun 2026, converging on the same
sub-system (context checkpoints + multimodal/vision projector memory management), each from a different
user/hardware config. This is a resource-management gap that hits people running models on constrained local
hardware hardest (exactly the edge/on-device audience) — a monitoring/guard-rail tool (auto-tuning
ctx-checkpoints, warning before OOM, or a safer default) is a plausible narrow-skill product angle.

---

## Theme 4 — Quantization tooling gap + KV-cache quantization correctness bugs (narrow skill: quantization)

- **#20977 — "Feature Request: TurboQuant support"** (by far the highest-signal single issue found in this scan)
  URL: https://github.com/ggml-org/llama.cpp/issues/20977
  Opened: 2026-03-25, last activity: 2026-07-03 (i.e. active as of today). **581 reactions, 107 comments** —
  most-reacted open issue in the entire repo by a wide margin (2nd place has 85).
  Excerpt: "Google recently announced TurboQuant - a new quantization method which compresses KV cache using
  polar coordinates, shrinking memory requirements... This would allow to run bigger models on smaller
  hardware." A third-party fork (`mudler/llama.cpp:feat/turbo-quant`) already exists with a WIP implementation,
  and the reporter (not a maintainer) says "I'm literally playing with it with claude now" — i.e. even the
  requester is doing ad-hoc implementation work rather than maintainers landing it. Directly about
  memory-efficient KV-cache quantization for running bigger models on smaller/edge hardware.

- **#2783 — "llama : tool for evaluating quantization results per layer"**
  URL: https://github.com/ggml-org/llama.cpp/issues/2783
  Opened: 2023-08-25, last activity: 2025-12-25 (open for **over 2 years**, still getting activity). 8 reactions, 9 comments.
  Excerpt: "I think we should implement some better way to observe at which point of the inference the results
  start to deviate significantly between the classical and quantum[ized] models... a simple tool that takes as
  input 2 ggml exported graphs... prints detailed statistical information of the intermediate F32 results
  after each graph node... hoping with such tool to become an automated way of deciding which tensors require
  more bits than others." I.e. there is still no first-party tool to diagnose per-layer quantization error —
  people quantize somewhat blind today. Long-standing, unresolved, maintainer-acknowledged need.

- **#21915 — "Eval bug: gibberish on 2nd message with kv quantization unless restarted first"**
  URL: https://github.com/ggml-org/llama.cpp/issues/21915
  Opened: 2026-04-14, last activity: 2026-06-23. 0 reactions, 9 comments.
  Excerpt: "When running with `--cache-type-k 8_0 --cache-type-v 8_0`... the first message(s) are perfectly
  fine. But once a certain amount of generated(!) kv cache has been reached and a new message is sent, the
  model starts outputting gibberish and gets 'stuck'... The issue does not happen when omitting kv
  quantization." Confirms KV-cache quantization (used specifically to save memory on constrained/edge
  hardware) has real, reproducible correctness bugs today.

- Related, also open: **#24139 — "Research: KVarN (variance-normalized KV-cache quantization)"** (opened
  2026-06-04, 19 reactions, 7 comments — another independent, recent request for a better KV-cache
  quantization scheme, same family of ask as TurboQuant); **#6715 — "Feature request: Graphical GGUF viewer"**
  (opened 2024-04-17, 17 reactions, **49 comments**, still open — recurring want for tooling to inspect/compare
  quantized GGUF model internals, adjacent to the "no quant evaluation tool" gap in #2783).

**Repeats elsewhere:** Yes — at minimum 3 independent, unresolved requests for better KV-cache quantization
schemes (TurboQuant #20977, KVarN #24139, plus the general per-layer quant-eval tool #2783) plus a
correctness-bug report (#21915) confirming today's KV quantization is fragile. This is the single strongest
theme found in this scan for the narrow quantization anchor — 581 reactions on the top issue is an order of
magnitude above anything else in the repo.

---

## Notes on search coverage / what was NOT deep-dived (time-boxed)

- Android/mobile-specific open issues (`android in:title`) returned only 4 low-signal results (#8109, #25127,
  #23359, #23804) — reactions/comments too low to count as a strong repeated-pain theme on their own; noted
  here for completeness but not written up as a standalone candidate.
- GitHub Discussions (as opposed to Issues) were not queried — GraphQL API (needed for Discussions search) is
  rate-limited to 0 requests/hour for unauthenticated access in this environment; see gaps log.
