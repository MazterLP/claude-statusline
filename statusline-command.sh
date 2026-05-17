#!/usr/bin/env bash
# Claude Code statusline — Linux / macOS
input=$(cat)

user=$(whoami)
host=$(hostname -s | cut -d'-' -f1)
dir=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // empty')
[ -z "$dir" ] && dir=$(pwd)
dir_display=$(echo "$dir" | sed "s|$HOME|~|")

model=$(echo "$input" | jq -r '.model.display_name // empty')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

RESET="\033[0m"
BOLD="\033[1m"
DIM="\033[2m"
GRAY="\033[90m"
PURPLE="\033[35m"
CYAN="\033[96m"
YELLOW="\033[93m"
GREEN="\033[92m"
RED="\033[91m"

sep="${GRAY} › ${RESET}"
left="${GRAY}◆${RESET} ${BOLD}${PURPLE}${user}@${host}${RESET}${sep}${BOLD}${CYAN}${dir_display}${RESET}"

right=""
if [ -n "$model" ]; then
  right="${YELLOW}✦ ${model}${RESET}"
fi

if [ -n "$used" ]; then
  used_int=$(printf "%.0f" "$used")
  if [ "$used_int" -ge 80 ]; then
    ctx_color="${RED}"
  elif [ "$used_int" -ge 50 ]; then
    ctx_color="${YELLOW}"
  else
    ctx_color="${GREEN}"
  fi
  bar_width=10
  filled=$(( used_int * bar_width / 100 ))
  empty=$(( bar_width - filled ))
  bar=""
  i=0; while [ "$i" -lt "$filled" ]; do bar="${bar}▰"; i=$(( i + 1 )); done
  i=0; while [ "$i" -lt "$empty"  ]; do bar="${bar}▱"; i=$(( i + 1 )); done
  right="${right}  ${GRAY}│${RESET}  ${ctx_color}${bar}${RESET}  ${DIM}${used_int}%${RESET}"
fi

if [ -n "$right" ]; then
  printf "%b" "${left}  ${GRAY}│${RESET}  ${right}"
else
  printf "%b" "$left"
fi
