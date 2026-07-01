# Phase 1 Long-list — Indie Opportunity Scan (Exploding Topics Pro)

Collected 2026-06-30 via Playwright MCP on `https://ko.semrush.com/app/exploding-topics/`.
ICP: solo technical indie hacker (full-stack web, Android, LLM agents, fine-tuning/quantization). Goal = fast first revenue → rising search demand + clear payment intent + buildable by one person.

Collection only — no ranking/deep analysis. Evidence rule: a candidate is kept only if its description/analysis text was actually read.

**⚠️ Solo-builder fit 판정 면책 사항 (결함 3·8 대응)**: 각 행의 `Solo-builder fit: High/Very High` 판정은 Phase 1 수집 시점의 **초기 추정**이다. 검증된 결론이 아님. 경쟁사 포화도·시장 진입 장벽·반증 신호는 별도 시장 조사(`11-phase1-market-research.md`)에서 테마별로 확인 — 일부 "High" 판정 기회가 심층 조사 후 비추천으로 하향됐다(TTS SaaS·AI Presentation Maker 등). Phase 2 deep-dive에서 각 후보별 최종 판정을 재수행할 것.

**Desc-read 표기 범례 (결함 5 수정 2026-06-30)**:
- `Y (startup detail)` = 개별 startup detail 페이지(`/startup/` 경로)를 열어 설명 전문 읽음 → scrape 13-startup-*.md 확인 가능
- `Y (topic detail)` = 개별 topic detail 페이지(`/topic/` 경로)를 열어 설명 + Related Trends 읽음 → scrape 24·25·26-topic-*.md 확인 가능
- `Y (table)` = Trends DB 카테고리 목록 뷰 또는 Startups 목록 테이블 행에서 설명 읽음 (상세 페이지 미열람). ET URL이 `(marketing topic)`, `(tech topic)`, `(productivity topic)` 형태인 항목은 모두 카테고리 목록 뷰 기반 — 출처: scrapes/21-db-technology.md, scrapes/22-db-productivity.md, scrapes/23-db-marketing.md
- `Y (table, 404)` = 목록 테이블 행에서 설명 캡처됐으나 detail 페이지가 404 반환
- `Y (report)` = 주간 리포트 전문에서 분석 본문 읽음 → scrapes/31·32-report-*.md 확인 가능
- `Y (chip)` = Meta Trend 하위 chip 클릭 → inline panel 설명 읽음 → scrapes/41b·41c·42b·42c-chip-*.md 확인 가능

## 연관 파일

- **시장 조사 보완 (§4-2 항목 6·7·8 해소)**: [`11-phase1-market-research.md`](./11-phase1-market-research.md) — 핵심 6개 테마(J·G·C·K·I/K·L)의 시장 규모·경쟁사 가격·반증 신호. Sub-agents B1·B2·B3 WebSearch 조사 결과.
- **raw 백업**: `scrapes/` 디렉터리 (30개 스크랩 + 51·52-db-hr·cybersecurity.md)
- **시장조사 raw**: `market-research/b1-geo-tiktok.md`, `b2-tts-presentation.md`, `b3-resume-meeting.md`

## Scrape index

- `scrapes/00-startups-initial.md` — Trending Startups landing (All category) initial load; confirmed authenticated, no login wall.
- `scrapes/01-category-options.md` — category filter dropdown open; AI + software are nav-links to dedicated pages; table data fully rendered.
- `scrapes/02-ai-startups-prefilter.md` — AI Trending Startups (growth=all) before growth filter.
- `scrapes/03-growth-options.md` — Growth filter dropdown options (all/Peaked/Regular/Exploding), each a nav-link.
- `scrapes/11-startups-ai-exploding.md` — **AI + Exploding** startups, sorted by Growth (default). 30 rows with full description text + Growth/Volume/Funding/Round/Employees/Categories.
- `scrapes/12-startups-software.md` — **Software + Exploding** startups, sorted by Growth. 30 rows with full descriptions + metrics.
- `scrapes/13-startup-browserbase.md` — Browserbase detail: desc, Founded Jan 2024 / $67.5M Series B / SF, Related Startups + Related Trends.
- `scrapes/13-startup-composio.md` — Composio detail = **404 "This Page Does Not Exist"** (both `composio-d2byej` and `composio` slugs). Access failure.
- `scrapes/13-startup-fastgpt.md` — FastGPT detail: Founded Jan 2023 / 1-10 / Bootstrapped / New Delhi, Related Startups + Trends.
- `scrapes/13-startup-tiphaus.md` — Tiphaus detail: Founded Jan 2018 / 1-10 / $4.7M / Seattle, Related Startups (Kickfin competitor) + Trends.
- `scrapes/13-startup-kalodata.md` — Kalodata detail: Founded Jul 2022 / 51-100 / Bootstrapped / Jakarta, Related Startups (Fastmoss +9000% competitor) + Trends.
- `scrapes/13-startup-growthbook.md` — GrowthBook detail: Founded Jul 2020 / 11-50 / Series A / Anaheim, OSS-dev Related Startups cluster + Trends.
- `scrapes/13-startup-aiapply.md` — AIApply detail: Founded Aug 2023 / 11-50 / Pre-Seed, Related Startups (Rezi/Kickresume/Briefly) + Trends.
- `scrapes/20-db-landing.md` — Trends Database landing; category list w/ topic counts (Technology 244,196 / Productivity 100,633 / Marketing 37,916, etc.).
- `scrapes/21b-type-options.md` — Type filter dropdown (brands / non-brands / brands+non-brands), each a nav-link `?brands=true|false`.
- `scrapes/21-db-technology.md` — Technology topics, Sort=Growth, **Type=non-brands**. Top rows w/ full descriptions.
- `scrapes/22-db-productivity.md` — Productivity topics, Sort=Growth, non-brands. Top rows + descriptions.
- `scrapes/23-db-marketing.md` — Marketing topics, Sort=Growth, non-brands. Top rows + descriptions.
- `scrapes/24-topic-geo.md` — Topic detail: Generative Engine Optimization (18.1K, +8900%) + About text + Related Trends.
- `scrapes/25-topic-ai-customer-service.md` — Topic detail: AI customer service (12.1K, +99X+) + About + Related Trends.
- `scrapes/26-topic-ai-presentation-maker.md` — Topic detail: AI Presentation Maker (110K, +6400%) + About + Related Trends.
- `scrapes/31-report-23-jun-2026.md` — Weekly report 23 Jun 2026, full text. Early Bird: Path Robotics, Joyburst, Firestorm Labs, Hypershell. Tomorrow's Products: Nitric Oxide Gummies, Synthetic Data, Burnout Recovery, Portable Sauna.
- `scrapes/32-report-16-jun-2026.md` — Weekly report 16 Jun 2026, full text. Early Bird: Zeffy, InStride Health, Cymbiotika, Topmate. Tomorrow's Products: Twister Arm Trainer, Bottle Sterilizer & Dryer, AI Diagnosis, Matcha Perfume.
- `scrapes/41-meta-everything-is-ai.md` — Meta trend "Everything is AI": ring of AI-infused appliances + related meta-trends (AI Chatbots, AI Meeting Assistants, AI Marketing Tools, AI Artist Toolkit). No long analysis text on this one.
- `scrapes/41b-chip-ai-calendar.md` — chip: AI calendar 2.4K / +2400% + description.
- `scrapes/41c-chip-ai-voice-recorder.md` — chip: AI Voice Recorder 14.8K / +2500% + description.
- `scrapes/42-meta-ai-marketing-tools.md` — Meta trend "AI Marketing Tools": Background & Analysis text + chips (Posthog, Instantly AI, Deepbrain ai, 6sense, AI Presentation Maker, AI note taking, AI editor, Avoma, Fiber ai, Fourthwall, Hybrid content, Personalized content).
- `scrapes/42b-chip-ai-note-taking.md` — chip: AI note taking 49.5K / +6100% + description.
- `scrapes/42c-chip-ai-editor.md` — chip: AI editor 201K / +6000% + description.

