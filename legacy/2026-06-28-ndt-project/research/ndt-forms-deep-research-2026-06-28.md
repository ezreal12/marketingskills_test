# NDT 검사 양식 및 표준 접근성 딥 리서치
**조사일**: 2026-06-28  
**방법**: 딥 리서치 워크플로 (102 에이전트, 20개 사이트 직접 열람, 25개 주장 적대적 검증)  
**검증 통과**: 6개 / 기각: 19개

---

## 핵심 결론

NDT 검사 보고서는 단일 표준 양식이 없다. 적용 규정(ASME·ASTM·API·AWS·ISO 등)에 따라 양식이 다르다. 그러나 **무료로 구할 수 있는 실용적 양식 템플릿이 3개 출처에서 확인됐으며**, 표준 본문 자체(저작권 있음)를 재현하지 않는 자체 양식 설계는 합법이고 실무에서도 그게 표준이다.

**독립 개발자의 현실적 경로**: 양식 구조는 무료 출처에서 참고 가능. 표준이 요구하는 항목을 반영한 자체 양식을 설계하면 되고, 이는 모든 NDT 기업이 이미 하는 방식이다.

---

## 검증된 사실 6개 (신뢰도 순)

### 1. NCDOT 정부 공개 양식 ✅ (3-0 만장일치)
- **내용**: 방사선 검사(RT) 보고서 양식 M&T Form 4210이 노스캐롤라이나 주정부 PDF에 Annex B로 포함, 무료 다운로드 가능
- **출처**: https://connect.ncdot.gov/resources/Materials/MaterialsResources/RTInspectionProcedure_rev10-10-24_Issued1-16-25.pdf
- **발행일**: 2025-01-16 (최신, 12개월 이내)
- **의의**: 정부 문서이므로 법적 불확실성 가장 낮음

### 2. 표준 본문은 구매 필요 ✅ (3-0 만장일치)
- **내용**: 동일 NCDOT 문서가 ASTM 표준 10개(E94, E999, E1025, E1032, E1079, E1316, E1254, E1390, E1742, E1815)와 AWS 표준 2개(D1.1, D1.5) 준수를 요구. 이 12개 표준은 전부 유료.
- **중요**: ASTM "무료 열람실"은 다운로드·인쇄·상업적 사용 금지 → 앱 개발에 불충분
- **의의**: 표준 "본문 복사"는 불법, "항목 참고해 자체 양식 설계"는 합법

### 3. AWS 무료 양식 2종 ✅ (3-0 만장일치)
- **내용**: AWS Form N-6(방사선 용접부 검사), N-7(자분 용접부 검사) — 로그인·결제 없이 무료 다운로드
- **출처**: https://www.aws.org/about/get-involved/committees/d1-5-forms-index/
- **주의**: 다운로드 페이지에 상업적 재배포 허가 명시 없음 → 직접 앱에 넣기 전 AWS에 확인 권고

### 4. NDT 표준 기관 구조 ✅ (2-1)
- **내용**: 최소 6개 기관(ASME·ASTM·API·AWWA·AAR·ISO)이 각자 다른 영역의 NDT 보고서 형식을 규정. 단일 표준 없음.
- **출처**: ASNT 블로그(2017, 오래됨), ndtcorner.com 보조 확인
- **의의**: 우리 앱은 처음부터 "모든 표준 커버"를 목표로 하지 않아도 됨. 가장 많이 쓰이는 AWS D1.1(용접) + ASME V(압력 용기)부터 시작이 현실적.

### 5. ASNT는 검사 방법 표준을 발행하지 않음 ✅ (2-1)
- **내용**: ASNT는 인원 자격증(SNT-TC-1A 등) 5개 표준만 보유. NDT 절차 표준은 ASTM(180개 이상), AWS, ASME, API가 발행.
- **출처**: ASNT 공식 사이트, ndtcorner.com
- **의의**: "ASNT 허가 받아야 하나?" 라는 걱정은 불필요. ASTM·AWS가 핵심.

### 6. Trinity NDT 8종 무료 양식 ✅ (2-1, 중간 신뢰도)
- **내용**: UT·MT·PT·RT·VT·RTFI·Eddy Current·Babbitt Bearing UT 8가지 양식 무료 제공. 사이트 문구: "You are free to use the below procedures and report formats" / "modify the documents to suit to your jobs."
- **출처**: https://trinityndt.com/ndt-procedures-and-report-formats/ (2026-01 최근 업데이트)
- **주의**: 허가가 블로그 문구 수준 — CC 라이선스 등 공식 법적 문서 아님. 법적 불확실성 존재.

