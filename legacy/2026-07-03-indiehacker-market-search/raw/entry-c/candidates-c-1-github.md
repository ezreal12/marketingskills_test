# Candidates — Entry C-1: GitHub OSS issue scan (llama.cpp / ollama / vLLM)

Sourcing pass only — no scoring, no Method D killer-gate, no Stage 1 triage applied here. These candidates
must still go through the common downstream (규칙 6-3: 상호 역검증 → Method D 조기 킬러게이트 → Stage 2/3)
before any GO/NO-GO judgment. Date accessed for all items below: 2026-07-03.

---

## Candidate 1 — On-device NPU adapter/integration layer for llama.cpp-family inference (narrow skill: edge-serving, quantization)

**Maps to:** Narrow skill anchor (LLM quantization + edge/on-device serving) — direct match. Building this
requires exactly the structural-moat skillset (quantizing/adapting models to run on heterogeneous accelerator
hardware, understanding per-vendor precision formats like W8A16/W4ABF16) that cloud-hosted competitors cannot
replicate, since it's inherently about local hardware.

**Source links:**
- llama.cpp #10453 (Apple ANE, 85 reactions), #7772 (DirectML/Windows NPU, 40 reactions), #21725 (AMD XDNA,
  22 reactions) — https://github.com/ggml-org/llama.cpp/issues/10453, /7772, /21725
- ollama #5186 (AMD Ryzen NPU, 157 reactions), #11199 (AMD Ryzen AI, 152 reactions), #3004 (Intel NPU, 108
  reactions), #5747 (Intel NPU library, 98 reactions), #5360 (Snapdragon X Elite NPU, 81 reactions, active as
  of 2026-07-01), plus #5001/#15393 (Rockchip), #8661 (Apple ANE), #5315/#9899 (Huawei Ascend) —
  https://github.com/ollama/ollama/issues/5186 (+13 more, see github-ollama.md Theme 1)

**Repeated pain pattern — evidence:**
17 independent open issues across both repos (14 in ollama alone via `npu in:title` search), spanning
March 2024 to July 2026 (still active today), covering essentially every consumer NPU vendor (Apple ANE,
AMD Ryzen AI/XDNA, Intel NPU, Qualcomm Snapdragon X Elite, Rockchip, Huawei Ascend). Direct quotes:
- ollama #11199 (2025-06-25): "different platforms support varying quantization precisions: STX (e.g., HX370)
  supports both W8A16 and W4ABF16, PHX/HPT support W4ABF16, but NOT support W8A16" — i.e. the problem isn't
  just "add a backend," it's genuinely a quantization-format-per-hardware problem, matching the narrow skill
  precisely.
- ollama #5747 (2024-07-17, still active 2026-05-16): "I am sure that NPUs will be everywhere, and they will
  be a viable alternative to CUDA and Nvidia GPUs, imho."
- llama.cpp #21725 (2026-04-10): notes the only existing alternative today is "FastFlowLM — closed-source,
  only supports ~35 pre-compiled models, no community extensibility."
**Confirmed independence:** yes — different users, different repos, different specific hardware vendors, 2+
year span, no single thread being double-counted.
**vLLM cross-check:** vLLM shows almost no NPU demand (`npu in:title` → 1 low-signal internal RFC), consistent
with vLLM's datacenter-GPU-first audience — this is a genuinely edge/consumer-specific gap, not a general
inference-engine gap.

---

## Candidate 2 — Next-gen KV-cache quantization (TurboQuant/RotorQuant/KVarN-class) implementation/packaging (narrow skill: quantization)

**Maps to:** Narrow skill anchor (quantization) — the most directly on-anchor candidate found in this scan.

**Source links:**
- llama.cpp #20977 "TurboQuant support" (opened 2026-03-25, **581 reactions** — highest-reacted open issue in
  the entire repo) — https://github.com/ggml-org/llama.cpp/issues/20977
- ollama #15051 "TurboQuant+RotorQuant" (opened 2026-03-25, 290 reactions) — https://github.com/ollama/ollama/issues/15051
- vLLM #38171 "Add TurboQuant Support" (opened 2026-03-26, 252 reactions) — https://github.com/vllm-project/vllm/issues/38171
- vLLM #38291 "Add Rotorquant support" (opened 2026-03-26, 44 reactions) — https://github.com/vllm-project/vllm/issues/38291
- llama.cpp #24139 / vLLM #44578+#46613 "KVarN" (opened same day, 2026-06-04, in both repos) —
  https://github.com/ggml-org/llama.cpp/issues/24139, https://github.com/vllm-project/vllm/issues/44578