---

## Long-list

### Theme A — AI dev/infra tools (agents, browser infra, model serving) — strong solo-builder fit
Buildable by one technical person; clear B2B/developer payment intent.

| Name | ET URL | Volume | Growth% | Funding/Round/Headcount | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|---|
| Browserbase | /startup/browserbase | 27.1K | +99X+ | $67.5M / Series B / 11-50 | Y — headless-browser infra at scale; integrates Playwright/Puppeteer/Selenium for AI agents, automation, scraping | High. Thin-slice: hosted browser-automation API for a vertical (e.g. scraping-as-a-service). One dev can ship a usable MVP. |
| Composio | /startup/composio-d2byej | 250 | +99X+ | $29M / Series A / 1-10 | Y (table, 404) — integration platform letting AI agents/LLMs use many frameworks/tools. Detail page 404 on both slugs (`composio-d2byej`, `composio`). | High. 1-10 team proves solo-scale. Niche: connectors/tool-calling layer for a specific agent use-case. |
| Baseten | /startup/baseten | 22.2K | +9400% | $585M / Series D / 101-250 | Y — serverless GPU hosting + model optimization for deploying ML models to prod | Med-High. Full platform is heavy, but a narrow "deploy this one model type" wrapper is solo-doable. Validates demand for model-serving. |
| FastGPT | /startup/fastgpt | 6.6K | +99X+ | Undisclosed / Bootstrapped / 1-10 | Y — open-source AI knowledge-base; build domain chatbots from docs/Q&A, visual workflow, API | High. Bootstrapped 1-10 + OSS proves a solo dev can build RAG-chatbot tooling and monetize hosting. |
| Abacus AI | /startup/abacus-ai | 246K | +99X+ | $90.3M / Series C / 101-250 | Y — managed end-to-end platform to build/deploy/manage AI models w/o data-science depth | Med. Huge volume = demand signal. Solo angle: a no-code "train+deploy one model" tool for a niche. |
| EnCharge AI | /startup/encharge-ai | 2.4K | +9400% | $162.9M / Series B / 11-50 | Y — in-memory AI compute hardware | Low (hardware). Noted as demand signal only; outside solo-SW scope. |
| Cornami | /startup/cornami | 720 | +9300% | $236.3M / Venture / 11-50 | Y — high-performance low-power compute hardware | Low (hardware). Demand signal only. |

### Theme B — AI vertical SaaS for regulated/professional work (legal, medical, insurance, fraud) — high payment intent
B2B buyers with budgets; one dev can build a narrow workflow tool. Compliance is the moat/risk.

