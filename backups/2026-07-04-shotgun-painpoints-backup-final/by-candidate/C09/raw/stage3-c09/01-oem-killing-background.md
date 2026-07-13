# Raw — OEM 백그라운드킬 배경 리서치 (2026-07-04, WebSearch)

## 검색1: "Android OEM background kill app battery optimization developer complaint 2026"
- dev.to (stoyan_minchev): "What Android OEMs do to background apps, and the 11 layers I built to survive it" — 개발자가 실제로 11개 레이어를 직접 구축해서 우회. 실질 고통 증거. URL: https://dev.to/stoyan_minchev/what-android-oems-do-to-background-apps-and-the-11-layers-i-built-to-survive-it-28bb
- dontkillmyapp.com/general — OEM별 배터리최적화 카탈로그 커뮤니티 사이트, 수년간 유지
- androidpolice.com(2020-07-18) — "Phone makers are breaking your favorite apps with reckless changes to Android's power optimization features" — 오래된 기사(6년 전), 문제가 오래 지속됐음을 보여주는 근거이나 "현재도 유효"인지는 별도 확인 필요(규칙3)
- Samsung: 무활동 3일 후 앱 킬 + OTA 업데이트 시 배터리최적화 예외 리셋
- Xiaomi(MIUI/HyperOS): 백그라운드 서비스 공격적 킬 + OTA 후 autostart 권한 리셋
- OnePlus/Samsung/Xiaomi/Redmi/POCO 전부 OTA 후 권한 리셋

## 검색2: dontkillmyapp GitHub
- urbandroid-team/dont-kill-my-app (메인 저장소), urbandroid-team/dontkillmy-app(벤치마크 툴)
- CC-BY 라이선스, PR/이슈 환영 — 커뮤니티 기여 활성 시사(정확한 커밋수/컨트리뷰터수는 미확인 — WebSearch로는 그래프 수치 못 봄, gaps 등록 필요)

## 검색3: 유료 SDK/키프얼라이브 기법
- JobScheduler를 세컨더리 하트비트/워치독으로 사용하는 기법 다수 존재(dev.to, medium 등) — 대부분 **무료 오픈 가이드/블로그**, 유료 상용 SDK는 검색에서 발견 안 됨(중요: WTP 직접 증거 부재)
- **Samsung 공식 정책 변경(중요 리스크 시그널):** One UI 6.0부터 Android 14 타겟 앱의 foreground service는 정책 준수 시 정상 동작 보장한다고 공식 발표. → OEM이 스스로 비표준 최적화를 걷어내는 방향 진행 중. 이 후보의 존재 이유(OEM이 표준 위반) 자체가 시간이 지나며 축소될 수 있는 근거.

## 검색4: 온디바이스 LLM 추론 + 백그라운드킬
- Android LMK(Low Memory Killer)가 추론 중간에 다른 앱 우선시켜 프로세스 킬 — "실사용 온디바이스 LLM 배포의 흔한 과제"로 일반적으로 언급되나, **체크포인트/재개 메커니즘 관련 구체 정보는 검색에서 못 찾음**(체크리스트 등록 대상)
- MediaPipe LLM Inference API는 maintenance-only, Google이 LiteRT-LM Android API로 마이그레이션 권장 중 — 프레임워크 자체가 유동적
