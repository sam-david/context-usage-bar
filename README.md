# context-usage-bar

A status line plugin for [Claude Code](https://claude.ai/claude-code) that displays a persistent, color-coded context window usage bar at the bottom of your terminal.

![screenshot](screenshot.png)

## What it shows

- **Context usage progress bar** — 20-character visual bar showing how full your context window is
- **Model name** — the display name of the active model (e.g. Opus 4.6)
- **Session cost** — estimated API-equivalent cost in USD (what the session would cost at per-token API pricing)

The bar changes color based on usage:
- **Green** — under 70%
- **Yellow** — 70–89%
- **Red** — 90%+

## Installation

1. Copy or symlink `statusline.sh` to `~/.claude/`:

   ```bash
   ln -s /path/to/context-usage-bar/statusline.sh ~/.claude/statusline.sh
   ```

2. Add the status line config to `~/.claude/settings.json`:

   ```json
   {
     "statusLine": {
       "type": "command",
       "command": "~/.claude/statusline.sh"
     }
   }
   ```

3. Restart Claude Code. The bar appears at the bottom of your terminal.

## Requirements

- [jq](https://jqlang.org/) — used to parse the session JSON

## Customization

The script receives a JSON object from Claude Code on stdin with these fields:

| Field | Description |
|-------|-------------|
| `.context_window.used_percentage` | Context usage % |
| `.context_window.remaining_percentage` | Context remaining % |
| `.context_window.current_usage.input_tokens` | Input tokens this turn |
| `.context_window.current_usage.output_tokens` | Output tokens this turn |
| `.context_window.context_window_size` | Total context size (e.g. 200000) |
| `.context_window.total_input_tokens` | Cumulative input tokens |
| `.context_window.total_output_tokens` | Cumulative output tokens |
| `.model.display_name` | Friendly model name |
| `.model.id` | Full model ID |
| `.cost.total_cost_usd` | Session cost (API-equivalent USD) |
| `.cost.total_duration_ms` | Total session duration |
| `.cost.total_api_duration_ms` | Time spent in API calls |
| `.cost.total_lines_added` | Lines added this session |
| `.cost.total_lines_removed` | Lines removed this session |
| `.version` | Claude Code version |
| `.workspace.current_dir` | Current working directory |
| `.workspace.project_dir` | Project root |
