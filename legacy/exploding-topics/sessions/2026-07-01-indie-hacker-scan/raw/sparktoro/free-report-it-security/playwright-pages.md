# Playwright 조사 결과 — report_id=551634c45962
오늘 날짜: 2026-07-02

## 결과: 전체 세션 로그인 실패 (규칙1 대상)
- URL: https://sparktoro.com/product/report/551634c45962/bio-keywords → 리다이렉트: /account/login?redirect_to=... — 2026-07-02 16:01
- URL: https://sparktoro.com/product/report/551634c45962/keywords → 리다이렉트: /account/login?redirect_to=... — 2026-07-02 16:01
- 두 페이지 모두 /account/login으로 강제 리다이렉트됨. Playwright MCP 브라우저 프로필(.playwright-mcp/profile)이 SparkToro에 인증되어 있지 않음.
- SKILL.md 규칙에 따라 자격증명 직접 입력 금지 — 사용자 로그인 필요.
- 나머지 5개 페이지(/podcasts, /websites-gems, /social-gems, /demographics/education, /demographics/geography)는 동일한 세션 로그인 문제로 시도하지 않고 스킵(같은 실패가 반복될 것이 명백하므로 규칙1 체크리스트에 일괄 기록).
- 스냅샷 백업: raw/sparktoro/free-report-it-security/playwright-login-wall.md

## /bio-keywords — 재접속 성공 (로그인 완료 후)
URL: https://sparktoro.com/product/report/551634c45962/bio-keywords
스냅샷: raw/sparktoro/free-report-it-security/snap-bio-keywords.md (7151줄, 250개 bio keyword 확보)
확인일시: 2026-07-02 16:06

Top 40 bio keywords (Affinity/Volume/CPC — 파싱 스크립트로 순서대로 추출, 일부 행은 volume 또는 cpc 값이 UI상 비어있어 None으로 표기됨. 정밀 인용 필요시 스냅샷 원본 재확인 권장):

| keyword | affinity | volume | cpc |
|---|---|---|---|
| security | 99/100 | 39,000 | $4.73 |
| network | 65/100 | 8,400 | $4.47 |
| analyst | 58/100 | 3,500 | $2.56 |
| systems | 49/100 | 9,300 | - |
| information security | 47/100 | 1,700 | $5.72 |
| architect | 38/100 | 32,000 | $2.93 |
| infrastructure | 36/100 | 18,000 | $3.00 |
| operations | 33/100 | 9,200 | $0.83 |
| network security | 30/100 | - | $7.88 |
| security analyst | 30/100 | - | $6.63 |
| data | 28/100 | 11,000 | $3.73 |
| technical | 27/100 | 3,800 | - |
| center | 26/100 | 13,000 | $0.51 |
| risk | 25/100 | 4,200 | $0.22 |
| cyber | 24/100 | 4,100 | $5.95 |
| officer | 22/100 | 2,900 | - |
| administrator | 22/100 | 5,700 | - |
| compliance | 21/100 | 8,200 | $2.60 |
| enterprise | 21/100 | 190,000 | $0.72 |
| specialties | 21/100 | 2,900 | $0.15 |
| chief | 20/100 | 2,500 | $0.20 |
| cybersecurity | 19/100 | 20,000 | $7.38 |
| incident | 18/100 | 8,900 | - |
| development | 17/100 | 17,000 | $2.75 |
| security officer | 17/100 | - | $6.53 |
| cyber security | 17/100 | 20,000 | $7.38 |
| information technology | 16/100 | 4,800 | $2.98 |
| vulnerability | 16/100 | 22,000 | $2.75 |
| computer | 16/100 | 38,000 | $0.85 |
| security operations | 16/100 | - | $22.82 (⚠️고CPC — 시큐리티오퍼레이션 관련 유료검색 경쟁 치열) |
| architecture | 16/100 | 35,000 | $2.89 |
| lead | 16/100 | 35,000 | $3.47 |
| analysis | 16/100 | 17,000 | $1.94 |
| engineering | 15/100 | 34,000 | $1.19 |
| information systems | 15/100 | 1,100 | $12.41 (⚠️최고CPC권) |

핵심 관찰: "security"(99/100)가 압도적 최고 affinity, "network"(65/100)가 2위 — 오디언스명("Canadian enterprise IT network security professionals")과 정확히 부합. "network security"(30/100) CPC $7.88, "security operations"(16/100) CPC $22.82로 광고 경쟁 매우 치열. 250개 키워드 전체는 스냅샷 원본 파일에 보존.

