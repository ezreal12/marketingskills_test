# Entry C — VS Code Marketplace Review Mining (Local/Edge LLM Tooling)

Method: fetched review data directly from the VS Code Marketplace public Gallery API
(`https://marketplace.visualstudio.com/_apis/public/gallery/publishers/{publisher}/extensions/{name}/reviews?count=N`)
and the extensionquery statistics API (installs/avgRating/ratingCount), via `curl`. This is the
same data the marketplace UI renders — not scraped HTML, but the underlying JSON the page consumes.
Access date for all data below: 2026-07-03.

---

## 1. Continue — open-source AI code agent

- Publisher.extension ID: `Continue.continue`
- URL: https://marketplace.visualstudio.com/items?itemName=Continue.continue
- Overall stats (2026-07-03): 3,536,391 installs · average rating 3.38 · 168 ratings
- Reviews fetched: 100 (most recent), of which 64 were 1-3 star. Read in full: 39 of the 64
  (all quoted below are verbatim from the API `text` field).

### Individual reviews read (1-3 star, verbatim, newest first)

1. ★1, 2026-07-03, Kevin Willys Nathaneil Samosir — "if i can rate 0 star, i will do it for this fucking bad extension. difficult to set config, cannot rename, deleting, etc. didn't you test your extension before publishing it? very not recommended"
2. ★1, 2026-07-02, Alexey Vlasov — "A truly horrifying add-on, deliberately designed to stop you from using your own local models. Just blatantly obvious corruption."
3. ★1, 2026-06-12, Luiz Paulo Cristino — "Does not work. Impossible to configure it to use a local model to run the autocomplete"
4. ★2, 2026-06-01, Nicholas Martin — "...functionality and user-friendliness of this extension is very poor. Rather than help with my coding, it seemed to stand in the way more often than not. In particular, interfacing with the code and AI is virtually non-existent."
5. ★1, 2026-05-20, Néstor Acevedo — "Useless settings. Nothing works. Trying to connect with LM Studio models, nothing works."
6. ★2, 2026-05-15, Vladan Kudláč — "Tried to use with Ollama and Gemini API. Everything within this extension is extremely slow (in comparison with alternatives) and usually ends with nothing - no output, no error. It's so buggy and has a poor UX."
7. ★1, 2026-04-20, Matthew Campbell-Kahui — "Trash. I reiterate all the other reviews that indicate this extensions inability to detect local models. Went round in circles trying to configure it... Documentation is out of date: there is no 'Autodetect' option in the select model..."
8. ★1, 2026-04-11, Kelvin Sze — "Terrible experience! No custom model support at all. Every setting tap redirects to the web version. Total waste of time."
9. ★1, 2026-04-10, Ming Lu — "Not working entirely. You cannot config anything, the auto detection also fails. Waste of time."
10. ★1, 2026-03-08, coding.imran — "Piece of junk. Local models don't work and hallucinate in standard java project structures. File paths are just ignored..."
11. ★1, 2026-03-05, Mike — "...no documentation on how to setup an agent to link to my local ollama server. Don't give us a pretty installer that bugs out on a linux laptop... and then demand an account creation."
12. ★1, 2026-02-27, Scott K. Hansen — "Has a pretty UI but is buggy and fails at its core functionality of editing your files based on AI output, at least with my setup (Devstral Small 2 2512 hosted locally with ollama). The model will typically write perfect code, but when you attempt to 'Apply' the code change in Continue, Continue wil[l fail]"
13. ★1, 2026-02-25, Joep Lijnen — "I can't figure out how to configure this for local models this at all... documentation of continue leads to a page that 404s."
14. ★3, 2026-02-14, Grant Kim — "Barely works with local models. Agent mode occasionally works with local model but most of the time they don't."
15. ★1, 2026-02-13, Dhia Djobbi — "Terrible. Cannot use my own model or API. Custom provider is useless, it forces Continue's servers. Completely does not work for local setups."
16. ★1, 2026-01-16, lars kuerten — "Looks like they introduce errors on purpose to use Ollama local models, because cloud ones works"
17. ★1, 2026-01-03, Paul _ — "Wasted hours outputting garbled messages from various LLMs in LM Studio and reading documentation. Got nothing of any use."
18. ★1, 2026-06-26, Emanuel Saramago — "Very difficult to setup. It was sold to Cursor and now it doesn't even work"
19. ★1, 2026-05-08, Hassan Ahmed Raja — "Shit application. Forced me to install the pre-release version. Now NOTHING WORKS."
20. ★1, 2026-05-07, Володимир Гайченя — "Complete waste of time and money... Paid money for Continue Plus, but remote models simply don't work. Documentation is outdated and inaccurate, API keys don't wo[rk]"
21. ★1, 2026-05-03, Brant Hopper — "Garbage. Have tried for hours to get this to work with no luck. Linux extension is completely broken. I've tried config.json and config.yaml, global file path, workspace file path; nothing."
22. ★1, 2026-04-29, Dario Granzow — "Nothing is working, paid for it, no way to set up a model for chat. Docs are a mess... Extension is loading the config to no end."
23. ★1, 2026-04-24, CK Hicks — "Docs are a mess, setup in VS Code was almost impossible, never ended up working as it should."
24. ★1, 2026-04-03, Aiden Pearce — "I don't know what this ext bring to user, i can do copy paste in another ai chat more effeciently. The docs are bad, setup is bad..."
25. ★1, 2026-03-26, hau.bui — "It buring my mac with a lot of APIs request in the background."
26. ★1, 2026-03-13, M.P. — "It literally does nothing at all, just burning tokens and money!!!!!!! Tried it with DeepSeek... every time tries to read a file it takes a lot of time, then error reading file, then stuck in a loop..."
27. ★1, 2026-03-13, no name — "AI: 'I'm capable of: Responding to messages...' But as for actually being able to help with tasks that require file reading or processing, I'm afraid I'm not capable of that"
28. ★1, 2026-02-27, Dmitrii Polovinkin — "suddenly found out that .continue/index/lancedb folder is 65GB big, other people have the similar problem, and on GitHub Issues they don't bother answering why does it happen"
29. ★1, 2025-12-12, Geoffrey OnRails — "Complete waste of time, doesn't work, never got assistance. Deleted."
30. ★2, 2025-12-06, Jose Juan Moñino Coll — "¡Malo, malo! Comparado con otras opciones. Errores por todos lados."
31. ★1, 2026-06-03, Firat KIRAL — "AI is almost close to superintelligence, but this extension is still far from working properly."
32. ★1, 2026-05-24, DODG Hammer — "НЕ РАБОЧЕЕ Г@VnO. Потеряно несколько дней в попытках настроить и 5$" (translation: "NOT WORKING [garbage]. Lost several days trying to configure it, and $5")
33. ★2, 2026-05-18, Isaac Bruno Lima da Silva — "Poor user experience and not optimized for using local templates efficiently."
34. ★1, 2026-05-01, unnamed — (duplicate content, skipped)
35. ★1, 2026-04-29, Gustavo Maximo — "Quando utilizava o configure.json ele funcionava bem... depois que mudaram para TypeScript se tornou plenamente descartável." (worked fine on config.json, became disposable after TypeScript migration)
36. ★1, 2026-04-22, Maksim Paul — "Wäre schön, wenn das was angeboten wird auch funktionieren würde. Funktioniert gar nichts."
37. ★1, 2026-04-18, Ricardo Pacheco — "Una basura total de extension, no vale la pena instalarla"
38. ★1, 2026-04-07, Dang Ba Phuoc — "don't support Gemini 1.5 Pro, so bad for me to use..."
39. ★1, 2026-01-03, chandrashekhar — "USELESS and TIMEPASS. It removed my JS code and added markdown into it."

