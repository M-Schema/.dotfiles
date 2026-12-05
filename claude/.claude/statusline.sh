#!/usr/bin/env bash
# Claude Code statusline. Receives session context as JSON on stdin.

input=$(cat)

model=$(jq -r '.model.display_name // "?"' <<<"$input")
cwd=$(jq -r '.workspace.current_dir // .cwd // "?"' <<<"$input")
dir=$(basename "$cwd")
branch=$(git -C "$cwd" branch --show-current 2>/dev/null)
cost=$(jq -r '.cost.total_cost_usd // 0' <<<"$input")
over200k=$(jq -r '.exceeds_200k_tokens // false' <<<"$input")
output_style=$(jq -r '.output_style.name // empty' <<<"$input")

M=$'\033[35m'; Y=$'\033[33m'; G=$'\033[32m'; C=$'\033[36m'; R=$'\033[31m'; X=$'\033[0m'

out="${M}󰚩 ${model}${X}  ${Y} ${dir}${X}"
[ -n "$branch" ] && out="${out}  ${G} ${branch}${X}"
[ -n "$output_style" ] && out="${out}  ${M}✨ ${output_style}${X}"
out="${out}  ${C}$(printf '$%.2f' "$cost")${X}"
[ "$over200k" = "true" ] && out="${out}  ${R} >200k${X}"

printf "%s" "$out"
