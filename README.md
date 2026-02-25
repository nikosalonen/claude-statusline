# claude-statusline

A minimal statusline plugin for Claude Code that shows the current model and context window usage.

## What it shows

```
Opus 4.6  Ctx: 37%
```

- **Model name** - the active Claude model
- **Context usage** - percentage of context window used, color-coded:
  - Dim white: under 50%
  - Yellow: 50-80%
  - Red: over 80%

## Install

```bash
claude plugin install /path/to/claude-statusline
```

Or load directly:

```bash
claude --plugin-dir /path/to/claude-statusline
```

## Setup

After installing, run the setup skill:

```
/claude-statusline:setup
```

This copies the statusline script to `~/.claude/` and configures `settings.json`. Restart Claude Code after setup.

## Manual install

Copy `scripts/statusline.sh` to `~/.claude/statusline-command.sh` and add to `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash ~/.claude/statusline-command.sh"
  }
}
```

## Requirements

- Claude Code 2.x+
- `jq` installed (`brew install jq`)
