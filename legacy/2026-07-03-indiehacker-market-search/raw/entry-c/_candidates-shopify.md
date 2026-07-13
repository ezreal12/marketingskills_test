# Shopify App Store — 후보 요약 (Entry C 서브태스크, 순수 소싱)

확인일: 2026-07-03 (오늘 날짜, `date +%F` 확인). 이 파일은 스코어링/시장규모/Go-No-Go 판단을 하지 않는다 — 순수 소싱 결과만 기록.

원본 근거: raw/entry-c/shopify-appstore.md (원문 전체 인용 포함)

---

## 조사한 앱 (2개, 원래 후보 목록 중 3개는 리뷰 볼륨 부족으로 대체됨)

| 앱 | 슬러그 | 전체 리뷰수 | 1~3점 리뷰수 | 채택 여부 |
|---|---|---|---|---|
| Rep AI: AI Chat & Live Chat | rep-ai-sales-associate | 112 | 4 | 미채택 (10개 미달) |
| Gobot ‑ AI Chatbot + Quiz | gobot-1 | 20 | 5 | 미채택 (10개 미달) |
| ShopAI Assistant | shopai-assistant | 3 | 0 | 미채택 (전체 리뷰 자체 부족) |
| **Chatty AI Chatbot & Live Chat** | chatty | 1,807 | 23 (18개 원문 확보) | **채택, App 1** |
| **SmartBot: Leading AI Chatbot** | smartbot | 410 | 25 (12개 원문 확보) | **채택, App 2** |

---

## 확정 후보 (동일 불만이 독립 3건 이상에서 반복 확인됨 — "반복 불만 확인됨")

### 후보 1 — 앱 기술적 결함(버그/글리치/빈 화면)으로 고객 응대 유실

- 출처 앱: Chatty AI Chatbot & Live Chat — https://apps.shopify.com/chatty
- narrow-skill(온디바이스/엣지서빙/프라이버시) vs broad-skill 매핑: **broad-skill 쪽에 가까움**. "앱이 기술적으로 깨져 고객 응대를 놓친다"는 것은 일반적인 버그 수정/안정성 엔지니어링 문제로, 아무 풀스택 개발자나 고칠 수 있는 영역. 다만 원인이 "제3자 AI API 호출 지연/타임아웃 → UI 프리징"일 가능성은 리뷰만으로 확정 불가(추정) — 만약 그렇다면 온디바이스 서빙이 구조적으로 회피 가능한 실패모드일 수 있어 명세 단계에서 근본원인 재확인이 필요.
- 반복 불만 패턴 + 검증 근거 (3건 이상 독립 확인):
  1. Chic Marine (Canada, 2026-06-12): "**App bugging**. We lost 1 day of customer support. We lost many customer requests... we cannot afford to lose customer trust."
  2. Nyche Hair (United States, 2025-11-10): "it will be a **blank white screen** or it will say my website is blocked??? The AI is very unhelpful"
  3. AquaDoc (United States, 2025-05-12): "It has **so many glitches**... **It glitches** when you're trying to talk to anyone."
  4. The Golden Bros (United States, 2024-09-02, 12개월 초과 — 오래됨): "I had a page on my website and then it was gone **because the app wasn't working properly**."
  5. Majos (India, 2025-11-01): "Hi Null" 메시지 오류 및 채팅 기록 로딩 이슈
  6. Nova Pets Store (Canada, 2025-08-06): "lots of **issues with performance**, AI response, assigning, etc."
- 10개 이상 원문 실독 여부: Y (Chatty 18개 원문 중 이 패턴에 해당하는 6개 포함, 총 18개 실독)
- 확인일: 2026-07-03

### 후보 2 — AI가 매장 데이터 기반으로 부정확한 답변/추천 제공

- 출처 앱: SmartBot: Leading AI Chatbot — https://apps.shopify.com/smartbot
- narrow-skill vs broad-skill 매핑: **부분적으로 narrow-skill 방향(모델 정확도/그라운딩 제어 — 파인튜닝 전문성과 연결 가능)이나, 반드시 "온디바이스"여야 해결되는 문제는 아님**. 매장별 정책/재고 데이터로 충분히 그라운딩되지 않은 범용 RAG/파인튜닝 품질 문제에 가까워 클라우드 기반 경쟁사도 동일하게 해결 가능한 영역 — narrow anchor(엣지서빙/프라이버시)와 과도하게 동일시하지 않도록 주의할 것.
- 반복 불만 패턴 + 검증 근거 (3건 독립 확인):
  1. Kinkly Shop (Canada, 2025-04-30): "the bot is not very smart. It **gave wrong answers regarding our Shipping Cost** even though it's stated in the Shipping Policy."
  2. War Battle Games (United States, 2024-11-16, 12개월 초과 — 오래됨): "LIMITED. **GIVES WRONG RECOMENDATIONS**"
  3. Mori Film Lab (Belgium, 2024-08-27, 12개월 초과 — 오래됨): "making very basic (and **often wrong) suggestions**"
- 10개 이상 원문 실독 여부: Y (SmartBot 12개 원문 중 이 패턴에 해당하는 3개 포함, 총 12개 실독)
- 확인일: 2026-07-03

---