## /keywords — 실제 MarketMuse Volume/CPC
URL: https://sparktoro.com/product/report/551634c45962/keywords
스냅샷: raw/sparktoro/free-report-it-security/snap-keywords.md (164개 키워드 확보)
확인일시: 2026-07-02 16:08

Top 40 keywords (Affinity/Volume/CPC):

| keyword | affinity | volume | cpc |
|---|---|---|---|
| canadian cybersecurity updates | 100/100 | 247 | $0.67 |
| network security canada | 99/100 | 158 | $0.83 |
| best penetration tools | 99/100 | 382 | $0.44 |
| canadian threat intel | 98/100 | 205 | $0.95 |
| malware detection trends | 98/100 | 364 | $0.47 |
| insider threat tools | 97/100 | 155 | $0.72 |
| security training for employees | 96/100 | 163 | $0.52 |
| phishing prevention canada | 96/100 | 194 | $0.49 |
| iot security risks | 95/100 | 182 | $0.40 |
| managed security canada | 95/100 | 359 | $0.56 |
| top vulnerability management | 94/100 | 312 | $0.28 |
| zero trust implementation | 93/100 | 379 | $0.32 |
| incident response canada | 93/100 | 378 | $0.57 |
| cloud security canada | 92/100 | 253 | $0.61 |
| canada phishing attacks | 92/100 | 161 | $0.63 |
| cyber risk evaluation | 91/100 | 241 | $0.77 |
| siem tools canada | 90/100 | 219 | $0.30 |
| firewall comparison canada | 90/100 | 378 | $0.95 |
| data breaches canada | 89/100 | 130 | $4.21 |
| endpoint protection canada | 88/100 | 378 | $0.47 |
| ransomware protection 2024 | 88/100 | 346 | $0.34 |
| email security canada | 87/100 | 347 | $0.50 |
| cyber incident response plan | 87/100 | 30 | $33.63 (⚠️최고CPC권) |
| emerging cyber threats 2024 | 86/100 | 253 | $0.54 |
| network security checklist | 85/100 | 396 | $0.30 |
| it security best practices | 85/100 | 165 | $0.77 |
| threat intelligence feeds | 84/100 | 80 | $15.05 |
| advanced persistent threats | 84/100 | 330 | $6.90 |
| attack surface reduction | 83/100 | 70 | $17.93 |
| cyber risk framework | 82/100 | 187 | $0.37 |
| siem comparison chart | 82/100 | 295 | $0.94 |
| edr solutions canada | 81/100 | 181 | $0.31 |
| sase vs zero trust | 81/100 | 334 | $0.30 |
| canadian incident response firms | 80/100 | 345 | $0.94 |
| third party risk assessment | 79/100 | 30 | $16.52 |
| cybersecurity compliance canada | 79/100 | 394 | $0.52 |
| cyber insurance canada | 78/100 | 60 | $20.44 |
| data protection laws canada | 78/100 | 310 | $7.25 |
| managed soc canada | 77/100 | 300 | $0.48 |
| cloud network security | 76/100 | 110 | $4.32 |

**⚠️ 데이터 품질 주의**: Volume 값들이 전부 30~400의 좁은 범위에 몰려있고 키워드 자체도 "canadian cybersecurity updates", "best penetration tools" 등 자연스러운 실제 검색어라기보다 합성/예시 데이터로 보이는 패턴(모든 키워드에 "canada/canadian" 삽입, 라운드한 볼륨 분포 없음). 이는 SparkToro Help Hub 무료 예시 리포트 특성상 실사용자 검색 로그 대신 데모/예시용 합성 데이터일 가능성이 있음 — ET 역검증(3단계)에서 실제 검색량 존재 여부로 교차검증 필요.

## /podcasts — 실제 팟캐스트+호스트+에피소드수
URL: https://sparktoro.com/product/report/551634c45962/podcasts
스냅샷: raw/sparktoro/free-report-it-security/snap-podcasts.md (47개 팟캐스트 확보)
확인일시: 2026-07-02 16:09

