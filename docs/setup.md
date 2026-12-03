# Setup Guide

## Install

```powershell
.\install.ps1
```

This symlinks the repo into `%USERPROFILE%\.vscode\extensions\` (or copies it if
symlinks aren't permitted). Then in VS Code:

1. Reload the window  `Ctrl+Shift+P` → **Developer: Reload Window**
2. `Ctrl+K Ctrl+T` → pick **Solarized Osaka (Night)**

Because it's a symlink, a `git pull` in this repo updates the installed theme with
no reinstall. To uninstall: delete `%USERPROFILE%\.vscode\extensions\solarized-osaka-night`.

## Palette (night)

| Role | Hex |
|------|-----|
| Background | `#001419` |
| Panels / sidebar | `#000f14` |
| Line highlight | `#002d38` |
| Selection / borders | `#073541` |
| Comments | `#586e74` |
| Foreground | `#839495` |
| Green (keywords) | `#859900` |
| Blue (functions) | `#278bd3` |
| Cyan (strings) | `#2aa298` |
| Yellow (types) | `#b28600` |
| Orange (regex/escape) | `#ca4c16` |
| Magenta (numbers) | `#d33682` |
| Violet (properties) | `#6d72c5` |
| Red (errors) | `#dc312e` |

## Editing the theme

All colors live in `themes/solarized-osaka-night-color-theme.json`:
- `colors`: UI surfaces ([Theme Color Reference](https://code.visualstudio.com/api/references/theme-color))
- `tokenColors`: TextMate syntax scopes
- `semanticTokenColors`: language-server semantic tokens

To find the scope under your cursor: `Ctrl+Shift+P` → **Developer: Inspect Editor Tokens and Scopes**.
With a symlink install, edits apply on the next window reload.