## 개별 신호 (표본 3건 미달 — "반복 불만 확인됨" 아님, 참고용으로만 기록)

### 신호 A — 프라이버시/데이터 접근 우려 (narrow-skill 앵커와 가장 직접적으로 연결, 그러나 독립 사례 1건뿐)

- 출처 앱: SmartBot: Leading AI Chatbot — https://apps.shopify.com/smartbot
- narrow-skill 매핑: **직접 연결**. 고객이 "앱이 매장 내부 정보에 접근·노출하는 것"에 불안을 느낀 사례로, 온디바이스 처리(매장 인프라 밖으로 데이터가 안 나감)를 마케팅 앵글로 쓸 수 있는 잠재적 방향과 정확히 일치.
- 인용 (1건뿐 — 반복 확인 아님):
  - Clovermead (Canada, 2024-07-27): "This SmartBot demonstrates impressive intelligence, as it was able to **access and share internal information** from our Shopify account. While this showcases its capabilities, it also **raises significant privacy concerns**."
- 주의사항: 이 리뷰의 정확한 별점을 확정하지 못함(1~2점 필터 URL에서 나왔으나 추출 도구가 모순적으로 "5 stars"로 라벨링 — gaps 파일 참조, 재시도 실패 후 대체출처로 리뷰 실재만 확인). SmartBot 개발사 답변(WebSearch로 확인, 2026-07-03): "SmartBot accesses and processes necessary data with permission through the Shopify API... all data interactions are encrypted." — 이는 역으로 "고객이 접근 범위/암호화 여부를 스스로 검증할 길이 없어 불안해한다"는 근본 문제를 시사.
- 10개 이상 원문 실독 여부: 해당 패턴만 놓고 보면 N (1건뿐) — 다만 SmartBot 앱 전체로는 12개 원문을 실독함(Y).
- 확인일: 2026-07-03
- **결론: 반복 불만 확인 기준(3건) 미달로 "확정 후보" 승격 불가. 후속 세션에서 다른 AI/LLM Shopify 앱(예: 후속 조사 대상)에서 유사 프라이버시 리뷰가 추가로 나오는지 재확인이 필요한 갭으로 남긴다.**

### 신호 B — AI 응답이 confident하지만 실제 질문과 안 맞아 고객 이탈 (Rep AI, 표본 부족 앱이라 후보 제외됐지만 참고)

- 출처 앱: Rep AI: AI Chat & Live Chat — https://apps.shopify.com/rep-ai-sales-associate (이 앱 자체는 저평점 리뷰 절대량 부족으로 App 후보에서 제외됨 — 위 표 참조)
- narrow-skill 매핑: 방향은 맞으나(AI 신뢰성/정확도) 1건뿐이라 근거로 격상 불가.
- 인용: Unicorn Snot (United States, 2026-01-27): "Lots of confident-sounding answers that often don't actually address the question the customer is asking and lead to circular conversations... For this reason I'm pulling the plug for now."
- 10개 이상 원문 실독 여부: N (해당 앱 자체가 저평점 리뷰 4개뿐)
- 확인일: 2026-07-03

### 신호 C — 예상치 못한 과금/환불 거부/오해 소지 있는 무료체험

- 출처 앱: Chatty (2건: Cubica 무단과금, Desechables Chiguayante 가격 불일치) + SmartBot (2건: WISUALARM EU 환불거부, SAN QI 무료체험 오인 표시) — 앱별로도 3건 미달, 앱을 합쳐도 서로 다른 제품이라 "동일 앱 반복 패턴"으로 인정 불가.
- narrow-skill 매핑: 없음 (순수 비즈니스모델/과금 이슈, broad-skill도 아닌 운영정책 이슈).
- 10개 이상 원문 실독 여부: 해당 없음(패턴 미확정).
- 확인일: 2026-07-03

---

## 남은 갭 (규칙 1 체크리스트는 raw/entry-c/_gaps-shopify.md에 전체 기록)

- Rep AI/Gobot/ShopAI Assistant는 저평점 리뷰 절대량이 CRITICAL MINIMUM DEPTH RULE(10개)에 구조적으로 못 미쳐 대체됨 — 이는 "불만이 없다"는 뜻이 아니라 "이 앱들의 사용자 기반/리뷰 관행상 부정적 리뷰가 적게 남는다"는 것일 수 있어 별도 해석 주의.
- SmartBot Clovermead 리뷰의 정확 별점 미확정 (재시도 실패, gaps 파일 참조).
- Chatty의 3점 리뷰 5건은 원문 미확보(필터 페이지 렌더링 실패) — 1~2점 18건으로 최소 깊이는 이미 충족했으나 3점대 텍스트는 갭으로 남음.
- 프라이버시/데이터 핸들링 관련 반복 불만(3건 이상)은 조사한 2개 앱 어디에서도 확정되지 않음 — narrow-skill 앵커에 가장 부합하는 신호(SmartBot Clovermead)가 표본 1건에 그친 것은 이 조사 범위(2개 앱)의 구조적 한계일 수 있어, 추가 앱(예: Rep AI 대체 후보군, 또는 다른 AI 개인정보처리방침 관련 앱) 조사가 필요한 갭으로 명시.