| Name | ET URL | Volume | Growth% | Funding/Round/Headcount | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|---|
| Spellbook ai | /startup/spellbook-ai- | 4.4K | +99X+ | $120.9M / Debt Financing / 101-250 | Y — MS Word add-in to draft/review legal docs in-place | High. Word/Office add-in is a classic solo build; niche contract type = wedge. |
| LegalFly | /startup/legalfly | 4.4K | +99X+ | $18.5M / Series A / 51-100 | Y — AI contract review/drafting/discovery w/ anonymization, Word/SharePoint integration | Med-High. Privacy-first legal AI; solo angle = one workflow (e.g. NDA review). |
| Luminance ai | /startup/luminance-ai-tkh | 2.4K | +9300% | $165M / — / 251-500 | Y — Legal-Grade AI for contract management/analysis | Med. Demand confirmation for legal-AI niche. |
| OpenEvidence | /startup/openevidence | 270 | +8800% | $735M / Series D / 11-50 | Y — evidence-based medical insights from literature for clinical decisions | Med. Heavy domain trust needs, but RAG-over-literature is solo-buildable for a sub-specialty. |
| EvolutionIQ | /startup/evolutioniq | 1.3K | +99X+ | $63.4M / Series C / 101-250 | Y — ML to guide claims examiners; return-to-work for injured/disabled | Med. Insurance claims triage; narrow B2B. |
| Sardine ai | /startup/sardine-ai | 2.4K | +99X+ | $170M / — / 101-250 | Y — AI risk/fraud workflow + vendor consolidation for enterprises | Med. Fraud scoring is data-heavy; solo angle = one fraud signal API. |
| Ominimo | /startup/ominimo-o | 22.2K | +99X+ | $11.3M / Corporate Round / 51-100 | Y — AI-driven digital car insurance (Hungary), ML risk pricing | Low-Med. Insurance license needed; demand signal. |

### Theme C — AI content/creator tools (TTS, photo, application automation) — consumer + prosumer subscriptions
Lower trust barrier, fast to monetize via subscriptions; one dev can ship.

| Name | ET URL | Volume | Growth% | Funding/Round/Headcount | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|---|
| TTSMaker | /startup/ttsmaker | 246K | +99X+ | Undisclosed / Bootstrapped / 1-10 | Y — free TTS / online text reader, 100+ languages, 100+ voices | Very High. Bootstrapped 1-10 + 246K volume = proven solo-scale TTS SaaS. Wrap a TTS API + freemium. |
| VanceAI | /startup/vanceai | 33.1K | +99X+ | Undisclosed / Bootstrapped / 101-250 | Y — AI photo tools: upscale, sharpen, denoise, bg-removal, generation | High. Bootstrapped origin; solo angle = one photo-enhancement vertical + subscription. |
| AIApply | /startup/aiapply | 74K | +99X+ | $547.5K / Pre Seed / 11-50 | Y — automate job applications: resume matching, cover-letter gen, tracking | High. 74K volume, pre-seed, small team → very solo-buildable; clear consumer payment intent. |
| Kea ai | /startup/kea-ai- | 2.4K | +99X+ | Undisclosed / Bootstrapped / 11-50 | Y — voice AI to take restaurant phone orders / inquiries | High. Voice-agent for one vertical (restaurants); bootstrapped proof. |
| Joi ai | /startup/joi-ai | 90.5K | +99X+ | — / — / 51-100 | Y — real-time AI chat/photos/video, intimacy/companion niche (NSFW-adjacent) | Med. Huge volume + payment intent, but content-policy/payment-processor risk. Note only. |

### Theme D — AI for ops/marketing/analytics SaaS — B2B tooling
| Name | ET URL | Volume | Growth% | Funding/Round/Headcount | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|---|
| Distyl | /startup/distyl | 2.4K | +9600% | $202M / Series B / 101-250 | Y — turns operational data into natural-language insights (LLM + auto data modeling), conversational querying | Med-High. "Chat with your data" for one vertical DB is solo-buildable. |
| Eulerity | /startup/eulerity | 1.6K | +99X+ | $2.6M / Venture / 51-100 | Y — marketing automation infra/APIs, AI ad-spend optimization | Med. Marketing-automation API for SMBs; solo-buildable wedge. |
| Infurnia | /startup/infurnia | 8.1K | +8900% | $4.9M / Venture / 11-50 | Y — cloud architecture/interior design software for pros | Med. Web-based design tool; vertical CAD is heavy but a thin niche tool is doable. |
| Coralogix Ltd. | /startup/coralogix-ltd | 9.9K | +99X+ | $353M / — / 501-1000 | Y — real-time log/metric/security analytics w/ ML for software providers | Low-Med. Observability is crowded/heavy; demand signal. |
| WorkWhile | /startup/workwhile | 6.6K | +9400% | $16.5M / Series A / 1-10 | Y — hourly-labor marketplace matching workers to shifts (cognitive science) | Med. Marketplace (two-sided) is hard solo, but 1-10 team is notable. |

### Theme E — Out-of-scope (hardware/physical/defense) — noted as demand signals only
BlackSky Global (satellite imagery, +99X+), Saronic technologies (autonomous naval vessels, +99X+), Impossible Metals (ocean-floor mining, +99X+), Earth AI (minerals exploration, +8800%), Nevermined (blockchain data monetization, +99X+). All outside a solo SW builder's scope — recorded for completeness.

### Theme F — Dev/product tooling SaaS (open-source friendly, solo-buildable) — from Software list
Many are OSS or single-purpose tools a solo dev can clone-and-niche; clear B2B/dev payment intent.