### Pattern analysis — Continue

**Pattern A (narrow-skill relevant): "Local model (Ollama / LM Studio) connection is broken, undetectable, or actively blocked."**
Confirmed independently in far more than 3 reviews — reviews #2, #3, #5, #6, #7, #8, #9, #10, #11, #12, #13, #14, #15, #16, #17 all describe the same failure mode from different angles/dates (spanning Jan–Jul 2026): auto-detection of local models fails, "Apply" doesn't work with locally-hosted models, custom/local provider config is broken or undocumented, and one reviewer (#16, lars kuerten) explicitly accuses the vendor of "introduc[ing] errors on purpose to use Ollama local models, because cloud ones work[s]" — i.e., a suspected deliberate degradation of local-model support to push users to paid cloud inference. This is a direct, repeated, independent-DP-qualifying pattern (14+ distinct reviewers, different dates/contexts) exactly matching narrow-skill relevance (local/edge LLM serving integration pain).

**Pattern B (broad-skill / business complaint, not narrow): "Documentation outdated, setup near-impossible, paid tier ('Continue Plus') broken/acquired-by-Cursor confusion."** (#1, #18, #20, #21, #22, #23) — general product-quality complaint, not specific to local serving.

---

## 2. Cline — AI Autonomous Coding Agent

- Publisher.extension ID: `saoudrizwan.claude-dev`
- URL: https://marketplace.visualstudio.com/items?itemName=saoudrizwan.claude-dev
- Overall stats (2026-07-03): 4,529,401 installs · average rating 4.09 · 299 ratings
- Reviews fetched: 100 (most recent), of which 58 were 1-3 star. Read in full: 15 selected below
  (chosen specifically to cover both the narrow local-model pattern and cross-check against noise).

### Individual reviews read (1-3 star, verbatim)

1. ★1, 2026-03-22, KS — "Garbage. 1. Hides telemetry that is on by default. Docs claim it is called 'Cline Telemetry', which is not true. 2. Strong-arms creating a user account. Doesn't make it clear how to set up local models. 3. Doesn't work..."
2. ★1, 2026-03-21, LoneSamurai — "Try to use local ollama and qwen3-coder:30b. It's completely useless; the context of previous messages is never taken into account. For example, I ask it to find bugs in the code, get a list of 15, then ask it to fix them, but only 3 are fixed..."
3. ★1, 2026-03-14, Дмитриев Максим Николаевич — "If you will use custom API or local LLM, it will spam, 'Cline uses complex promts and iterative task execution that may be challenging for less capable models' blocking any vibing, total trash"
4. ★1, 2026-06-13, David Kuchmy — "Cline uses complex prompts and iterative task execution that may be challenging for less capable models. For best results, it's recommended to use Claude 4.5 Sonnet... Why does this have to be a hardstop. This is so annoying."
5. ★1, 2026-05-07, Hemanth M P — "Cline forcing us to use Sonnet even though we are using Codex 5.5, it seems forcing users to use Claude, Stop this"
6. ★3, 2026-06-29, TimoFran — "Good open source alternative but could be better. Missing features to reach 5 stars: inline completions and an easier way to switch between models"
7. ★1, 2026-06-29, hosein rastegar — "all other similar have multiple provider support, but cline don't allow add multiple providers, when we have multiple models from z.ai to deepseek and kimi, single provider confirm make cline useless"
8. ★2, 2026-06-26, Kuba Niedźwiedź — "...the agent randomly hangs on thinking, on file editing, on executing commands... When it tries to edit multiple files in a row, the second edit leaves the UI in a broken state, forcing you to reload the whole VS Code."
9. ★1, 2026-06-22, Invincible Ultraman — "Garbage, the chat window keeps freezing constantly, and the only fix is restarting VS Code."
10. ★1, 2026-05-19, Y — "Works well when it works, however the chat constantly freezes. I never know when the model is doing work or the tool crashed. The only way to make it work again is to restart vscode."
11. ★1, 2026-04-09, Gunter Reinitzer — "does not work for me without creating an account. seems like this plugin got commercial."
12. ★1, 2026-01-03, Paul _ — "Requires login, but I couldn't get it to do anything anyway and there is no documentation"
13. ★1, 2025-12-12, Muhammad Ahmed Khan — "Gray panel, auth loops, token black hole, crashes everywhere. Smells like rushed alpha sold as finished. 1 star, refunded."
14. ★1, 2025-11-10, Chris Modjeska — "Destroyed my system registry and then broke itself. Dozens of hours spent cleaning up the damage."
15. ★1, 2025-09-04, Daniel Koryat — "renamed my .git folder for no reason. not recommended"

### Pattern analysis — Cline

**Pattern A (narrow-skill relevant): "Cline hard-blocks/discourages local & non-frontier models via a built-in warning message, and doesn't document local model setup."**
Confirmed independently in reviews #1, #2, #3, #4, #5, #7 (6 distinct reviewers, spanning Mar–Jun 2026): #1 explicitly says "Doesn't make it clear how to set up local models"; #3 and #4 both quote (independently, months apart) the exact same hardcoded product message about "complex prompts... may be challenging for less capable models" recommending Claude Sonnet, which local/open models get flagged by; #5 confirms "forcing users to use Claude"; #2 confirms actual usage with local Ollama + qwen3-coder:30b degrades badly (context not respected); #7 confirms provider lock-in (can't add multiple/local providers alongside cloud ones). This is a real, repeated ≥3-DP-qualifying pattern: **agentic coding tools are architecturally biased toward frontier cloud models and treat local/smaller models as second-class**, exactly the gap a local/edge-quantization specialist could exploit (an agent harness tuned for local-model reliability rather than penalizing them).

**Pattern B (broad-skill, general reliability): freezing/hanging requiring VS Code restart (#8, #9, #10), forced account/login (#11, #12, #13), destructive file-system side effects (#14, #15) — general agentic-tool reliability complaints, not local/edge specific.**

---

## 3. CodeGPT — AI Chat & Code Autocomplete

- Publisher.extension ID: `danielsanmedium.dscodegpt`
- URL: https://marketplace.visualstudio.com/items?itemName=danielsanmedium.dscodegpt
- Overall stats (2026-07-03): 2,438,774 installs · average rating 3.43 · 324 ratings
- Reviews fetched: 100 (most recent), of which 63 were 1-3 star. Read in full: 27 selected below,
  specifically prioritizing all reviews mentioning Ollama/LM Studio/llama.cpp/"local".

### Individual reviews read (1-3 star, verbatim)

1. ★1, 2026-03-19, Kinger — "It's a fraud! In the description it claims that you can use your local hosted Ollama as the API. However, after I deployed Ollama and downloaded a model, it doesn't allow me to change a model... it just don't let you use your own model. Only the default Kimi K[2]..."
2. ★1, 2026-02-16, Jan Walter — "Almost EXTORTIONWARE. Blocks all LLM access, even local, until you pay."
3. ★1, 2026-02-15, Sawyer Nicastro (RIT Alumni) — "Premium popup will not let me use my local models with ollama"
4. ★1, 2026-01-16, lars kuerten — "Dont allow you to use Ollama, the stick with a popup that blocks the screen to use the model"
5. ★1, 2025-06-25, 4Sight — "Doesn't allow changing the default port that clashes with OS' firewall, can't connect to Ollama, effectively a useless extension."
6. ★2, 2025-06-22, Александр — "не работает через локальное lm studio не работает через локальное lm studio" (doesn't work with local LM Studio — repeated twice for emphasis)
7. ★2, 2025-04-04, XCanG — "It keep resetting from local LLM to it's default LLM of choice (in same repository) and then complain about used free tier, how about you just add an option to not use any remote LLMs or at least persist with your settings?"
8. ★1, 2025-02-19, Тимур Любомудров — "And now it requires login for using even local LLMs. Sad."
9. ★1, 2025-02-17, Lukas Weber — "Requires you to login, even for only using local models. Has only support for Ollama and LMStudio, no Llama.cpp or other solutions. Fails to connect to e.g. OpenRouter. 'Custom' connections can't even retrieve a model list..."
10. ★1, 2025-02-15, Jagusztin László — "No option to connect to my custom llama.cpp remote server."
11. ★1, 2025-02-10, Victor Havinskiy — "To use your offline models you need to log in online? Nope."
12. ★1, 2025-01-11, Piotr Skólski — "Working with local LLM is pain in the ass. UI of connecting to own provider is borked. Settings reverts to paid options. Completion locked behind paywall. No ability to select model with api. Cannot select other url than localhost or set credentials. If 0 star was possible, it would get it."
13. ★3, 2024-12-26, zos474 — "Buggy and irritating to always have upgrade messages. Wouldnt recognize new Ollama models until I uninstalled the extension, removed all it's local files and reinstalled. And I can't find a way to keep it to default to Ollama as my preference."
14. ★1, 2025-07-14, Rachit Gupta — "Doesn't work. Followed the documentation - https://docs.codegpt.co/docs/tutorial-ai-providers/ollama, but it just doesn't work at all. Keeps resetting the chat without giving errors. Complete waste of time"
15. ★1, 2025-09-12, ehsant007 — "I choose lmstudio then nothing happen. No indication of anything. It's a dead extension."
16. ★1, 2026-06-18, jake — "Do not work unable to configure. In settings there is no option to put Bedrock API Key"
17. ★1, 2026-06-12, Steve Hall — "Installed. Ran. Got error message written in French with no way forward. Garbage."
18. ★1, 2026-05-15, süleyman okur — "Absolute garbage. The worst AI coding assistant I've ever used by a mile. It wastes your time, burns your money, breaks everything..."
19. ★1, 2026-04-12, naoki.kurosawa — "CodeGPT extension pollutes process.env in the shared VSCode Extension Host, affecting other extensions [github issue link]"
20. ★1, 2026-03-13, M.P. — "It literally does nothing at all, just burning tokens and money!!!!!!! Tried it with DeepSeek, every time tries to read a file it takes a lot of time, then error reading file, then stuck in a loop..."
21. ★1, 2025-01-31, Jeremiah Scanlon — "It does not work with your own key, as others have said... the first step in the documentation is always 'select your provider from the dropdown,' but the dropdown is nowhere to be found."
22. ★1, 2025-01-21, Arturo Martinez — "The extension made previously free features like allowing the use of your own API key now behind a paywall. Bait and Switch deceptive and unfaithful practices."
23. ★1, 2025-01-16, Johnny Norre — "Used to be good using it with your own paid API key. Now... it only works with a paid CodeGPT plan. It was launched as a free/cheap alternative to copilot and now it is not free and even more expensive than copilot."
24. ★1, 2025-01-07, Gennadii — "with the recent update this extension creates its own strange files, modifies .gitignore in the working repo and no longer allows for using your own API key."
25. ★1, 2025-04-22, Roland Förther — "It is a bad idea to charge plugin users who use an official AI provider key with a CodeGPT minor update without warning."
26. ★1, 2025-04-06, fileboss — "It is not workign at all, the description of this extension is fake"
27. ★1, 2025-03-21, JOSHUA ROCHA MARQUEZ — "Es un timo absoluto... llevo una semana sin poder usarlo me pone que he gastado el límite diario" (it's an absolute scam, a week without being able to use it, says I've used up the daily limit)

### Pattern analysis — CodeGPT

**Pattern A (narrow-skill relevant, VERY strongly confirmed): "Advertises local/offline model support (Ollama, LM Studio, llama.cpp) but actually gates it behind login/paywall, or the local connection is broken/reset/undiscoverable."**
This is the strongest and most repeated pattern found across all 5 extensions in this investigation — independently confirmed in **14 separate reviews** (#1, #2, #3, #4, #5, #6, #7, #8, #9, #10, #11, #12, #13, #14, #15), spanning Dec 2024 through Jun 2026 (i.e., a chronic, unfixed problem, not a one-off regression): local models detected but not selectable (#1), premium popup blocks local Ollama use (#2, #3, #4), local connection simply broken (#5, #6, #14, #15), settings reset away from local provider (#7, #13), login required even for fully offline/local models (#8, #9, #11), no llama.cpp support at all (#9, #10), and one reviewer (#12) summarizes it as "Working with local LLM is pain in the ass... Completion locked behind paywall." **This is a textbook opportunity signal**: a large user base (2.4M installs, 324 ratings) actively wants to run local/edge models through their coding assistant, is willing to try, and is being blocked/frustrated by vendors who have a financial incentive to push cloud API usage instead.

**Pattern B (broad-skill, business-practice complaint): unannounced paywalling of previously-free API-key usage / bait-and-switch pricing (#18, #21, #22, #23, #24, #25, #27)** — relevant context (shows vendor monetization pressure is the likely root cause of Pattern A) but not itself a narrow-skill technical gap.

---

## 4. Blackbox AI — #1 AI Coding Agent and Coding Copilot

- Publisher.extension ID: `Blackboxapp.blackbox`
- URL: https://marketplace.visualstudio.com/items?itemName=Blackboxapp.blackbox
- Overall stats (2026-07-03): 5,249,743 installs · average rating 4.21 · 554 ratings
- Reviews fetched: 100 (most recent), of which 16 were 1-3 star. Read in full: all 16.

### Individual reviews read (1-3 star, verbatim)

1. ★1, 2026-07-01, Jose Barrios — "this is the most useless extension on vscode, slow as hell, and very buggy, and for those that are using free models, it has ads! that is insanely BAD, STAY AWAY..."
2. ★1, 2026-06-23, TbilX — "...regarding the paid service, I signed up for the Pro Plus plan at $20 a month, which was supposed to include a free trial period. However, an API account was crea[ted and charged]..."
3. ★1, 2026-06-22, Brad Zibung — "BE CAREFUL BEFORE PAYING pricing structure was not as clear as I expected and I ended up spending more than anticipated... contacted support they are not responding."
4. ★1, 2026-06-18, Mr. Beedell, Roke Julian Lockhart (RJLB) — "Broke when I asked it a question; it never continued its thought process."
5. ★1, 2026-06-04, Andrew — "BE AWARE THIS IS A LEGAL SCAM. They will have you sign up for a trivial amount like $2... the $2 will not even last you 2 tiny prompts, at which points they will automatically top-up your account for the entire year."
6. ★1, 2026-05-21, Lucio Ferro — "UNRELIABLE AND UNTRUSTWORTHY. POOR SUPPORT... I paid for a license, and I have encountered several issues that remain unresolved."
7. ★1, 2026-05-11, Rad Rad (RU) — "Я заплатил за подписку... Это не работает! Всё очень сильно тормозит" (I paid for a subscription... it doesn't work! everything lags terribly)
8. ★2, 2026-05-05, Alex — "this extension did not meet my expectations; it is significantly worse than GitHub Copilot. Even top models like Claude Opus 4.7 do not perform as they should – it feels as though the reasoning level is set to the minimum..."
9. ★1, 2026-05-03, locas1995 — "this plugin is currently unusable due to unexpected limit hits, resulting in garbled output and general malfunction."
10. ★1, 2026-04-28, sir wu — "Not easy to use, always making plans, planning well, but execution is very poor"
11. ★1, 2026-04-26, Nikola Horvat — "never use this, the agent is disgustingly bad, you tell opus 4.6 to improve a file, he deletes it and writes 6 lines in it and calls it done..."
12. ★1, 2026-04-09, Axura — "dont install this plugin it sticks and keeps re-installing when you try to uninstall it and change your codex local config just bad tried hard to remove it forever"
13. ★1, 2026-04-08, Millie Rosenbloom — "Performance is really disappointing. It lags a lot and slows down vs code significantly."
14. ★1, 2026-03-22, Javen — "Garbage tool keeps hallucinating, and most of their good reviews are fake!! Company has a history of scam"
15. ★1, 2026-02-28, MrDupont — "SCAM ALERT!! Other reviews are FAKE and probably paid... they say Kimi K2.5 is unlimited, but in fact on Visual Studio Code it auto switches to Minimax; they don't allow the..."
16. ★1, 2026-02-19, Maverick Wolfe — "...I used my credit card to try this... in VS Code, and now it's keep auto-deducting money nonstop, fucking impossible to cancel... never one goddamn reply."

### Pattern analysis — Blackbox

**No narrow-skill (local/edge/on-device LLM) complaint pattern found.** All 16 low-star reviews read are about (a) billing/subscription/scam practices (#2, #3, #5, #6, #7, #9, #15, #16 — 8 independent reviews, easily clears the 3+ bar) and (b) generic cloud-model output quality/reliability (#1, #4, #8, #10, #11, #14). Zero mentions of Ollama, LM Studio, llama.cpp, GGUF, quantization, offline, or on-device use across all 100 fetched reviews (also verified by keyword search across the raw JSON — see gaps log). Included here specifically as a **negative control / broad-skill-only comparison**: Blackbox is a cloud-only AI assistant and its complaint surface confirms it — no local-serving angle exists for this product, so it maps to broad-skill (generic LLM-agent commodity space, already crowded and here actively distrusted for billing practices) rather than the user's narrow edge-serving moat.

---

## 5. Windows AI Toolkit (Microsoft) — model conversion/quantization/local-NPU deployment tool

- Publisher.extension ID: `ms-windows-ai-studio.windows-ai-studio`
- URL: https://marketplace.visualstudio.com/items?itemName=ms-windows-ai-studio.windows-ai-studio
- Overall stats (2026-07-03): 1,252,529 installs · average rating 4.0 · 16 ratings
- Reviews fetched: 16 (all available), of which only **4** were 1-3 star.
- **LIMITATION FLAGGED**: this extension has fewer than 10 low-star reviews available at all
  (only 4 of 16 total ratings are ≤3 stars). Per task instructions, this is noted explicitly as a
  volume limitation, NOT treated as a confirmed "repeated complaint" pattern — 4 reviews cannot
  satisfy the 10-read / 3-independent-repeat minimum-depth bar. Documented anecdotally only.

### All 4 low-star reviews read (verbatim)

1. ★2, 2026-06-22, Carlin Scott — "Interesting ability to browse the Azure Foundry Model catalog through the model picker. I wouldn't have implemented it that way because it makes picking from an existing model confusing. It should only list models I have deployed in my Azure Foundry. I tried to use the model I have deployed already, and it tried to re-deploy it. Not a great first e[xperience]"
2. ★1, 2026-01-03, Paul _ — "Requires an Azure account, but couldn't do anything"
3. ★1, 2025-10-12, Nicholas Steblay — "Miserable quality on ARM64 based CopilotPlus PCs. I see multiple errors in the log after installation. NPU optimized models don't function correctly."
4. ★4, 2025-07-13, Anirudha Gupta — "Good, Gemini 2.5 pro support web search but model catalog show old variant of gemini." (included for completeness though 4-star, not counted toward the ≤3-star sample)

### Pattern analysis — Windows AI Toolkit

**Not enough data to confirm a repeated pattern.** Review #3 (Nicholas Steblay, NPU-optimized on-device models failing on ARM64 Copilot+ PCs) is precisely the narrow-skill-relevant failure mode (on-device/NPU model deployment breakage) that would matter most for this investigation, but it appears in only 1 of the 4 low-star reviews — far short of the 3-independent-repeat bar. Flagged as a candidate worth revisiting if/when review volume grows, not registered as a confirmed candidate in candidates-c-3-vscode.md.

---

## 6. Twinny — Locally hosted AI code completion (self-hosted alternative to Copilot)

- Publisher.extension ID: `rjmacarthy.twinny`
- URL: https://marketplace.visualstudio.com/items?itemName=rjmacarthy.twinny
- Overall stats (2026-07-03): 64,438 installs · average rating 4.45 · 11 ratings
- Reviews fetched: 11 (all available), of which only **2** were 1-3 star.
- **LIMITATION FLAGGED**: far fewer than 10 low-star reviews exist for this extension at all
  (only 2 of 11 total ratings are ≤3 stars). Documented anecdotally only, not a confirmed candidate.

### Both low-star reviews read (verbatim)

1. ★1, 2026-06-26, unnamed — "It doesn't work anymore. The GitHub repo was archived."
2. ★3, 2026-02-27, unnamed — "What happened to Twinny? The Github repo is archived, and the certificate of the official download has expired. Is there any news? The repo being arc[hived...]"

### Pattern analysis — Twinny

Both of the only 2 low-star reviews available describe the same issue (project abandonment — GitHub repo archived, expired signing certificate breaking the extension), which is technically a 2-of-2 "repeat" but falls well short of both the 10-read minimum and the spirit of the 3-independent-repeat bar (2 reviews is the exact known-bad thin-evidence pattern flagged in the task instructions). Interesting as a signal that a maintained, self-hosted local-completion tool has a vacated niche, but NOT registered as a confirmed candidate — see gaps log.
