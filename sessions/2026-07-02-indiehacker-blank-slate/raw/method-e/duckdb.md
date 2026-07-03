# duckdb (+ MotherDuck) — Method E 청중 프로파일링

조사일: 2026-07-02

## (a) 실제로 파는 것 / 타깃 고객
- DuckDB: 오픈소스 임베디드 OLAP 데이터베이스(컬럼형, in-process). MotherDuck: DuckDB 기반 클라우드 데이터 웨어하우스(상업 레이어).
- 타깃: 데이터 엔지니어, 애널리스트, 데이터 사이언티스트, 소프트웨어 엔지니어. MotherDuck은 "Data Teams"(회사 내 여러 인원이 같은 데이터셋에 접근, 사용자별 전용 컴퓨트 "duckling")를 명시적으로 타깃.
- 주요 유스케이스: Customer-Facing Analytics(외부용 임베디드 분석), 데이터레이크(S3 Parquet), 대화형 탐색(Column Explorer, 노트북형 UI), 데이터사이언스 파이프라인(로컬 개발 후 클라우드 스케줄링).
- 출처: https://motherduck.com/ , https://motherduck.com/blog/15-companies-duckdb-in-prod/ , https://motherduck.com/docs/getting-started/customer-facing-analytics/ , https://motherduck.com/product/data-teams/ (확인일 2026-07-02)

## 인용문
> "Data Engineers, Analytics teams, and Scientists can use it to access the same datasets, with each user getting their own dedicated compute instance 'duckling'..." (motherduck.com/product/data-teams/, 검색결과 요약, 2026-07-02 확인)

## 발견한 인접 니즈 / 안 챙기는 불편함
- Reddit 기반 불만("hard to learn", "GUI beginner" 등) 검색은 결과 0건 — 접근 실패로 gaps.md에 기록.
- 공식 자료 상 MotherDuck의 포지셔닝은 명확히 **"팀"** 단위(Data Teams)다. 1인 인디해커·솔로 애널리스트·소규모 스타트업(전담 데이터팀 없음)이 로컬 DuckDB 파일을 협업 없이 혼자 다루다가 "가볍게 클라우드에 올리고 싶다"는 니즈에 대해서는 팀 단위 포지셔닝 때문에 과대스펙으로 느껴질 가능성 — 단, 이는 홈페이지 포지셔닝에서 추론한 것이며 직접 불만 인용은 확보하지 못함(정성적 추정, 근거 약함).
- GUI/비개발자 접근성 관련 커뮤니티 불만은 이번 조사에서 구체적 인용을 확보하지 못함 — 심층 후속 조사 필요.

## 도출된 인접 틈새 후보
(없음 — 이번 조사 강도에서는 출처가 확보된 구체적 인접 틈새를 도출하지 못함. 근거 부족한 추정만으로 후보를 등록하지 않음, 규칙9 출처추적성 준수)