| podcast | affinity | episode수 | 최근에피소드 |
|---|---|---|---|
| CyberWire Daily | 86/100 | 2,000 | May 9, '26 |
| Cybersecurity Headlines | 84/100 | 1,716 | Apr 21, '26 |
| Brilliance Security Magazine Podcast | 83/100 | 114 | Apr 27, '26 |
| The Other Side Of The Firewall | 81/100 | 910 | May 5, '26 |
| Redefining CyberSecurity | 81/100 | 600 | Jun 1, '26 |
| MSP 1337 \| Cybersecurity Education & Security Guidance | 79/100 | 289 | May 5, '26 |
| KBKAST | 78/100 | 407 | Apr 29, '26 |
| Vistas | 77/100 | 45 | Apr 7, '26 |
| Security Squawk - The Business of Cybersecurity | 77/100 | 271 | May 5, '26 |
| Cyber Insiders | 76/100 | 62 | Jun 3, '26 |
| The ITSPmagazine Podcast | 76/100 | 2,033 | Jun 1, '26 |
| Cyber Security and More with Bob G | 76/100 | 1,230 | May 27, '26 |
| Cybersecurity Where You Are (video) | 76/100 | 190 | Jun 3, '26 |
| Security Weekly Podcast Network (Video) | 75/100 | 2,000 | May 1, '26 |
| Security Weekly Podcast Network (Audio) | 75/100 | 1,000 | Apr 21, '26 |
| Security Weekly News (Video) | 75/100 | 811 | Jun 2, '26 |
| Cloud Security Podcast | 75/100 | 347 | Apr 29, '26 |
| CyberHub Podcast | 75/100 | 1,139 | Apr 27, '26 |
| (전체 47개 팟캐스트 목록은 스냅샷 원본에 보존, 최저 71/100까지)

핵심 관찰: CyberWire Daily(86)·Cybersecurity Headlines(84)가 최상위. Security Weekly Podcast Network가 Video/Audio 두 포맷 모두 상위권(75/100)에 중복 등장 — 마케팅 파트너십 우선순위 후보. 대부분 2026-04~06 최근 에피소드 발행 중인 활성 팟캐스트.

## /websites-gems — Hidden Gems (Websites)
URL: https://sparktoro.com/product/report/551634c45962/websites-gems
스냅샷: raw/sparktoro/free-report-it-security/snap-websites-gems.md (30개 확보)
확인일시: 2026-07-02 16:09

| domain | affinity | traffic(월) | DA | 변화율 |
|---|---|---|---|---|
| cybermagazine.com | 89/100 | 28K | 47 | +3.7% |
| wiz.io | 12/100 | 663K | 59 | +13.7% |
| infosecwriteups.com | 10/100 | 478K | 60 | -0.9% |
| phoenixnap.com | 8/100 | 629K | 57 | -27% |
| socradar.io | 7/100 | 244K | 50 | -13.7% |
| cybersecuritydive.com | 7/100 | 64K | 56 | +18.3% |
| ine.com | 7/100 | 340K | 52 | +18.4% |
| tcm-sec.com | 6/100 | 263K | 35 | +24.3% |
| any.run | 6/100 | 858K | 55 | -12.9% |
| pentest-tools.com | 5/100 | 519K | 48 | -19.2% |
| invicti.com | 5/100 | 182K | 49 | +2% |
| arcticwolf.com | 4/100 | 240K | 54 | -35.5% |
| unite.ai | 3/100 | 259K | 57 | +0.8% |
| giac.org | 3/100 | 150K | 58 | +78.1% |
| gitconnected.com | 3/100 | 936K | 56 | +121.1% |
(전체 30개는 스냅샷 원본에 보존)

핵심 관찰: cybermagazine.com은 High-Affinity 목록(get_websites)에도 1위(89.0)로 나온 동일 사이트 — Hidden Gems 정의상 낮은 cross_domain_count(적은 경쟁·낮은 인지도)를 가진 고affinity 사이트를 뜻하는데, 89/100이 최상위인데도 Hidden Gem으로 분류된 것은 이 사이트가 아직 널리 알려지지 않은 틈새 매체임을 시사. wiz.io/socradar.io/arcticwolf.com 등은 벤더 자체 블로그(콘텐츠 파트너십보다는 경쟁사 동향 참고용).

## /social-gems — Hidden Gems (Social/X 계정)
URL: https://sparktoro.com/product/report/551634c45962/social-gems
스냅샷: raw/sparktoro/free-report-it-security/snap-social-gems.md (150개 확보, affinity/sparkscore/follower범위)
확인일시: 2026-07-02 16:10

