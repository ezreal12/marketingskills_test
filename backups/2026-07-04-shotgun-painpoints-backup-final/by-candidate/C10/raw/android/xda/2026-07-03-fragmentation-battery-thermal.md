# Android fragmentation / battery-thermal cluster for on-device AI
# Accessed 2026-07-03

## XDA search result summary (full thread fetch blocked HTTP 403 — see progress-android.md failure checklist)
https://xdaforums.com/t/android-system-intelligence-overheating-and-battery-drain.4596391/
- WebSearch snippet: "newer versions of Android System Intelligence would cause overheating to the point where the device would thermal throttle, with pixel launcher lag and excessive battery drain." Users worked around by uninstalling ASI updates / blocking auto-update.
- Additional WebSearch synthesis: "Most battery complaints stem from phones hitting thermal throttling before the AI model completes inference, forcing retries. When multiple AI services activate simultaneously... the cumulative effect stresses the SoC beyond typical idle behavior."

## Independent commentary site (secondary, not primary forum — used as corroboration only)
https://www.promptquorum.com/power-local-llm/best-local-llm-apps-android-2026 (updated 2026-06-14)
- "Android does not give third-party apps a guaranteed memory allocation. If the system needs RAM, it kills background processes."
- OEM background-kill differences (Samsung Device Care sleeping apps, OnePlus battery optimization) called "the number one cause of 'the app stopped mid-response' reports."
- Models in private app storage (/data/user/0/) vs /sdcard/ partition split creates friction sharing GGUF files between apps without root.

## Note on independence/vendor status
PromptQuorum has commercial interest (compares LLM apps) but is not a vendor of the products it criticizes (it critiques Google's NPU reservation policy) — treated as corroborating secondary source, not primary independent DP by itself.
