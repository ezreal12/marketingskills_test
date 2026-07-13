# Source: HN discussion linking to GitHub — https://github.com/ggml-org/llama.cpp/discussions/14356
# Accessed: 2026-07-03
# Title: Performance of llama.cpp on Android device

## Extracted via WebFetch (fetched 2026-07-03; underlying discussion likely 2025, exact dates per comment below)

- zhouwg (2025-06-24): "sometimes the same dsp codes can running well as expected on Snapdragon 8Elite based phone, but can't works as expected on other Snapdragon based phone."
- Author note: "DSP clock rate on 8Gen3 is slower than DSP clock rate on 8Elite" — chipset-level performance disparity complicates deployment across Android device fragmentation.
- zhouwg (2025-06-20): certain "computational result is incorrect" during testing — reliability/correctness problems in some DSP-offloaded operations.
- zhouwg: "there is a long-term conflict between PR-12063 and PR-12326" — fragmentation among competing NPU/DSP backend implementation approaches in llama.cpp for Qualcomm Hexagon.
- Author (2025-07-12): questioned PR-12063 credibility — "beautiful benchmark data" lacked "detailed steps to help other developers to check/reproduce."

## Cluster relevance
Cross-cutting Android x on-device AI theme: hardware/chipset fragmentation makes NPU/DSP acceleration for local LLM inference unreliable and hard to reproduce across different Snapdragon SoCs (8Gen3 vs 8Elite). This is a genuine developer-community pain point (llama.cpp GitHub Discussions is a legitimate independent source, not vendor self-promotion — zhouwg appears to be an independent llama.cpp contributor working on Qualcomm Hexagon NPU backend, not a Google/Qualcomm official account).