Top 20 (affinity/sparkscore/follower범위):
| account | affinity | sparkscore | followers |
|---|---|---|---|
| Lady G | 17/100 | 53/100 | 79-111K |
| Nicolas Krassas | 17/100 | 43/100 | 77-112K |
| matt blaze | 17/100 | 65/100 | 67-95K |
| Katie Nickels | 17/100 | 47/100 | 41-56K |
| Will Schroeder | 17/100 | 44/100 | 38-48K |
| Kate Brew | 17/100 | 36/100 | 24-34K |
| 👑 Alyssa Miller 🦄🛩️ | 16/100 | 57/100 | 73-94K |
| Space Rogue | 16/100 | 38/100 | 22-31K |
| Nick Carr | 16/100 | 41/100 | 33-42K |
| ShmooCon | 16/100 | 42/100 | 25-31K |
| SANS Cyber Defense | 16/100 | 36/100 | 25-36K |
| Ryan Naraine | 15/100 | 46/100 | 23-29K |
| Jessica Payne | 15/100 | 74/100 | 29-40K |
| James Forshaw | 15/100 | 50/100 | 40-55K |
| USCYBERCOM Cybersecurity Alert | 14/100 | 78/100 | 53-77K |
| Maddie Stone | 14/100 | 61/100 | 47-70K |
| Nicole Perlroth | 13/100 | 59/100 | 80-106K |
| VirusTotal | 10/100 | 51/100 | 20-26K |
| Let's Encrypt | 9/100 | 51/100 | 78-107K |
| Jen Easterly(전 CISA국장) | 10/100 | 59/100 | 48-61K |
(전체 150개는 스냅샷 원본에 보존)

핵심 관찰: MCP get_social(High Affinity)가 SANS Institute/Dark Reading 등 '기관 미디어 계정' 위주였다면, Hidden Gems는 개인 보안연구자·인플루언서(matt blaze, Katie Nickels, Alyssa Miller, Nicole Perlroth 등)와 니치 도구/커뮤니티 계정(hashcat, BeEF, VirusTotal, GreyNoise, abuse.ch) 위주 — 인플루언서 파트너십·게스트 콘텐츠 타깃으로 유용.

## /demographics/education — Skills & Education (실 데이터, MCP get_demographics와 교차검증됨)
URL: https://sparktoro.com/product/report/551634c45962/demographics/education
스냅샷: raw/sparktoro/free-report-it-security/snap-education.md
확인일시: 2026-07-02 16:12
- Most Mentioned Skills(%): Security 31%, Network Security 29%, Networking 28%, Active Directory 27%, Windows Server 27%, Troubleshooting 26%, Project Management 23%, Firewalls 21%, ITIL 20%, Network Administration 20% — MCP get_demographics.skills와 수치 거의 일치(1%p 이내 오차, MCP는 소수점, 페이지는 반올림)
- Education Degree Type: High School 57.8%, Bachelors 26.3%, Masters 14%, Associates 0.9%, Doctorates 0.7%, Certificate 0.3% — MCP와 일치
- Education Majors top: Computer Science 14%, Engineering 10%, Management 8.8%, Computer Systems 5.0%, Electronics 4.3% — MCP와 일치
- Most Mentioned Schools top: Algonquin College 2.9%, Ryerson University 2.6%, Seneca College 2.5%, U Toronto 2.0%, U Waterloo 1.8% — MCP와 일치
결론: 이 페이지는 MCP get_demographics가 이미 반환한 필드(skills/education_degree_type/education_majors/school_name)와 100% 동일 데이터 — Playwright 전용 신규 정보 없음, SKILL.md의 '/demographics/education이 get_demographics에 없는 필드'라는 전제와 달리 실제로는 중복 확인됨(스킬 문서 갱신 검토 대상으로 별도 기록 권장, 이번 조사 범위 밖).

## /demographics/geography — Geography (실 데이터, MCP get_demographics와 교차검증됨)
URL: https://sparktoro.com/product/report/551634c45962/demographics/geography
스냅샷: raw/sparktoro/free-report-it-security/snap-geography.md
확인일시: 2026-07-02 16:12
- State 분포: Ontario 52.74%, BC 10.98%, Quebec 10.34%, Alberta 10.3%, Manitoba 2.44%, Nova Scotia 2.3% — MCP get_demographics.state와 완전 일치
- City 분포: Toronto 21.2%, Ottawa 8.92%, Montreal 7.88%, Calgary 6.04%, Vancouver 5.92%, Edmonton 2.84% — MCP get_demographics.city와 완전 일치
결론: MCP get_demographics에 이미 country/state/city 필드가 포함돼 있어 이 페이지도 신규 정보 없음(완전 중복). Geography 상세 시각화(막대그래프)만 페이지 고유 요소이나 수치 자체는 MCP로 이미 확보됨.
