# AICore / Gemini Nano availability & integration fragmentation cluster
# Accessed 2026-07-03

## Source: Google AI Developer Forum (discuss.ai.google.dev) thread
https://discuss.ai.google.dev/t/gemini-nano-aicore-failed-with-error-type-1-download-error-and-error-code-0-unknown-feature-is-unavailable/64188
- OP "Ryosuke" (2025-02-03), Pixel 9 Pro XL: "AICore failed with error type 1-DOWNLOAD_ERROR and error code 0-UNKNOWN: Feature is unavailable."
- Google-affiliated responder Pannaga_J (2025-06-10) troubleshooting steps required (beta enrollment + dev option toggle) — no confirmed fix in thread.

## Source: GitHub google-ai-edge/gallery issue #554
https://github.com/google-ai-edge/gallery/issues/554
- Reporter elschopi (2026-04-04), Pixel 10 Pro XL, Android 17 Beta: "the 'Try it out' option for each of the models is still greyed out in the gallery edge app" despite Gemini Nano models downloading successfully inside the AICore app itself. Open, unresolved, assigned @dpknag, no fix as of access date.

## Source: creativeworkline.at blog (secondary, references binding failures)
https://www.creativeworkline.at/blog/android-aicore-gemini-nano-binding-failure/
- Describes "AICore Binding Failure" pattern on Pixel 9/10 — device support does not guarantee package/model is actually ready; distinguishes support-list-eligible vs actually-functional.

## Cluster note
Independent DP count: 3 separate reporters (Ryosuke, elschopi implicit others in binding-failure writeups), different contexts/dates (Feb 2025, Apr 2026), none appear to be Google vendor accounts self-promoting (they are developers hitting errors, not AICore team promoting product).