---

## 기각된 주장 19개 (요약)

| 주장 | 기각 이유 |
|---|---|
| ASTM·ASME·ASNT·AWS 내용이 앱에 절대 못 들어간다 (0-3, 1-2) | 과도한 일반화. 형식 참고는 가능. |
| 연방법에 통합된 ASTM 표준은 공공재다 (0-3) | 법 통합 ≠ 저작권 소멸 |
| NCDOT Form이 퍼블릭 도메인이다 (0-3) | 정부 문서라도 자동 퍼블릭 도메인 아님 |
| AWS D1.5가 사용자 변형 양식을 명시 허가한다 (0-3) | 근거 미발견 |

---

## 실무 현실 (NDT 포럼·커뮤니티 확인)

- NDT.net 포럼 실무자들: "표준을 그대로 복사한 양식을 쓰는 게 아니라, 표준이 요구하는 항목을 담은 회사 자체 양식을 쓴다"
- ASME V Art. 4 T-490, ISO 10863 Section 13 각각 다른 필수 항목 목록을 제시 — 서로 다르고, 어느 쪽도 빈칸 양식을 제공하지 않음
- 즉: **현장에서 쓰는 양식 = 표준 참고해 만든 커스텀 양식** → 우리 앱도 같은 방식으로 접근하면 됨

---

## 개발자를 위한 실행 가이드

| 단계 | 행동 | 비용 | 리스크 |
|---|---|---|---|
| 1 | Trinity NDT 8종 + AWS N-6/N-7 다운로드, 필드 구조 파악 | 무료 | 낮음 (참고용) |
| 2 | NCDOT Form 4210으로 정부 요구 필드 확인 | 무료 | 없음 |
| 3 | 위 자료를 참고해 **독자적인 커스텀 양식 설계** | 무료 | 없음 |
| 4 | 앱 양식에 "본 양식은 AWS D1.1 / ASME V 기준을 참고해 설계됨" 고지 | 무료 | 없음 |
| 5 | (선택) AWS에 N-6/N-7 상업적 앱 내 배포 허가 문의 | 무료 | — |
| 피할 것 | 표준 본문·판정 기준 수치를 앱에 그대로 복사 | — | 저작권 침해 |

---

## 오픈 질문 (추가 조사 필요)

1. AWS Forms N-6·N-7을 유료 앱 내에 그대로 포함할 수 있는지 AWS가 명시 안 함
2. ASME·API 영역(압력 용기·파이프라인) 무료 템플릿 존재 여부 미확인
3. 실무에서 독립 기술자가 회사 자체 양식 대신 자기 양식을 직접 만들어 쓰는 비율 (1차 인터뷰로만 확인 가능)

---

## 출처 목록

| URL | 품질 | 날짜 |
|---|---|---|
| https://connect.ncdot.gov/resources/Materials/MaterialsResources/RTInspectionProcedure_rev10-10-24_Issued1-16-25.pdf | 정부 1차 | 2025-01-16 |
| https://www.aws.org/about/get-involved/committees/d1-5-forms-index/ | 기관 1차 | 미상 |
| https://trinityndt.com/ndt-procedures-and-report-formats/ | 업계 블로그 | 2026-01 |
| https://www.asnt.org/standards-publications/standards | 기관 1차 | 최신 |
| https://www.asnt.org/standards-publications/blog/nondestructive-testing-report-writing-back-to-basics | 기관 블로그 | 2017-04 (오래됨) |
| https://ndtcorner.com/en/tech_details/29 | 업계 블로그 | 2023-09 (오래됨) |
| https://www.ndt.net/forum/thread.php?rootID=58020 | 실무 포럼 | 2015-03 (오래됨, 구조적 사실) |
| https://ndtinspect.com/codes-and-standards-in-ndt-industry/ | 업계 블로그 | 2022-05 (오래됨) |
| https://www.astm.org/copyright-and-permissions | 기관 1차 | 최신 |
| https://www.asme.org/publications-submissions/publishing-information/legal-policies | 기관 1차 | 최신 |
| https://floodlightsoft.com/ndt-reporting-software/ | 경쟁사 | 최신 |
| https://www.twisoftware.com/software/welding-software/ndtspec/ | 경쟁사 | 최신 |
