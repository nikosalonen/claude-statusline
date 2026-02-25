---
name: setup
description: Install the claude-statusline plugin by copying the script and configuring settings.json
---

Set up the Claude Code statusline by doing the following:

1. Copy the statusline script from `${CLAUDE_PLUGIN_ROOT}/scripts/statusline.sh` to `~/.claude/statusline-command.sh`
2. Make it executable with `chmod +x`
3. Read `~/.claude/settings.json` and add or update the `statusLine` field:
   ```json
   "statusLine": {
     "type": "command",
     "command": "bash ~/.claude/statusline-command.sh"
   }
   ```
4. Preserve all other existing settings in the file
5. Tell the user to restart Claude Code for changes to take effect
