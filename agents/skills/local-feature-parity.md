# Local feature parity

Use this when a new user-facing behavior should exist both as an upstream PR and in the `local` branch.

## Current local parity

- Theme management: `omarchy-theme-blacklist` hides and restores bundled and user themes without deleting files; the local theme picker stays name-only with no preview artwork.
- Background management: background removal resolves cached theme backgrounds to their source, removes linked user pictures without deleting their target, preserves user pictures whose names match theme backgrounds, and reports failures with `theme.backgroundRemoveFailed`.
- Removal: `Remove > Multiple` lists installed removable entries and runs their removal actions together; the catalog is declarative in `default/omarchy/remove-catalog.json`.
- Clipboard: marking rows with `Ctrl+Space` or `Ctrl+click` and pressing `Delete` removes the marked group; single-row delete remains in row/preview actions and `Shift+Delete` clears all history.
- Passwords: `bin/omarchy-sudo-askpass` and `default/py/sudo-askpass.py` show one bullet per character for interactive sudo passwords; no sudoers `pwfeedback` rule is shipped.

## Rules

- Prefer adapters that keep local policy intact rather than copying an upstream branch wholesale.
- Add tests for both the shared behavior and any local-only adaptation (for example the `default/py/` helper path and no `pwfeedback` rule).
- Update `default/i18n/en/*.json`, `default/omarchy/omarchy-menu.jsonc`, and tests together when adding a menu action or notification.
- Update `MEMORY.md` and `README.md` when parity changes.
