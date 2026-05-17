# claude-statusline

A minimal statusline for [Claude Code](https://claude.ai/code) that shows:

```
◆ user@host › ~/current/dir  │  ✦ Claude Sonnet 4.6  │  ▰▰▱▱▱▱▱▱▱▱  20%
```

- **User / host / directory** — always visible
- **Model name** — which Claude model is active
- **Context bar** — visual usage bar + percentage (green → yellow → red)

Works on every project automatically — no per-project config needed.

---

## Install

### Linux / macOS

```bash
git clone https://github.com/MazterLP/claude-statusline.git
cd claude-statusline
bash install.sh
```

Requires `jq` (`sudo apt install jq` or `brew install jq`).

### Windows (PowerShell 7+)

```powershell
git clone https://github.com/MazterLP/claude-statusline.git
cd claude-statusline
.\install.ps1
```

Restart Claude Code after installing.

---

## What the installer does

1. Copies the script to `~/.claude/` (or `%USERPROFILE%\.claude\` on Windows)
2. Merges the `statusLine` key into your existing `~/.claude/settings.json` — **without touching any other keys**

---

## Files

| File | Purpose |
|---|---|
| `statusline-command.sh` | The statusline script — Linux / macOS |
| `statusline-command.ps1` | The statusline script — Windows |
| `install.sh` | Installer — Linux / macOS |
| `install.ps1` | Installer — Windows |

---

## Uninstall

Remove the `statusLine` key from `~/.claude/settings.json` and delete `~/.claude/statusline-command.sh` (or `.ps1`).
