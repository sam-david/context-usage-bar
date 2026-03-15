#!/bin/bash
input=$(cat)

# Parse fields (single jq call for efficiency)
eval "$(echo "$input" | jq -r '
  @sh "PCT=\(.context_window.used_percentage // 0 | floor)",
  @sh "MODEL=\(.model.display_name // .model // "unknown")",
  @sh "COST=\(.cost.total_cost_usd // 0)"
' | tr ',' '\n')"

# Round cost to 3 decimals
COST=$(printf "%.3f" "$COST")

# Progress bar (20 chars wide)
FILLED=$((PCT * 20 / 100))
EMPTY=$((20 - FILLED))
BAR=$(printf "%${FILLED}s" | tr ' ' '▓')$(printf "%${EMPTY}s" | tr ' ' '░')

# Color based on context usage
if [ "$PCT" -ge 90 ]; then
  COLOR="\033[31m"  # Red
elif [ "$PCT" -ge 70 ]; then
  COLOR="\033[33m"  # Yellow
else
  COLOR="\033[32m"  # Green
fi
RESET="\033[0m"

printf "${COLOR}${BAR}${RESET} %s%% · %s · \$%s" "$PCT" "$MODEL" "$COST"

# Available fields from JSON input:
# .context_window.used_percentage     - context usage %
# .context_window.remaining_percentage - context remaining %
# .context_window.current_usage.input_tokens
# .context_window.current_usage.output_tokens
# .context_window.context_window_size  - total context size
# .context_window.total_input_tokens   - cumulative input tokens
# .context_window.total_output_tokens  - cumulative output tokens
# .model.display_name                  - friendly model name (e.g. "Opus 4.6")
# .model.id                           - full model ID
# .cost.total_cost_usd                - session cost in USD
# .cost.total_duration_ms             - total session duration
# .cost.total_api_duration_ms         - time spent in API calls
# .cost.total_lines_added             - lines added this session
# .cost.total_lines_removed           - lines removed this session
# .version                            - Claude Code version
# .workspace.current_dir              - current working directory
# .workspace.project_dir              - project root