| Name | ET URL | Volume | Growth% | Funding/Round/Headcount | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|---|
| GrowthBook | /startup/growthbook | 18.1K | +9700% | Series A / 11-50 | Y — OSS feature-flagging + A/B testing on your own data | High. OSS proves solo-buildable; niche = managed flags/experiments for one stack. |
| PostHog | /startup/posthog | 110K | +8200% | $107.1M / Series D / 101-250 | Y — product analytics: session replay, flags, A/B, surveys, JS autocapture | Med. Huge demand; solo angle = lightweight analytics for a specific framework. |
| Penpot | /startup/penpot | 74K | +8400% | $20M / Series A / 11-50 | Y — OSS design/prototyping bridging design↔code, eliminates handoff | Med-High. OSS; solo niche = plugin/codegen on top of design files. |
| Arcade ai | /startup/arcade-ai-y | 14.8K | +8100% | $12M / Seed / 11-50 | Y — AI product-creation platform; turn ideas into products | Med. "AI builds your product" wedge; solo angle = one product category generator. |
| Relevance ai | /startup/relevance-ai-7t29 | 33.1K | +8600% | $37M / Series B / 51-100 | Y — build autonomous AI agent "teams" to automate processes | High. Agent-orchestration is squarely in ICP skillset; niche vertical agents. |
| Gretel ai | /startup/gretel-ai | 1K | +8800% | $67.6M / Series B / 51-100 | Y — synthetic/anonymized data generation via API for dev/test | Med-High. API product; solo angle = synthetic data for one regulated vertical. |
| Tripo ai | /startup/tripo-ai | 165K | +8500% | Undisclosed / Bootstrapped / 11-50 | Y — generate 3D models from image/text (3D print, VR, gaming) | High. Bootstrapped + 165K vol = proven; wrap 3D-gen model + subscription. |
| Morelogin | /startup/morelogin | 40.5K | +99X+ | Undisclosed / Bootstrapped / 51-100 | Y — anti-detect browser; multi-account, custom fingerprints (Chrome/Firefox) | Med. Bootstrapped scale; gray-area but strong payment intent (agencies/multi-account ops). |

### Theme G — Vertical B2B SaaS niches (hospitality, real estate, nonprofit, construction, rentals) — clear payers
Narrow workflow tools; one dev can ship the MVP. High payment intent from SMBs in the vertical.

| Name | ET URL | Volume | Growth% | Funding/Round/Headcount | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|---|
| Zeffy | /startup/zeffy- | 110K | +99X+ | $4.2M / Seed / 11-50 | Y — 100%-free donation/fundraising platform for nonprofits (no platform/CC fees) | Med. Payment-rails heavy, but 110K vol shows demand; solo niche = one nonprofit workflow. |
| Tiphaus | /startup/tiphaus | 22.2K | +99X+ | $4.7M / Venture / 1-10 | Y — automate tip calc/distribution for hospitality; POS integration, compliance | High. 1-10 team! Narrow, integration-driven; very solo-buildable. |
| Hosthub | /startup/hosthub | 6.6K | +8800% | $1.1M / Venture / 11-50 | Y — channel manager + PMS for short-term rentals (Airbnb/Vrbo/Booking sync) | High. Calendar/booking sync is solo-buildable; clear SMB payers. |
| Northspyre | /startup/northspyre | 2.4K | +9700% | $32.5M / Series B / 51-100 | Y — real-estate development project intelligence/automation | Med. Vertical PM tool; solo angle = one project-type tracker. |
| Constrafor | /startup/constrafor | 1K | +8400% | $377.8M / Debt / 51-100 | Y — construction SaaS + fintech for GCs/subcontractors back-office | Med. Construction back-office; fintech part heavy, SaaS part doable. |
| Kalodata | /startup/kalodata | 246K | +99X+ | Undisclosed / Bootstrapped / 51-100 | Y — TikTok-ecommerce analytics: find creators/products to grow | Very High. Bootstrapped + 246K vol; data/analytics scraper is squarely solo-buildable. |
| Reply io | /startup/reply-io | 2.9K | +8400% | $400K / Seed / 101-250 | Y — AI sales-engagement/SDR multichannel lead engagement | Med. Crowded space; solo niche = one outbound channel automation. |

### Theme H — Security / data-privacy SaaS — high payment intent, heavier build
| Name | ET URL | Volume | Growth% | Funding/Round/Headcount | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|---|
| Detectify AB | /startup/detectify-ab | 170 | +99X+ | $42M / Venture / 11-50 | Y — External Attack Surface Mgmt; automated crowdsourced vuln scanning | Med. Scanning-as-a-service for one asset type is solo-doable. |
| Cyera | /startup/cyera | 22.2K | +9700% | $1.7B / — / 1001-5000 | Y — data discovery/classification + continuous controls for compliance | Low. Enterprise-heavy; demand signal. |
| Robin ai | /startup/robin-ai | 5.4K | +8300% | $68.3M / Series B / 101-250 | Y — legal M&A contract automation + GenAI due-diligence reports | Med. Narrow legal-AI; solo angle = one contract type. |
| NinjaOne | /startup/ninjaone | 60.5K | +8900% | $761.5M / — / 1001-5000 | Y — IT RMM/endpoint management for MSPs/IT teams | Low. Mature/heavy; demand signal. |

### Startup detail-page reads (PRIORITY 1 deep-reads — 6 pages, descriptions read in full)

> **표기 보완 (2026-06-30)**: 위 Themes A-H의 스타트업 중 개별 startup detail 페이지(`/startup/` scrape 파일 존재)를 열어 전문 읽은 것은 아래 6개(Browserbase·FastGPT·Tiphaus·Kalodata·GrowthBook·AIApply)뿐. 나머지 Themes A-H 항목의 `Y — [설명]`은 `Y (table) — [설명]` 의미 (scrapes/11 또는 12에서 테이블 행 설명 읽음). Composio = `Y (table, 404)` (위에서 수정됨).
Each below was opened; "Related Startups" carry their own read descriptions = additional candidates with payment intent. "Related Trends" growth% shown signal real brand-search demand (incl. "cost", "free trial", "alternative" = payment intent).

