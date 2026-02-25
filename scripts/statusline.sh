#!/usr/bin/env bash
# Claude Code statusline - shows model and context usage
# Receives JSON via stdin with session data from Claude Code

input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // "Unknown"')

used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
if [ -n "$used_pct" ]; then
  used_pct_int=$(printf "%.0f" "$used_pct")

  # Color context percentage: green <50, yellow 50-80, red >80
  if [ "$used_pct_int" -ge 80 ]; then
    ctx_color="\033[1;31m"  # bold red
  elif [ "$used_pct_int" -ge 50 ]; then
    ctx_color="\033[1;33m"  # bold yellow
  else
    ctx_color="\033[2m"     # dim (default)
  fi

  used_pct_display="${used_pct_int}%"
else
  ctx_color="\033[2m"
  used_pct_display="0%"
fi

printf "\033[2m%s\033[0m  ${ctx_color}Ctx: %s\033[0m" "$model" "$used_pct_display"
