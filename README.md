# gemini-onay

Auto-approves Antigravity (Gemini desktop app) command permission prompts on Windows, using UI Automation. Destructive commands (logout, rm -rf, git reset/clean/stash, docker down, wsl --shutdown, DROP TABLE…) are NOT approved — they are only logged.

## Use
1. Download the repo (Code → Download ZIP) and extract it.
2. Double-click `start.cmd` — runs hidden in the background.
3. Double-click `stop.cmd` to stop.

Log: `%TEMP%\antigravity_oto_onay.log`. Requirements: Windows 10/11, Antigravity desktop app.

Türkçe ayrıntı: SKILL.md
