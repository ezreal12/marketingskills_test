# MediaPipe / ExecuTorch GPU-NPU backend maturity cluster (Android on-device LLM)
# Accessed 2026-07-03

## MediaPipe GitHub issues
https://github.com/google-ai-edge/mediapipe/issues/5305 (opened 2024-04-10, reporter huazhusun, closed)
- Self-built Android ARM64 .so crashes: "Failed to create session: INTERNAL: ; RET_CHECK failure...Backend==('cpu')" — Maven-distributed AAR (5.5MB, works) vs self-compiled (9.8MB, fails/no GPU accel) discrepancy.

https://github.com/google-ai-edge/mediapipe/issues/5363 (opened 2024-04-29, reporter tc-wolf, closed)
- "I only see mediapipe/tasks/cc/genai/inference/c/llm_inference_engine_cpu.cc for CPU inference" — GPU LLM inference interface not actually implemented/exposed despite proto definitions existing; also asks about KV cache support for RAG on mediapipe LLM inference task, unanswered.

## ExecuTorch (PyTorch) GitHub issues — Android quantization/QNN backend problems
https://github.com/pytorch/executorch/issues/16972 (opened 2026-01-28, reporter carrycooldude, open, no maintainer response)
- LLaMA on Android w/ Qualcomm QNN backend: "the model generates gibberish output consisting primarily of raw token IDs (e.g., 'token1457', 'token1940')" — ~60% of output tokens are placeholder tokenXXXX; requests guidance on tokenizer/Android deployment, none given.

https://github.com/pytorch/executorch/issues/11355 (opened 2025-06-04, reporter 24hari1998, closed/done)
- PT2E dynamic quantization + XNNPACK on Android: "Error in XNNPACK: failed to create Channelwise Quantized Dense Tensor value with 1.653039e-39 scale...scale must be finite, normalized, and positive" -> "Loading of method forward failed with status 0x1".

## llama.cpp GitHub Discussion #14356 (independent contributor zhouwg, Qualcomm Hexagon NPU backend work)
https://github.com/ggml-org/llama.cpp/discussions/14356
- 2025-06-24: "sometimes the same dsp codes can running well as expected on Snapdragon 8Elite based phone, but can't works as expected on other Snapdragon based phone."
- 2025-06-20: certain "computational result is incorrect" — correctness bugs in DSP-offloaded ops.
- Notes long-term conflict between competing PRs (#12063 vs #12326) implementing Hexagon NPU backend — ecosystem fragmentation.

## Cluster note
Independent DP count: 4 separate GitHub issue reporters/discussants (huazhusun, tc-wolf, carrycooldude, 24hari1998) + 1 independent OSS contributor (zhouwg) across 2 different frameworks (MediaPipe, ExecuTorch) and llama.cpp — none are vendor self-promotion (all are third-party developers hitting bugs, not framework maintainers marketing the product).
