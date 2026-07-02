# Supply Chain & Logistics — Pass B (Opportunity Hunt)

Filters: Sort By=Discovered Date, Growth=Regular, Type=Non-Brands (URL: supply-chain-regular-topics-by-discovered-date?brands=false)
Method: browser_navigate → wait 2s → browser_snapshot → python regex parse of DOM text.
Timestamp: 2026-07-01 (KST, current run)

## Page 1/2 (29 rows) — Topic | Volume | Growth

1. Ai automation | 60.5K | +3700%
2. Ai mapping | 5.4K | +1900%
3. QR code sticker | 74K | +155%
4. Frozen kimbap | 1.9K | +4300%
5. Ai strategy | 5.4K | +3300%
6. Duty drawback | 4.4K | +36%
7. Export & import business | 14.8K | +533%
8. Drone startups | 320 | +1333%
9. Web3 | 90.5K | +800%
10. Geographic information system | 550K | +125%
11. Mini inkless printer | 170 | +2000%
12. scoutly | 50 | +112%
13. Redshift | 60.5K | +61%
14. Dropshipping | 1M | +36%
15. Wax melter | 14.8K | +6%
16. Configure, price and quote | 90 | +88%
17. Business Process Outsourcing | 9.9K | +150%
18. Business process management | 12.1K | +116%
19. Smell proof bag | 18.1K | +30%
20. Flywheel effect | 3.6K | +171%
21. Global capability center | 8.1K | +7000%
22. Carbon accounting software | 1K | +5100%
23. Go to market strategy | 18.1K | +137%
24. B2B BNPL | 320 | +3600%
25. Esg fashion | 40 | +1167%
26. Construction job costing software | 50 | +4800%
27. Dao tracking | 33.1K | +104%
28. extra space | 33.1K | +55%
29. Decentralized identifier | 590 | +2600%

## Page 2/2 (11 rows) — Topic | Volume | Growth

1. Crypto operating system | 140 | +1500%
2. IIoT | 12.1K | +105%
3. Micro-Fulfillment | 880 | +2600%
4. Contingent worker | 22.2K | +51%
5. Exynos | 40.5K | +24%
6. Blockchain certificates | 320 | +514%
7. Vendor-managed inventory | 4.4K | +2900%
8. cloudfront | 74K | +140%
9. Enterprise Knowledge Graph | 480 | +6100%
10. Kanban | 301K | +18%
11. Tobacconist | 135K | +76%

## Rule 1 note (not a failure, sampling boundary reached naturally)
Requested `&page=3` returned the app's generic "This Page Does Not Exist / random trend" fallback card (a single unrelated Fashion topic "Cropped blazer", no "Database /" breadcrumb) — confirms the non-brand/regular filtered list for this category is exhausted at 40 total rows (2 pages), not a block/error. Logged here per Rule 1 spirit even though it resolved as "0 results / end of list," not a true access failure.

## Summary
Total rows captured: 40 (2 pages — genuinely smaller candidate pool, consistent with this category's smaller overall topic count of 24,615 vs 100K+ for most others). Software candidates: **Ai automation** (60.5K, +3700% — high volume, generic term, cross-industry applicability), **Ai strategy** (5.4K, +3300% — 3rd independent category repeat: Industry→Retail→Supply Chain, strong B2B-AI-adoption signal), **Carbon accounting software** (1K, +5100% — ESG/compliance niche, low volume but high growth, matches solo-SaaS profile), **Construction job costing software** (50, +4800% — extremely low volume, vertical niche, likely too narrow), **Global capability center** (8.1K, +7000% — B2B services/consulting term, not software), **Enterprise Knowledge Graph** (480, +6100% — data/AI infra term, matches LLM-agent skill but enterprise-sales-heavy), **Vendor-managed inventory** (4.4K, +2900% — established ERP-module concept, crowded), **Micro-Fulfillment** (880, +2600% — capital-intensive logistics infra, poor solo-fit), **B2B BNPL** (320, +3600% — fintech, regulatory-heavy). No standout novel software opening; category confirms poor solo-indie-hacker fit overall (capital-intensive logistics/hardware + enterprise-sales B2B dominate both passes).