- **Browserbase** (Jan 2024, $67.5M Series B, SF) — headless-browser infra for AI agents/automation/scraping. Related Startups: **Tavily +6000%** (web-data/search/RAG API for AI agents — strong solo candidate), Burp Suite +129% (web sec testing), Losant +63% (IoT), Dash Systems +129% (drones). Related Trends incl. "browserbase gemini +3900%", "browserbase alternatives +133%", "browserbase pricing +84%".
- **FastGPT** (Jan 2023, 1-10, Bootstrapped, New Delhi) — OSS RAG knowledge-base/chatbot builder. Related Startups: **Swim ai +4500%** (real-time AI data), **Crisp.chat +1500%** (multichannel chatbot SaaS — solo-buildable), Cribl +786% (data infra), **Kintone +84%** (no-code business apps). Related Trends: "fastgpt dify coze +900%", "fastgpt ollama deepseek +900%", "fastgpt vs ragflow +900%".
- **Tiphaus** (Jan 2018, 1-10, $4.7M Venture, Seattle) — automated tip calc/distribution for hospitality, POS-integrated. Related Startups: **Kickfin +347%** (cashless tipping — direct competitor, niche has multiple payers), restaurant workforce-mgmt SaaS +139%, Good Game Network +750% (poker, irrelevant), Nomentia +267% (treasury). Related Trends heavy on "tiphaus app/employee app/login" = real product-brand demand.
- **Kalodata** (Jul 2022, 51-100, Bootstrapped, Jakarta) — TikTok-ecommerce analytics (find creators/products). Related Startups: **Fastmoss +9000%** (TikTok Shop analytics — direct competitor, hot niche), Chartmetric +467% (artist analytics), Fivetran +538% (ETL), Piano.io +108% (media monetization). Related Trends: "kalodata winning product +900%", "does kalodata have a free trial +1900%" (payment intent), "kalodata api +321%", "kalodata como usar/brasil" (LATAM demand).
- **GrowthBook** (Jul 2020, 11-50, Series A, Anaheim) — OSS feature-flagging + A/B testing on your own data. Related Startups (OSS-dev cluster): **appwrite +1400%** (OSS backend-as-a-service — strong solo candidate), **Airbyte +1267%** (OSS ELT/data integration), **PostHog +8200%** (product analytics), **OpenReplay +3100%** (OSS session replay). Related Trends: "growthbook next js +900%", "growthbook feature flags +100%".
- **AIApply** (Aug 2023, 11-50, Pre-Seed, $547.5K) — AI job-application automation (resume match, cover letters, tracking). Related Startups: **Rezi ai +5300%** (ATS resume builder), **Briefly ai +1600%** (meeting transcription/summaries — separate hot theme), Kickresume +580/633% (AI resume/CV). Related Trends: "aiapply cost +320%", "aiapply free alternative +1900%", "aiapply browser extension +900%".

### Theme I — Candidates surfaced via Related Startups (descriptions read on detail pages)
| Name | ET URL | Growth% (related-ctx) | Desc-read? | Solo-builder fit |
|---|---|---|---|---|
| Tavily | /startup/tavily | +6000% | Y — web-data/search/extraction/crawl APIs optimized for AI agents + RAG, reduces hallucinations | Very High. Pure API product squarely in ICP (LLM agents). Niche: RAG-data API for one domain. |
| Fastmoss | /startup/fastmoss | +9000% | Y — TikTok Shop analytics: sales data, trending products/creators/shoppable videos | Very High. Scraper+analytics; same niche as Kalodata, both exploding = validated demand. |
| appwrite | /startup/appwrite | +1400% | Y — OSS backend-as-a-service (auth, realtime DB, storage, functions) | High. OSS; solo angle = managed hosting / vertical BaaS. |
| Airbyte | /startup/airbyte | +1267% | Y — OSS ELT/data-integration with customizable connectors | Med-High. Solo angle = niche connector marketplace. |
| OpenReplay | /startup/openreplay | +3100% | Y — OSS session replay & monitoring for web apps | High. OSS; solo angle = managed session-replay for one framework. |
| Rezi ai | /startup/rezi-ai | +5300% | Y — ATS-optimized AI resume builder | High. Classic solo SaaS; crowded but exploding demand. |
| Briefly ai | /startup/briefly-ai | +1600% | Y — auto meeting transcription + summaries + action items | High. Meeting-AI is core ICP (LLM); solo-buildable wedge. |
| Crisp.chat | /startup/crisp-chat | +1500% | Y — multichannel chatbot SaaS (web, Messenger, WhatsApp, IG, Line) | High. Chat widget + integrations is solo-buildable for a niche. |
| Swim ai | /startup/swim-ai | +4500% | Y — real-time contextual AI data platform / continuous intelligence | Med. Streaming infra heavy; demand signal. |
| Kintone | /startup/kintone | +84% | Y — no-code custom business app/workflow builder | Med. No-code builder is heavy but a vertical template set is doable. |

> Note (out-of-scope demand signals from related lists): Burp Suite, Losant (IoT), Dash Systems (drones), Good Game Network (poker), Nomentia (treasury), Chartmetric (music), Fivetran (ETL, enterprise) — recorded but lower solo fit.

