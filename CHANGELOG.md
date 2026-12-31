# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [8fe13db] - 2026-12-31 11:30:11 IST

- **Progression**: `a95a8d8` --> `8fe13db`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `8fe13db`
- **Timestamp (IST)**: `2026-12-31 11:30:11 IST`
- **Commit Message**: `feat(setup): initialize MarabuBridge Flutter app and Android APK config`

### Progression Summary
Initialized the MarabuBridge Flutter project inside Source-Code/ and renamed the package to marabu_bridge.
Configured Android applicationId/namespace (com.example.marabu_bridge), MainActivity, manifest label, and optional key.properties release signing.
Built the clean lib/ folder structure with Material 3 light/dark theme, BridgeItem model, LocalStorageService, and four starter screens.
Updated widget tests, web metadata, and Source-Code/README.md; flutter analyze/test/build were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__11-01-36.log (143 bytes, last modified 2026-12-31 11:02:57).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
The timestamp precedes the Prompt 1 edits and commit 8fe13db.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
