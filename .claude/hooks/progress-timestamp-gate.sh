#!/bin/bash
# 규칙5("즉시 갱신") 이행 게이트.
# progress.md의 실시간 로그 라인(체크리스트 형식)에 적히는 타임스탬프가
# 실제 현재시각과 크게 어긋나면 차단한다. "(회고 기록)" 표시가 있으면 예외.
set -euo pipefail

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

[[ "$FILE_PATH" == *progress.md ]] || exit 0

NEW_CONTENT=$(echo "$INPUT" | jq -r '.tool_input.new_string // .tool_input.content // empty')

LOG_LINES=$(echo "$NEW_CONTENT" | grep -E '^- \[[x ]\].*[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}' || true)
[[ -z "$LOG_LINES" ]] && exit 0

NOW_EPOCH=$(date +%s)
THRESHOLD_SEC=$((15 * 60))

while IFS= read -r line; do
  [[ -z "$line" ]] && continue
  echo "$line" | grep -q '회고 기록' && continue

  TS=$(echo "$line" | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}' | tail -1)
  [[ -z "$TS" ]] && continue

  TS_EPOCH=$(date -d "$TS" +%s 2>/dev/null || echo "")
  [[ -z "$TS_EPOCH" ]] && continue

  DIFF=$(( NOW_EPOCH - TS_EPOCH ))
  DIFF_ABS=${DIFF#-}

  if (( DIFF_ABS > THRESHOLD_SEC )); then
    echo "차단: progress.md에 기록하려는 시각(${TS})이 실제 현재시각과 $((DIFF_ABS / 60))분 차이납니다(규칙5 '즉시 갱신' 위반 가능성). 실시간 기록이면 현재시각을 쓰고, 과거 사건을 회고 기록하는 것이라면 줄 끝에 '(회고 기록)'을 명시하세요." >&2
    exit 2
  fi
done <<< "$LOG_LINES"

exit 0