## Long-list — PRIORITY 2: Trends Database (rising generic demand, no dominant brand)
Sort=Growth, Type=non-brands (note: some brand names still leak through ET's classifier — flagged below). These are generic demand topics → buildable without fighting an incumbent brand. Volume/Growth as of 2026-06-30, 5-yr timeframe.

### Theme J — AI search visibility / GEO / AEO tooling (exploding cluster, software-buildable) — STRONGEST generic-demand signal
The whole AI-SEO family is exploding simultaneously → real category formation. Detail-read GEO Related Trends include explicit "**tools +504%**", "services +171%", "agency +488%", "github +4900%" = demand for buildable tools.

| Topic | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| Generative Engine Optimization (GEO) | /topic/generative-engine-optimization-S2QRwjSz | 18.1K | +8900% | Y (topic detail) — optimize content for visibility in AI-generated answers | Very High. Build a GEO audit/tracking tool (does brand X appear in LLM answers). Clear B2B/marketer payment intent. |
| AI SEO | /topic/ai-seo | 33.1K | +5700% | Y (table) — use AI to optimize pages for rankings | High. AI-SEO assistant / content optimizer. |
| Answer Engine Optimization (AEO) | /topic/answer-engine-optimization- | 6.6K | +5500% | Y (table) — optimize for voice/assistant direct answers, structured data | High. AEO checker/schema generator. |
| Programmatic SEO | /topic/programmatic-seo | (in marketing list) | exploding | Y (table) | High. pSEO page generator is a classic solo SaaS. |
| Zero click searches | (topic) | 40 | +99X+ | Y (table) — SERP-answer queries | Med. Low volume; concept, supports GEO/AEO thesis. |

### Theme K — AI content generation tools (huge volume, consumer+prosumer subscriptions)
| Topic | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| AI video generator | (marketing topic) | 1.5M | +7100% | Y (table) — ML automates video creation | Med-High. Huge volume; wrap a video-gen model for one niche (e.g. faceless shorts). Incumbents exist. |
| AI music generator | (marketing topic) | 246K | +6300% | Y (table) — generate compositions for video/games | Med. Wrap model + licensing-clean library. |
| AI Presentation Maker | /topic/ai-presentation-maker | 110K | +6400% | Y (topic detail) — input topic → full 10-slide deck | High. Detail-read: demand for "free/without watermark" (freemium path); incumbent = Gamma (+235% branded). |
| AI text generator | (marketing topic) | 40.5K | +5900% | Y (table) — NLP writes/summarizes/translates | Med. Crowded; niche vertical writer. |
| AI resume creator | (productivity topic) | 1K | +7200% | Y (table) — AI tailors resumes to job desc, ATS-pass | High. Solo SaaS; matches Rezi/AIApply demand. |
<!-- AI Presentation/slide tools 중복 행 제거 (2026-06-30): AI Presentation Maker가 위 행에 /topic/ai-presentation-maker URL + Y(topic detail)로 이미 등록됨 -->

### Theme L — AI agents / assistants / automation (generic demand, ICP core)
| Topic | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| AI customer service | /topic/ai-customer-service-voamDNbP | 12.1K | +99X+ | Y (topic detail) — chatbots/virtual assistants, 24/7 support | High. Detail-read: demand for "software/platform/bots/github". Niche vertical support agent. |
| AI administrative assistant | /topic/ai-administrative-assistant | 320 | +99X+ | Y (table) — automate scheduling/email/data-entry via NLP | High. Squarely ICP (LLM agent). Niche exec-assistant agent. |
| AI fraud detection | (tech topic) | 3.6K | +99X+ | Y (table) — anomaly detection/predictive modeling for fraud | Med. Data-heavy; one fraud-signal API doable. |
| Reworkd (web data pipeline) | (productivity topic) | 320 | +7300% | Y (table) — automate scan→code→extract→validate→output web data | High (theme). Validates scraping-automation niche (cf. Browserbase/Tavily). |
| Hyper-personalization | (marketing topic) | 2.9K | +6200% | Y (table) — real-time AI tailored content/offers | Med. Personalization API for one channel. |

### Theme M — AI/ML infra & security concepts (ICP fine-tuning/quant skills apply)
| Topic | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| Low rank adaptation (LoRA) | (tech topic) | 3.6K | +99X+ | Y (table) — efficient fine-tuning via low-rank matrices | High (ICP). Tooling/service around LoRA fine-tuning/hosting. |
| Data poisoning | (tech topic) | 4.4K | +99X+ | Y (table) — adversarial attack on ML training data | Med. Model-integrity/scanning tool. |
| AI data privacy | (tech topic) | 480 | +99X+ | Y (table) — protect/comply for data in AI systems | Med. Privacy/PII-redaction tool for LLM pipelines. |
| Memory bandwidth | (tech topic) | 1.6K | +99X+ | Y (table) — data read/write rate, HPC/GPU perf | Low (hardware concept). Signal only. |

### Theme N — Fractional-exec / service-marketplace demand (non-SW but tool/directory angle)
| Topic | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| Fractional CEO | (productivity/tech topic) | 1.3K | +99X+ | Y (table) — part-time exec leadership for SMBs/startups | Med. Marketplace/directory or matching SaaS for fractional execs. |
| Fractional COO | (productivity topic) | 2.9K | +7700% | Y (table) — part-time operational leadership | Med. Same marketplace thesis; two exploding terms = real trend. |
| UGC creator | (marketing topic) | 135K | +7400% | Y (table) — creators making branded photo/video content | Med. Creator-brand marketplace / management tool. |

> Brand-leak note (appeared despite Type=non-brands): Plaud Note (110K, +8800%, AI notetaking hardware), shottr (33.1K, macOS screenshot app), Sweepy app (2.4K, cleaning scheduler), Viwoods (9.9K, e-paper tablet), Etsyhunt (4.4K, Etsy-SEO tool), Symfonium (14.8K, Android music player), Reworkd (web-data SaaS). Etsyhunt + Reworkd reveal buildable niches (marketplace-SEO tools; web-data automation). Plaud Note/Viwoods = hardware (out of scope).

## Long-list — PRIORITY 3: Reports Library (curated weekly, analysis read in full)
Note: both reports this fortnight skew physical/wellness/defense. The software-buildable entries (with the analysts' reasoning) are below; physical entries listed at the end as out-of-scope.

### Theme O — Vertical SaaS w/ desk-sized market data (from report analyses) — high confidence, sized markets
| Name (report entry) | ET search-trend URL | Why rising (analyst reasoning, read) | Market size (from report) | Solo-builder fit |
|---|---|---|---|---|
| Zeffy (Fundraising Software meta trend) | /topic/zeffy-JA4SbddA | Y (report) — No-fee nonprofit fundraising (donations/tickets/raffles/auctions); revenue = optional donor tips (~50% tip). $2B processed, 100K nonprofits, $4.5M raised, expanding to UK. | US giving $590B/yr ($392B individuals); **1.9M nonprofits**; 67% adopting purpose-built tools. Competitors: Givebutter (all-in-one), Aplos (charity accounting, 65K+ orgs). | High (niche). Donation/forms/CRM for one nonprofit sub-vertical is solo-buildable. Fee-free model is the wedge. |
| Topmate (Creator Monetization Tools meta trend) | /topic/topmate | Y (report) — India creator storefront for mentoring/courses/paid meetings; 300K+ creators, 1M+ bookings, $10M creator earnings, takes 10%, **profitable**, $1.13M @ $4M val. | Creator economy **$250B**; 2M+ six-figure creators; income diversifying from brand deals (21.2% now merch/affiliate). Competitors: Kajabi (75M end-users), Stan Store ($35M ARR link-in-bio). | Very High. Booking/storefront/link-in-bio for a creator niche = classic solo SaaS w/ take-rate revenue. |
| Synthetic Data (AI Guardrails meta trend) | /topic/synthetic-data | Y (report) — Artificially-generated data mirroring real data; used when real data blocked by privacy/scarcity/legal (healthcare records, self-driving edge cases). | Market **34% CAGR, >$10B by 2035**. Ties to startup Gretel ai (+8800%). | High (ICP). Synthetic-data generator API for one regulated vertical (e.g. healthcare PII-free training sets). |
| AI Diagnosis / Medical AI (meta trend) | /topic/ai-diagnosis | Y (report) — Consumer + clinical AI symptom/triage tools. Ubie 13M MAU; Aidoc 1K+ facilities/60M scans-yr; Harvard: AI 67% ER-triage accuracy vs 50-55% humans. | AI healthcare **$50B → $505B by 2033, CAGR 38.9%**; 80%+ US physicians use AI. Sub-niches: **AI medical scribe** (clinical notes from ambient listening, cut burnout 21.2%), AI radiology. | Med (regulated). AI medical scribe for one specialty is the most solo-buildable wedge; trust/compliance is the barrier. |

### Theme P — Report entries OUT of scope (physical/defense/wellness) — recorded for completeness
- **Path Robotics** (Early Bird, 23 Jun) — AI welding robots; Physical AI meta trend (PwC: ~$500B by 2030). Hardware.
- **Joyburst** (23 Jun) — sugar-free/protein-soda drinks; Protein Soda meta trend (~$2B RTD-protein). Physical CPG.
- **Firestorm Labs** (23 Jun) — mobile 3D-printed military drone factories; $82M Series B. Defense hardware.
- **Hypershell** (23 Jun) — human exoskeleton ($699+, 20K sold); Next-Gen Wearables meta trend ($119B→$254B). Hardware.
- **Nitric Oxide Gummies / Burnout Recovery / Portable Sauna** (23 Jun, Tomorrow's Products) — supplements/wellness/physical. Burnout Recovery *could* support a mental-health app angle but is a lifestyle trend, not a product.
- **InStride Health, Cymbiotika** (16 Jun, Early Bird) — pediatric anxiety care / supplements. Out of solo-SW scope.
- **Twister Arm Trainer / Bottle Sterilizer & Dryer / Matcha Perfume** (16 Jun, Tomorrow's Products) — physical consumer goods.

## Long-list — PRIORITY 4: Meta Trends (narrative clusters + sub-trend chips with data)

### "Everything is AI" (`/pro/meta-trends/everything-is-ai`)
No long Background/Analysis text — it's a ring visualization. Narrative = AI is being embedded into everyday products. Sub-trend chips (mostly AI-infused **physical appliances → out of solo-SW scope**): AI microwave, AI coffee maker, AI planter, AI Air Fryer, AI grill, AI vacuum, AI crib, AI Fridge, AI security camera, AI Lawnmower, AI calendar, AI Ring, AI dishwasher, AI earbuds, AI Robot vacuum, AI webcam, AI projector, AI Bird Feeder, AI Voice Recorder, AI Mirror. Related meta-trends: AI Artist Toolkit, AI Chatbots, AI Meeting Assistants, AI Marketing Tools.
Chips clicked (software-relevant, data + description read):
| Sub-trend | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| AI calendar | /topic/ai-calendar-YfPpSiZz | 2.4K | +2400% | Y (chip) — ML scheduling assistant; predicts needs, auto-arranges meetings | High. Niche scheduling agent. |
| AI Voice Recorder | /topic/... (chip) | 14.8K | +2500% | Y (chip) — smart recorder w/ real-time transcription, noise reduction, keyword tagging | Med-High. App layer is solo-buildable (cf. Plaud Note hardware incumbent). |

### "AI Marketing Tools" (`/pro/meta-trends/ai-marketing-tools`) — directly ICP-relevant
Background & Analysis (read): predictive analytics + automated content + segmentation; global AI-marketing spend grew 27% (2023); **market projected $107.5B by 2028**; demand fueled by **SMBs** automating repetitive tasks + optimizing ad spend. → SMB-targeted AI marketing tools = strong solo-builder thesis.
Sub-trend chips: Posthog, Instantly AI (cold-email automation), Deepbrain ai (AI video/avatars), 6sense (B2B intent/ABM), AI Presentation Maker, AI note taking, AI editor, Avoma (meeting AI), Fiber ai (outbound automation), Fourthwall (creator storefront), Hybrid content, Personalized content.
Chips clicked (data + description read):
| Sub-trend | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| AI note taking | /topic/... (chip) | 49.5K | +6100% | Y (chip) — NLP capture/transcribe/summarize/action-items, integrations | High (ICP). Meeting/note AI for a niche; ties to Briefly ai/Avoma. |
| AI editor | /topic/... (chip) | 201K | +6000% | Y (chip) — AI photo/video editing (Pixlr, Luminar Neo); auto-adjust, generation | Med-High. Huge volume; wrap editing model for one use-case. |

> Additional candidates named on AI Marketing Tools chips (not individually opened — names + category only, NOT counted as description-read evidence): Instantly AI (cold email), Avoma (meeting AI), Deepbrain ai (AI avatars/video), Fiber ai (outbound), Fourthwall (creator storefront), 6sense (ABM), Hybrid content, Personalized content. These are leads to verify in a later pass.

---

### Theme Q — HR Exploding 후보 (결함 4 보강 — 수집 2026-06-30, scrapes/51-db-hr.md)
Solo-builder HIGH 이상 항목만. 출처: ET Pro HR 카테고리 Growth=Exploding 필터.

| Topic | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| AI career coach | /topic/ai-career-coach | 1.3K | +9200% | Y (table) — AI-driven personalized career guidance, interview prep, job strategy | High. B2C SaaS; clear pain-point (job seekers). AI coaching = ICP skillset. |
| AI interview practice | /topic/ai-interview-practice | 5.4K | +6200% | Y (table) — AI simulates interviews, real-time feedback on answers, tone, confidence | High. Solo-buildable: STT + LLM feedback loop. Clear consumer WTP. |
| Bunch ai | /startup/bunch-ai | 110 | +5800% | Y (table) — AI leadership micro-coaching app, 2-min daily sessions for managers | Med. Volume low; B2B SMB angle (team lead upskilling). Niche but buildable. |
| AI recruitment | /topic/ai-recruitment | 14.8K | +5900% | Y (table) — AI automates sourcing, screening, scheduling in hiring pipelines | Med. B2B, workflow heavy. Solo angle = one step (e.g. AI phone screen). |

> Note: `AI resume creator` (1K, +7200%) from HR category overlaps with existing Theme K entry — already recorded.

### Theme R — Cybersecurity Exploding 후보 (결함 4 보강 — 수집 2026-06-30, scrapes/52-db-cybersecurity.md)
Solo-builder HIGH 이상 항목만. 출처: ET Pro Cybersecurity 카테고리 Growth=Exploding 필터.

| Topic | ET URL | Volume | Growth% | Desc-read? | Solo-builder fit |
|---|---|---|---|---|---|
| Tonic ai | /startup/tonic-ai | 2.9K | +7500% | Y (table) — privacy-safe synthetic data generation for dev/test/ML; replaces real PII | High. B2B API product; solo angle = synthetic data for one vertical (fintech/healthcare). Overlaps Theme O synthetic-data entry. |
| Projectdiscovery | /startup/projectdiscovery | 4.4K | +6900% | Y (table) — cloud attack surface auto-scan, open-source EASM; dev-friendly | High. OSS base (solo-buildable SaaS on top); security-dev B2B. |
| Infisical | /startup/infisical | 27.1K | +5300% | Y (table) — open-source secret mgmt / team secrets sync; self-host or cloud SaaS | High. OSS + SaaS model; 27.1K volume; team dev tooling = clear B2B WTP. |
| Deepfake detection | /topic/deepfake-detection | 8.1K | +5200% | Y (table) — AI-generated media detection (image/video/audio); growing enterprise+media demand | High (ICP). API product: detect deepfakes in uploaded media. ICP skills (ML) apply. |
| AI governance framework | /topic/ai-governance-framework | 4.4K | +9300% | Y (table) — responsible AI deployment standards, auditing, compliance | Med. Consulting/tool; solo angle = AI policy checklist generator or audit tool. |

---

## 규칙 1 — Access-failure checklist
- [ ] https://ko.semrush.com/app/exploding-topics/startup/composio-d2byej AND .../startup/composio — open Composio startup detail (Related Startups/Trends) — both slugs return "This Page Does Not Exist." (404). Core row data (desc/growth/volume/funding) was still captured from the AI/software table snapshots; only the detail page is unavailable. — 2026-06-30
- [ ] https://ko.semrush.com/app/exploding-topics/topic/generative-engine-optimization- — first attempt 404'd because the listing's visible slug was truncated; RESOLVED by using full mixed-case slug `generative-engine-optimization-S2QRwjSz` (succeeded). Logged for audit; no further action needed. — 2026-06-30
- NO-EMPLOYEES filter on Trending Startups: not separately operated. Mitigated per instructions by recording the headcount column for every row (present in scrapes 11 & 12). Not a content failure. — 2026-06-30

(All four PRIORITY sections completed; no blocking access failures remain. The Composio detail 404 is the only unrecovered item — its table-level data is captured, so it is non-blocking. Per CLAUDE.md 규칙 2, the Composio detail page should be retried via browsermcp in a follow-up pass; alternate source = the company's own site / Crunchbase.)

## Recency notes
- All ET data pulled live 2026-06-30 (5-year timeframe default). Trend growth/volume figures are current as of today.
- Weekly reports dated 23 Jun 2026 and 16 Jun 2026 — both within 2 weeks, fresh.
- Growth values shown as "+99X+" are ET's cap (≥9900%); exact magnitude is censored above that ceiling — treat "+99X+" as "≥ ~+9900%", not a precise figure.
- Market-size figures inside report analyses (e.g. $107.5B AI-marketing by 2028; $505B AI-healthcare by 2033; $250B creator economy; $10B synthetic data by 2035) are ET's cited third-party sources (PwC, Grand View, Mordor, Precedence, etc.), dated 2023-2026 — generally <12 months but each should be re-verified at its source before use in a business case.
- ET Type=non-brands filter is imperfect: several brands (Plaud Note, shottr, Sweepy, Viwoods, Etsyhunt, Symfonium, Reworkd) leaked into "non-brands" topic lists. Flagged inline.

