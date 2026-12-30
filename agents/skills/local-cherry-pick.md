# Cherry-picking upstream work into local

Use this to move an open `aattilio` PR or a small upstream pattern into the private `local` branch when it fits the local paradigm.

## Decide whether it belongs

- Cherry-pick when the change improves the pure-scrolling, debloated, glyph-only, declarative local desktop, or fixes a command `local` already ships (for example the background removal picker, theme blacklist, clipboard manager, debloat removal menu, or terminal password feedback).
- Skip or adapt when it conflicts with local policy: floating windows, dock, glass, floating terminal, wordmark logos, theme preview artwork, emoji menu glyphs, embedded Python/Lua/JS in Bash, `|| true` in runtime `bin/` commands, or the custom downstream updater.
- Do not replace local-specific commands such as the custom `omarchy-update-dev` with an upstream PR version without checking behavior first.
- Do not cherry-pick a PR that only changes generic upstream behavior if it does not improve the local branch; CI already syncs open `aattilio` PRs into `local`.

## Apply safely

1. Inspect the PR commit and its tests, then fetch the branch: `git fetch downstream refs/heads/<branch>:refs/remotes/downstream/<branch>`.
2. Cherry-pick the smallest commit. If it conflicts in local menu/i18n files, resolve by keeping both local and new keys in valid JSON/JSONC and verify with `python3` or the i18n/menu tests.
3. Adapt code to local layout: Python helpers go in `default/py/`, Lua in `default/lua/`, JS in `default/js/`; adjust tests and helper paths accordingly.
4. Keep local styling: no `|| true` in runtime `bin/` commands, no conflict markers, use helper commands and `omarchy-notification-send`.
5. Run `bash test/shell.d/local-enforce-test.sh` plus focused tests for the feature. Commit with a succinct message and push only `downstream/local`.

## Recent examples

- Grouped clipboard deletion: cherry-picked directly from `downstream/feature/clipboard-delete-actions`.
- Theme blacklist: copied the command and adapted the local menu/i18n entries where local uses the native theme switcher.
- Background removal fix: applied the linked-picture, user-theme, and missing-file fixes to the local background removal picker and added the shell error notice.
- Multi-select removal: cherry-picked `Remove > Multiple` into the local menu; resolve `cli.json` conflicts by keeping both title keys.
- Sudo bullets: rewrote the upstream inline Python askpass as `bin/omarchy-sudo-askpass` calling `default/py/sudo-askpass.py`, and removed the sudoers `pwfeedback` file.
