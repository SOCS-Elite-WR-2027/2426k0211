# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [31c1132] - 2026-12-02 02:24:26 IST

- **Progression**: `a5352d4` --> `26e8b06` --> `31c1132`
- **Old Commit Hash**: `a5352d4` (changelog commit: `26e8b06`)
- **New Commit Hash**: `31c1132`
- **Timestamp (IST)**: `2026-12-02 02:24:26 IST`
- **Commit Message**: `change the color`

### Progression Summary
Updated `SRC/styles.css` to change the page background to a soft slate gradient (`#e0e7ff` to `#f8fafc`) using a dedicated `--page-bg` CSS custom property.
Kept `--bg` updated to `#eef2f7` so secondary UI elements like the filter bar and button hover states remain crisp and legible.
Set `background-color: #e0e7ff`, `background-image: var(--page-bg)`, and `background-attachment: fixed` on `body`.

### Keylogger Report
Reviewed `setup/keylogger/Windows/logs/2026-12-02__02-08-20.log` covering the latest session activity from 02:19:24 to 02:21:29+.
Captured the VS Code prompt `"change the color of bg"` (after backspacing `"add"`), followed by staging changes with `git add .` and invoking `/comm`.
Recorded entering the commit message `"change the color"`, matching the committed styling update in `SRC/styles.css`.

---

## [a5352d4] - 2026-12-02 02:15:15 IST

- **Progression**: `None (Initial Commit)` --> `a5352d4`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a5352d4`
- **Timestamp (IST)**: `2026-12-02 02:15:15 IST`
- **Commit Message**: `to do list webiste version 1`

### Progression Summary
Created the initial version of the To-Do List web application in `SRC/` with `index.html`, `styles.css`, and `app.js`.
Added task creation, completion toggling, inline editing, deletion, filtering (`All`/`Active`/`Completed`), and `localStorage` persistence.
Included the project `setup/` template files, commit-progression changelog skill, and Windows keylogger sources and logs.

### Keylogger Report
Reviewed `setup/keylogger/Windows/logs/2026-12-02__02-08-20.log` covering activity from 02:08:20 to 02:14:04.
Captured VS Code, Chrome, and Edge actions: requesting the to-do list application, running `git init`, `git config --list`, `git add .`, creating the GitHub repo, and setting `origin`.
Recorded browser testing in Edge (`To-Do List` page, typing `"water"`) and entering the commit message `"to do list webiste version 1"`, matching the committed initial version.

---
