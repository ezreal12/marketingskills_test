# SparkToro MCP 결과 — report_id=551634c45962 (Canadian enterprise IT network security professionals)
오늘 날짜: 2026-07-02

## get_demographics
- gender: male 79.5% / female 20.3%
- age: 26-35=36%, 36-50=42.1% (peak core), 18-25=10%, 51-65=11.2%
- salary: 45k-70k=56.9%(최다), 70k-100k=24.6%, 100k-250k=11.6%
- title_role top: engineering 41.5%, systems administrator 9.8%, operations 4.4%, security analyst 3.5%, senior systems administrator 2.8%, senior security analyst 1.4%
- industry top: information technology and services 35.6%, computer and network security 8.1%, telecommunications 6.0%, computer software 4.1%, computer networking 4.0%, government administration 3.8%
- company_employee_count: 10001+=24.1%(최다, 엔터프라이즈), 1001-5000=15.4%, 51-200=11.2%
- years_experience: 11-20년=44.7%(최다), 21-30=27.5% — 시니어층 중심
- education: high school표기99.66%는 SparkToro의 최소학력 필드artifact, degree_type 기준 bachelors 26.3%/masters 14.0%가 실질
- top skills: security 30.6%, network security 28.7%, networking 28.0%, active directory 26.8%, windows server 26.5%, firewalls 20.8%, vmware 19.4%, cisco technologies 17.8%, vpn 15.7%
- geography: 100% Canada. state: Ontario 52.7%, BC 11.0%, Quebec 10.3%, Alberta 10.3%. city: Toronto 21.2%, Ottawa 8.9%, Montreal 7.9%, Calgary 6.0%, Vancouver 5.9%
- school_name top: Algonquin College 2.9%, Ryerson 2.6%, Seneca College 2.5%, U Toronto 2.0%, U Waterloo 1.8%

## get_tam
- estimated_population: 82,000
- YoY growth: +3.8%
- estimated_market_value: $8.2B USD
- rationale: BLS OES Information Security Analysts(SOC 15-1212) May 2022 기준 163,350명 base, 50% large-firm employment share(US Census BDS) 적용, 평균연봉 $100,000(BLS OES) — **주의: 미국 BLS 데이터를 기반으로 한 미국 벤치마크를 캐나다 오디언스에 적용한 방법론으로 보임(원문 rationale에 캐나다 소스 언급 없음, 미검증 가정 필요)**

## get_networks (플랫폼 과다지수, top by score)
1. youtube.com 94.7 (2026-04 rank1) — 최근 하락추세(2024-11:100→2026-04:94.7)
2. reddit.com 78.8 — 최근 반등(2025-11:72.2→2026-04:78.8)
3. facebook.com 78.2
4. linkedin.com 72.1
5. instagram.com 67.5
6. github.com 63.5 (change +58.2% YoY 급상승)
7. x.com 59.8
8. medium.com 48.6
9. tiktok.com 43.0
10. quora.com 31.1 (급락 -49.2%)
- discord.com 29.6, slack.com 15.0, telegram.org 12.5

## get_websites (top 25 도메인, affinity score)
1. cybermagazine.com 89.0 (hidden_gem:true, DA47) — 순수 보안업계지
2. threatpost.com 87.9 (DA79)
3. securityintelligence.com 83.8 (IBM 운영, DA79)
4. fortinet.com 23.5
5. anthropic.com 21.9 (⚠️ 카테고리 오분류 "Universities_and_Colleges" — cross_domain_count 82,782로 매우 광범위해 신뢰도 낮음)
6. paloaltonetworks.com 21.7
7. bestbuy.ca 19.7 (⚠️ 일반소비 사이트, 오디언스 특이성 낮을 수 있음)
8. thehackernews.com 19.2
9. virustotal.com 18.6
10. bleepingcomputer.com 16.9
11. mitre.org 16.6, crowdstrike.com 16.0, checkpoint.com 14.7, owasp.org 13.7, sentinelone.com 13.5, redhat.com 13.4, gartner.com 13.2, vmware.com 13.0, crn.com 13.0, broadcom.com 12.7
- 순수 보안업계 매체: cybermagazine, threatpost, securityintelligence, thehackernews, bleepingcomputer — PR/콘텐츠 배포 타깃 후보

## get_press (뉴스/미디어, top by score)
1. yahoo.com 43.1
2. bbc.com 27.0
3. forbes.com 23.3
4. nytimes.com 23.2
5. substack.com 23.1
6. reuters.com 22.1
7. theguardian.com 20.3
- 보안 전문지가 press 리스트엔 없음(일반 뉴스매체 위주) — 업계 특화 PR타깃은 get_websites의 threatpost/thehackernews/bleepingcomputer 활용 권장

