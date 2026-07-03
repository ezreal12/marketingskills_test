#!/bin/bash
# 규칙2(browsermcp 재조사) 이행 게이트.
# gaps.md에 새 미해결(- [ ]) 항목을 추가하려는 Edit/Write를 가로채서,
# 이미 '재시도 실패' 기재 없이 미해결로 남은 항목이 임계치 이상이면 차단한다.
set -euo pipefail

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

[[ "$FILE_PATH" == *gaps.md ]] || exit 0

NEW_CONTENT=$(echo "$INPUT" | jq -r '.tool_input.new_string // .tool_input.content // empty')

# 이 편집이 새 미해결 체크리스트 항목을 도입하는 경우에만 게이트를 적용한다.
echo "$NEW_CONTENT" | grep -qE '^- \[ \]' || exit 0

[[ -f "$FILE_PATH" ]] || exit 0

STALE_COUNT=$(grep -E '^- \[ \]' "$FILE_PATH" | grep -vc '재시도 실패' || true)

THRESHOLD=5
if [[ "$STALE_COUNT" -ge "$THRESHOLD" ]]; then
  echo "차단: $FILE_PATH 에 '재시도 실패' 기재 없이 미해결로 남은 항목이 이미 ${STALE_COUNT}개입니다(규칙2 위반 누적). 새 항목을 추가하기 전에 browsermcp로 기존 항목을 위에서부터 순차 재조사하고 [x] 또는 '재시도 실패: <사유>'로 닫으세요." >&2
  exit 2
fi

exit 0
