# Additional vendor self-promo issues found (excluded from DP counts, logged for transparency)

Accessed 2026-07-03 via WebFetch

1. langchain-ai/langgraph#7714 — "LangGraph checkpoint serialization produces 85% storage
   bloat and 37.8% token overhead"
   Author: Mehdi Makroumi (@makroumi). Created 2026-05-05. 19 comments.
   Vendor flag: YES — promotes own "ulmen/ext/langgraph" extension + "UlmenCheckpointer"
   wrapper, cites own benchmark repo and "48.8% annual cost savings" projection from own
   implementation. Excluded from independent DP count. However corroborates the
   cost-overhead/serialization-inefficiency angle within the broader "cost control" cluster —
   worth noting as a real technical gap (pluggable SerializerProtocol interface requested)
   even though pitched by a vendor.
   URL: https://github.com/langchain-ai/langgraph/issues/7714

2. crewAIInc/crewAI#5541 — "[FEATURE] Per-agent compliance covenants with cryptographic audit
   receipts for multi-agent [systems]"
   Created 2026-04-20. 14 comments. Not fully read (time-boxed) — flagged for future
   deep-dive; jargon ("cryptographic audit receipts", "compliance covenants") suggests
   possible vendor pitch similar to the causal-memory-layer/compression-monitor pattern seen
   elsewhere in this session. NOT counted as a DP either way — insufficient verification.
   URL: https://github.com/crewAIInc/crewAI/issues/5541