## get_youtube (top by raw_score)
1. Techstrong TV (securityboulevard.com) 21,100 subs, raw_score 107
2. TrendAI (Trend Micro AI security) 45,300 subs, raw_score 45
3. VMware 99,200 subs, raw_score 43.6
4. The ASF(Apache) 21,500 subs
5. Fortinet 94,600 subs
6. Palo Alto Networks 41,300 subs
7. Hack The Box 80,300 subs (topic_bonus 10, 커뮤니티형 채널)
8. CrowdStrike 29,400 subs
9. UnixGuy|Cyber Security 308,000 subs — "Helping you get your first cyber security job FAST" (커리어형 채널)
- 다수가 AI/일반개발자 채널(Notion, Kaggle, Anthropic 등) — 순수 네트워크시큐리티보다 광범위한 IT/AI 오디언스와 겹침 시사

## get_social (트위터/X 계정, top by sparkscore)
1. briankrebs (KrebsOnSecurity) sparkscore 82, followers 354K — 독립 저널리스트
2. TheHackersNews sparkscore 74, followers 889K
3. DEF CON sparkscore 65, followers 416K
4. msftsecurity(Microsoft Security) sparkscore 62
5. CISACyber sparkscore 58, followers 228K — 캐나다 아님이지만 정부기관 신뢰채널
6. BlackHatEvents sparkscore 57
7. CiscoSecure sparkscore 55
- SANS Institute, Dark Reading, Rapid7, RSA, Tenable, OWASP, CrowdStrike 등 업계 표준 계정 다수

## get_reddit (top by score)
1. r/cybersecurity 1,455,383 subs, score 95
2. r/netsec 561,482 subs, score 92
3. r/hacking 2,960,725 subs, score 90
4. r/AskNetsec 252,992 subs, score 88
5. r/Infosec 36,610 subs, score 87
6. r/sysadmin 1,276,673 subs, score 85
7. r/ReverseEngineering 173,845 subs, score 82
8. r/privacy 1,625,537 subs, score 80
9. r/networking 436,963 subs, score 44.49(post_last_7:7)
10. r/fortinet 71,765 subs (벤더 특화 커뮤니티)
- r/Pentesting, r/Malware, r/phishing, r/HowToHack도 포함 — 커뮤니티 마케팅/AMA 타깃 후보

## get_apps (7개 카테고리 전부)
### ai
1. google.ca 95.8, 2. chatgpt.com 40.3(YoY change +13.3%), 3. bing.com 24.8, 4. claude.ai 19.7(YoY change +389% — 급성장), 5. yahoo.com 15.8, 6. opera.com 14.9, 7. gemini.google.com 9.5, 8. copilot.microsoft.com 9.3, 9. duckduckgo.com 9.3, 10. brave.com 7.9, 11. perplexity.ai 6.2

### productivity
1. chatgpt.com 65.9, 2. github.com 62.2, 3. x.com 56.7, 4. adobe.com 41.6, 5. stackoverflow.com 30.5, 6. amazonaws.com 29.8, 7. scribd.com 25.8, 8. wordpress.com 24.9, 9. t.me(Telegram) 24.3, 10. stackexchange.com 21.2, 11. cisco.com 18.0, 12. atlassian.com 18.0, 13. oracle.com 17.9

### entertainment
1. youtube.com 95.4, 2. imdb.com 37.1, 3. spotify.com 31.1, 4. netflix.com 30.1, 5. fandom.com 29.2, 6. steampowered.com 28.7, 7. twitch.tv 18.9

### lifestyle
1. booking.com 21.2, 2. nih.gov 19.3, 3. zillow.com 11.9, 4. trip.com 10.0, 5. marriott.com 9.2, 6. mayoclinic.org 9.1, 7. accuweather.com 8.7, 8. healthline.com 7.4

### finance
1. paypal.com 23.3, 2. trustpilot.com 14.4, 3. businesswire.com 13.5(PR배포 채널로 유용), 4. wise.com 11.7, 5. rbcroyalbank.com 11.6(캐나다은행), 6. investing.com 11.4, 7. prnewswire.com 11.0(PR배포 채널), 8. cibc.com 8.1(캐나다은행)

### sports
1. marca.com 5.0, 2. garmin.com 4.9, 3. mlb.com 4.5, 4. sportskeeda.com 3.7, 5. nba.com 3.6
- 스포츠는 전반적으로 낮은 score(모두 <5) — 이 오디언스에게 스포츠앱 친화도 약함

### ecommerce
1. aliexpress.com 26.2, 2. amazon.ca 19.8, 3. etsy.com 18.5, 4. alibaba.com 13.9, 5. ebay.ca 13.2, 6. walmart.ca 13.0, 7. temu.com 12.7
