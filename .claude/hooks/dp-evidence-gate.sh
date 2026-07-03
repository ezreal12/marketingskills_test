#!/bin/bash
# §4-2-4(Method D 통과 후보 독립DP 5개) 범위이탈 방지 게이트.
# candidates.md에 HOLD/REJECT/70+ 같은 스코어 밴드 판정을 새로 적으려는 편집을 가로채서,
# 그 편집 안에 서로 다른 출처 도메인이 5개 미만이고 명시적 예외 태그도 없으면 차단한다.
set -euo pipefail

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

[[ "$FILE_PATH" == *candidates.md ]] || exit 0

NEW_CONTENT=$(echo "$INPUT" | jq -r '.tool_input.new_string // .tool_input.content // empty')

echo "$NEW_CONTENT" | grep -qE '\bHOLD\b|\bREJECT\b|딥다이브우선' || exit 0

# 명시적 예외 문서화(§4-2-4 미적용 사유)가 있으면 통과.
echo "$NEW_CONTENT" | grep -qE '§4-2-4|4-2-4 예외|5개.*기준.*적용하지 않' && exit 0

DOMAIN_COUNT=$(echo "$NEW_CONTENT" \
  | grep -oE 'https?://[^/ )>,"]+' \
  | sed -E 's#https?://##; s#^www\.##' \
  | sort -u | wc -l)

MIN_DOMAINS=5
if (( DOMAIN_COUNT < MIN_DOMAINS )); then
  echo "차단: HOLD/REJECT 등 스코어 밴드 판정을 기록하려는데 이 편집 안의 서로 다른 출처 도메인이 ${DOMAIN_COUNT}개뿐입니다(§4-2-4는 Method D 통과 후보에 독립DP 5개 이상을 요구). 근거를 보강하거나, 이 후보가 §4-2-4 예외 대상(Method D 미통과 등 정성적 단계)이면 그 사유를 이 편집에 명시하세요." >&2
  exit 2
fi

exit 0
