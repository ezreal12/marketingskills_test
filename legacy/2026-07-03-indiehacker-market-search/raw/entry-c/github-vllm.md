# Raw backup — GitHub scan: vllm-project/vllm

Method: GitHub REST search API (`api.github.com/search/issues`, unauthenticated). Queries:
`repo:vllm-project/vllm type:issue state:open` sorted by reactions and comments, plus keyword-scoped searches
(`npu in:title`, `quantization in:title`). Bodies fetched via
`api.github.com/repos/vllm-project/vllm/issues/{n}`. Access date: 2026-07-03.

Total open issues in repo at scan time: 1,963. Title search `quantization in:title` → 40 open issues (very
high density vs. llama.cpp's 10 and ollama's 14 — vLLM's audience is more quantization-format-sensitive
because it's the production-serving engine of choice).

---

## Theme 1 — Cross-project convergence on next-gen KV-cache quantization (TurboQuant/RotorQuant/KVarN) (narrow skill: quantization)

This is the strongest cross-project triangulation found in the entire GitHub scan (all three repos):

- **#38171 — "[Feature]: Add TurboQuant Support for KV Cache Quantization"** — https://github.com/vllm-project/vllm/issues/38171
  Opened **2026-03-26**, last activity 2026-06-21. **252 reactions, 48 comments.**
  Excerpt: "TurboQuant is a novel online vector quantization method... 4-5× compression while maintaining
  model performance. The paper demonstrates TurboQuant achieving perfect recall on Needle-in-a-Haystack tests
  at 4× compression."
  **Cross-project match:** llama.cpp's #20977 (opened 2026-03-25, 581 reactions) and ollama's #15051 (opened
  2026-03-25, 290 reactions) are the *same* TurboQuant feature request, filed independently in all three
  flagship OSS inference projects within a **single day of each other**. This is not one vocal user — it's
  simultaneous, independent demand across the entire self-hosted LLM ecosystem.

- **#38291 — "[Feature]: Add Rotorquant support"** — https://github.com/vllm-project/vllm/issues/38291
  Opened 2026-03-26 (day after TurboQuant issue), last activity 2026-06-27. 44 reactions, 3 comments.
  Excerpt: "RotorQuant is a Clifford algebra-based reimagining of TurboQuant... achieving 10-19× faster
  quantization on NVIDIA GPUs, **9-31× faster on Apple Silicon**... KV cache memory is the primary bottleneck
  for long-context serving. At 8K tokens on Qwen2.5-3B (36 layers), the KV cache is ~289MB in FP16. RotorQuant
  compresses this to ~58MB at 3-bit (5x compression)." Note explicit Apple Silicon (on-device/edge) framing.
  Same underlying pattern found in llama.cpp (#38291 is a direct reply/reference to the same TurboQuant thread
  as its "Related issue").

- **#44578 / #46613 — "[RFC] Add/KVarN: Variance-Normalized KV-Cache Quantization"** (two near-duplicate RFCs,
  opened 2026-06-04 and 2026-06-24) — same KVarN scheme independently proposed for llama.cpp (#24139, opened
  2026-06-04 — same day) — third confirmed cross-project match for the same quantization-research idea landing
  in multiple repos within the same day/week.

**Repeats elsewhere:** Yes, extraordinarily so — TurboQuant and KVarN each independently appear as open,
unresolved feature requests in all three major OSS inference projects within 24 hours to a few days of each
other, months apart in time (Mar 2026 for TurboQuant, Jun 2026 for KVarN) but each time synchronized across
projects. This is the single best-triangulated signal in this whole research pass: there is a real, broad,
currently-unmet demand for better/cheaper KV-cache compression across the entire self-hosted LLM ecosystem —
none of the three flagship maintainer teams have shipped it yet as of 2026-07-03.

---

## Theme 2 — Existing KV-cache/weight quantization is buggy and inconsistent across models (narrow skill: quantization)

- **#35465 — "[Bug]: No available shared memory broadcast block found in 60 seconds... This typically happens
  when some processes are hanging or doing some time-consuming work (e.g. compilation, weight/kv cache
  quantization)"** — https://github.com/vllm-project/vllm/issues/35465
  Opened 2026-02-27, **49 comments** (2nd most-commented open bug in this scan for vLLM).

- **#47473 — "[Bug]: Gemma4 (probably other models with missing v_proj) breaks with mixed quantization"**
  Opened 2026-07-02 (yesterday relative to scan date). https://github.com/vllm-project/vllm/issues/47473