**Repeated pain pattern — evidence:**
The single strongest triangulation signal in this whole scan. The identical TurboQuant feature request was
filed independently in all three flagship OSS inference repos within a **24-hour window** (2026-03-25 to
2026-03-26), each garnering 44–581 reactions, none of which have been merged/shipped as of 2026-07-03 (today).
The same pattern repeated in June 2026 with a second scheme (KVarN), again same-day across repos. Direct
quote (llama.cpp #20977): "Google recently announced TurboQuant... This would allow to run bigger models on
smaller hardware." A third-party fork already has a WIP implementation but nothing has landed upstream in any
of the three projects — i.e. there's demonstrated demand + a research paper + partial code, but no polished/
maintained implementation anyone can just use. This is compounded by confirmed correctness bugs in *existing*
KV quantization (llama.cpp #21915 "gibberish on 2nd message with kv quantization"; vLLM #40388, #26431,
#47473 — KV/mixed quantization breaking on specific models/hardware).
**Confirmed independence:** yes — 3 different repos, different maintainer teams, same-day-independent filing
(not cross-posted/copy-pasted — each has repo-specific framing and different commenters).

---

## Candidate 3 — VRAM/memory sizing & pre-flight checker for local/quantized model deployment (narrow skill: edge-serving + quantization)

**Maps to:** Narrow skill anchor — requires understanding of quantization format memory footprints and
per-hardware (GPU/NPU/iGPU) memory behavior to build correctly; a generalist could build a naive version but
the "correctly account for KV-cache growth + quantization level + context length + vendor-specific VRAM
detection quirks" version needs the anchor skillset.

**Source links (all ollama, no equivalent llama.cpp/vLLM issues deep-dived but pattern likely present given
llama.cpp's own OOM issues in Theme 3 of github-llamacpp.md):**
- #3166 "memory requirement estimate... for each model" (2024-03-15) — https://github.com/ollama/ollama/issues/3166
- #9774 "Estimate of VRAM needs based on context length and quantization" (2025-03-14) — https://github.com/ollama/ollama/issues/9774
- #12353 "Auto-size num_ctx to a user VRAM budget" (2025-09-20) — https://github.com/ollama/ollama/issues/12353
- #10128 "Incorrect VRAM estimation" (2025-04-04) — https://github.com/ollama/ollama/issues/10128
- #13677 "AMD GPU incorrect VRAM-detection" (2026-01-11, still active 2026-07-03/today) — https://github.com/ollama/ollama/issues/13677
- #16462 "AMD Strix Halo VRAM Detection Regression" (2026-06-03) — https://github.com/ollama/ollama/issues/16462

**Repeated pain pattern — evidence:**
7 independent issues spanning Mar 2024 → Jul 2026 (today), all converging on: users cannot reliably predict or
the tool cannot reliably detect how much VRAM/RAM a given (quantized model × context length × GPU/NPU vendor)
combination needs, leading to wasted downloads, OOM crashes, or silent/unexplained CPU fallback. Direct quote
(#3166): "I want to know if my computer can support the model or not, but currently no one can tell me...
All users had to download each model and test, this will be a big waste of resources." Direct quote (#13677,
active today): "VRAM detection was supposedly fixed with #13196, but clearly it is not!" — i.e. a prior official
fix attempt already failed and the bug recurred, suggesting this is a genuinely hard problem the maintainers
haven't solved, not just a backlog item.
**Confirmed independence:** yes — different users, different specific hardware (AMD iGPU, AMD Strix Halo,
generic), 2+ year span, including a regression after a prior "fix."

---

## Candidate 4 — Context/KV-cache reliability & diagnostics layer for llama-server deployments (narrow-ish: serving reliability, adjacent to edge-serving)

**Maps to:** Adjacent to narrow skill anchor — this is more "inference-serving engineering" than pure
quantization/edge, but it specifically affects self-hosted/local users running on constrained hardware where
full-prompt-reprocessing waste is much more costly than on a cloud GPU cluster. Medium-narrow.

**Source links:**
- llama.cpp #22746 (28 reactions, 96 comments) — https://github.com/ggml-org/llama.cpp/issues/22746
- llama.cpp #21831 (25 reactions, 46 comments) — https://github.com/ggml-org/llama.cpp/issues/21831
- llama.cpp #11970 (49 comments, open 16+ months) — https://github.com/ggml-org/llama.cpp/issues/11970
- llama.cpp #21690 (OOM from ctx-checkpoints + mmproj, 48 comments) — https://github.com/ggml-org/llama.cpp/issues/21690

**Repeated pain pattern — evidence:**
4+ independent bug reports (different models: Qwen, Gemma, DeepSeek; different backends: HIP, CUDA, CPU)
all describing llama-server's context/KV-cache management silently breaking — either forcing expensive full
prompt reprocessing ("forcing full prompt re-processing due to lack of cache data (likely due to SWA or
hybrid/recurrent memory)" — quoted directly from server log output in #21831) or ballooning RAM until OOM
(#21690: "checkpoints... consuming enormous (and increasing) amounts of RAM, to a point that on a machine with
64GB of RAM... the entirety of the RAM space can be reached in 4 to 5 full prompt processing of about 16K
tokens each. Workaround: Setting '--ctx-checkpoints' to 1 or 0... will prevent the server from going out of
RAM" — a workaround that sacrifices the caching feature entirely).
**Confirmed independence:** yes.

---

## Candidate 5 (broad skill, lower priority, noted per instructions) — Model Context Protocol / general LLM agent tooling gaps

**Maps to:** Broad/commodity skill (general LLM agent development), NOT the narrow anchor. Noted for
completeness only, not prioritized.

**Source links:**
- ollama #7865 "MCP support" (218 reactions, 60 comments, 2024-11-27) — https://github.com/ollama/ollama/issues/7865
- vLLM #40846 "[RFC]: Rust front-end" (69 reactions, 42 comments) — https://github.com/vllm-project/vllm/issues/40846

**Repeated pain pattern:** High engagement but generic "make the tool more agent/dev-friendly" requests that
any competent full-stack/LLM-agent developer (i.e. anyone with the broad skillset, not specifically this
person's structural moat) could equally build. Not differentiated by the narrow quantization/edge-serving
anchor, so per task instructions these are noted but deprioritized relative to Candidates 1–4.

---

## Cross-repo material-tracking table (규칙 5-5)

| Collected in this pass | Count | Carried forward to candidates list above? | If not, why |
|---|---|---|---|
| llama.cpp reaction-sorted open issues (top 20) | 20 | Y (Themes 1, 2, 4 drawn from this) | |
| llama.cpp comments-sorted open issues (top 20) | 20 | Y (Theme 2 drawn from this) | |
| llama.cpp OOM/android/quantization keyword searches | 6+4+10=20 | Y (Themes 3, 4) — android results (4) NOT carried forward | Android results too low-signal (0-2 reactions each); noted in github-llamacpp.md coverage notes but not made a standalone candidate |
| ollama reaction/comments-sorted open issues (top 20 each) | 40 | Y (Themes 1 NPU items, cross-refs) | MCP/reranking/MLX-backend/download-rate-limit items NOT carried forward — broad-skill/general-UX, noted in Candidate 5 or "lower priority" section only |
| ollama npu/vram/quantization/OOM keyword searches | 14+45+14+3=76 (many overlapping) | Y (Candidates 1, 2, 3) | |
| vLLM reaction/comments-sorted open issues (top 20 each) | 40 | Y (Candidates 2, and Theme 3 context) | Multi-modality RFC, Rust front-end, DFlash spec-decode tracker NOT carried forward — general serving-engine roadmap items, not narrow-skill-specific |
| vLLM npu/quantization keyword searches | 1+40=41 | Y (Candidate 2, confirms Theme 1's vLLM negative-signal) | |

All "N" (not carried forward) rows above have an explicit reason listed — no silent drops.

## Summary

- Projects covered: 3 (ggml-org/llama.cpp, ollama/ollama, vllm-project/vllm)
- Candidates produced: 5 (4 narrow-skill-mapped: NPU adapter layer, next-gen KV quantization, VRAM/memory
  pre-flight tool, context-cache reliability layer; 1 broad-skill, noted only)
- Narrow-skill (quantization/edge-serving) matches: 4 of 5
- All raw evidence, quotes, and URLs are in the three per-repo files listed below.

## Files written
- /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/github-llamacpp.md
- /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/github-ollama.md
- /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/github-vllm.md
- /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/progress-c-1-github.md
- /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/gaps-c-1-github.md
- /home/siusiu/marketingskills_test/sessions/2026-07-03-indiehacker-market-search/raw/entry-c/candidates-c-1-github.md (this file)
