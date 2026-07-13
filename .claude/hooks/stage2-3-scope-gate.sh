#!/bin/bash
# 규칙6-3 "2-1"(Stage2/3 딥다이브 스코프 대조표) 이행 게이트.
# candidates.md에 Stage2/Stage3(딥다이브) 스코프를 새로 선언하는 편집을 가로채서,
# 같은 편집 안에 opportunity-evaluation.md 루브릭 핵심 항목이 스코프 대조표로
# 언급됐는지 확인한다. 키워드 존재 여부만 확인하는 조악한 프록시이며,
# 내용의 실제 타당성(정말로 그 루브릭을 제대로 적용했는지)은 못 본다 —
# 규칙6-3 "2-1"의 Stop 훅 3번째 체크항목이 그 부분을 보조한다.
set -euo pipefail

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

[[ "$FILE_PATH" == *candidates.md ]] || exit 0

NEW_CONTENT=$(echo "$INPUT" | jq -r '.tool_input.new_string // .tool_input.content // empty')

# 이 편집이 Stage2/Stage3 딥다이브 스코프를 "새로 선언"하는 경우에만 게이트 적용.
# 헤딩 라인(#으로 시작)에서만 매칭 — raw/stage3-xxx/ 같은 파일경로 문자열 오탐지 방지
# (2026-07-04 실제 오탐지 발견: "stage3-legal-combo" 경로 인용이 스코프선언으로 잘못 인식됨).
echo "$NEW_CONTENT" | grep -qiE '^#+.*(stage[ -]?[23]([^-a-z0-9]|$)|딥다이브 스코프|deep-?dive scope|mid-?dive scope)' || exit 0

# 이미 이 세션에서 대조표를 작성했다고 알려진 정황(면제 태그)이 있으면 통과.
echo "$NEW_CONTENT" | grep -q '스코프 대조표' || {
  echo "차단: $FILE_PATH 에 Stage2/3(딥다이브) 스코프를 선언하는 편집으로 보이는데 '스코프 대조표'가 없습니다. CLAUDE.md 규칙6-3 '2-1'에 따라 opportunity-evaluation.md를 Read로 다시 읽고 스코프 대조표(WTP·유통·경쟁공백·1인개발적합성·타이밍·페인빈도·감점요인·리스크게이트·수요크로스체크·바텀업TAM·§8프레임워크)를 이 편집 안에 작성하세요." >&2
  exit 2
}

MISSING=""
for kw in "WTP" "유통" "1인개발적합성" "타이밍" "리스크게이트" "과금"; do
  echo "$NEW_CONTENT" | grep -q "$kw" || MISSING="$MISSING $kw"
done

if [[ -n "$MISSING" ]]; then
  echo "차단: $FILE_PATH 의 스코프 대조표에 다음 opportunity-evaluation.md 루브릭 항목이 확인되지 않습니다:$MISSING. 항목별 Y/N과 (N이면) 사유를 표에 명시하세요 — 사유 없는 누락은 규칙5-5와 동일하게 결함으로 취급됩니다." >&2
  exit 2
fi

exit 0