- **#40388 — "[Bug]: Gemma 4 fails to initialize with per-token-head KV cache quantization"**
  Opened 2026-04-20. https://github.com/vllm-project/vllm/issues/40388

- **#26431 — "[Bug]: KV Cache Quantization not working on v1 (rtx3090) 'type fp8e4nv not supported in this
  architecture'"** — Opened 2025-10-08, https://github.com/vllm-project/vllm/issues/26431. Consumer-GPU
  (RTX3090) specific failure — i.e. quantization support that works on datacenter GPUs (H100/A100) breaks on
  the consumer/prosumer cards an indie/edge audience would actually own.

- **#44529 — "[Bug]: mistral w4a16 Quantization slower than FP16"** — Opened 2026-06-04. Quantization is
  supposed to help performance/memory but in practice regresses it for some model/hardware combos —
  unresolved.

**Repeats elsewhere:** Yes — at least 5 independent bug reports (#35465, #47473, #40388, #26431, #44529)
spanning Oct 2025 to Jul 2026 (today), across different quantization schemes (KV-cache, w4a16, mixed
quantization) and different models (Gemma4, Mistral, generic), all describing quantization being either
broken, slower than expected, or incompatible with specific (often consumer, not datacenter) hardware.

---

## Theme 3 — vLLM structurally deprioritizes consumer/edge hardware; users are told to "go use llama.cpp instead" (context signal, not itself narrow-skill, but confirms edge-serving market gap)

- **#39583 — "[RFC]: Migrate bitsandbytes and GGUF quantization support to OOT plugin"**
  https://github.com/vllm-project/vllm/issues/39583, opened 2026-04-11, last activity 2026-06-10.
  Excerpt (maintainer RFC, not a user complaint, but directly relevant): "bitsandbytes and GGUF are two
  quantization/format backends in vLLM that see very low usage relative to the maintenance burden... In
  addition, performance is not great when using these methods, with users often citing running GGUF models
  with **llamacpp to be faster due to different priorities wrt bs=1 (single-user/batch-size-1) performance on
  consumer GPUs**... If we were to choose one over the other, I think removing GGUF would take priority."
  I.e. vLLM's own maintainers are on record planning to **deprecate** the one quantization format
  (GGUF) most associated with consumer/single-user/edge deployment, because vLLM's whole architecture is
  optimized for datacenter batch-serving, not single-user local inference.

- **#21182 — "[Feature]: Vulkan support"** — https://github.com/vllm-project/vllm/issues/21182, opened
  2025-07-18, last activity 2026-04-29. Excerpt: "I started hacking on vLLM recently for RamaLama and other
  reasons to see what the hardware support is like compared to llama.cpp. The one big noticeable gap is
  Vulkan support. It would solve a bunch of problems around **vLLM not running great on commodity hardware**."
  (Alternatives field: "Use llama.cpp" — i.e. the reporter's own workaround is to abandon vLLM.)

- **#19073 — "[Feature]: Metal support"** — https://github.com/vllm-project/vllm/issues/19073, opened
  2025-06-03, last activity 2026-05-27 (still active ~1 year later). Excerpt: "With current apple's hardware
  (especially with the latest Mac studio's unified memory), we believe vLLM support for metal is a must."

**Repeats elsewhere:** Yes (3 independent items, plus the maintainer RFC itself is strong corroborating
context) — confirms a structural gap between vLLM's production-serving feature set (continuous batching,
PagedAttention, advanced scheduling) and its actual hardware reach (NVIDIA/AMD-ROCm-datacenter-first); users
who want vLLM-quality serving on consumer/edge/Apple hardware are structurally unserved and told to fall back
to llama.cpp, which itself has the separate reliability gaps documented in `github-llamacpp.md`. This is a
market-structure signal supporting the narrow-skill anchor (a serving layer that's edge/consumer-hardware
native from the ground up, rather than a datacenter engine grudgingly ported) rather than a standalone
candidate on its own.

---

## Notes on search coverage

- `npu in:title` search returned only 1 low-signal result (#31671, an internal RFC about integrating a
  specific vendor's NPU EPLB optimizations, 0 reactions) — vLLM's user base is overwhelmingly
  datacenter-GPU-centric, so NPU-specific demand is much lower here than in llama.cpp/ollama; this is itself a
  useful negative data point (NPU/edge demand concentrates in llama.cpp/ollama, not vLLM).
- GitHub Discussions were not queried (GraphQL rate-limited to 0/hr unauthenticated) — see gaps log.
- Given the very high volume of quantization-tagged issues (40 open), not all were individually opened/read;
  the ones excerpted above were selected for highest reactions/comments or clearest recurring-pattern evidence.
