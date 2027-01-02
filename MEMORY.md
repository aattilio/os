# Project memory

This file keeps the working memory for `aattilio/os` (`local`) in the repository so a new session can continue without losing context. Update it when a workflow, branch, or policy decision changes.

## Branches and remotes

- `upstream` is `https://github.com/omacom/omarchy.git`; its default branch is resolved dynamically and may be renamed (currently `quattro`).
- `downstream` is `https://github.com/aattilio/os.git`; `local` is its default and only downstream branch.
- `downstream/main` is an immutable mirror of the upstream default branch. Never commit custom work there.
- Feature branches for upstream PRs use `downstream/feature/*`, `downstream/fix/*`, or `downstream/feat/*` based on the upstream default, never on `local`.
- Fetch the remote branch before editing or pushing an existing PR branch: `git fetch downstream refs/heads/<branch>:refs/remotes/downstream/<branch>`. Omarchybot can add commits to an open PR branch; never force-push over them.
- Push shared PR branches with `git push --force-with-lease downstream HEAD:refs/heads/<branch>`. Push `local` only to `downstream/local`.

## Local desktop decisions

- The desktop is pure-scrolling and debloated: no floating windows, no dwindle default, no dock, no glass, no floating terminal launcher, no theme preview artwork, and no emoji menu glyphs.
- Every Omarchy mark is the 15×15 glyph; do not restore the extended wordmark in text, Braille, SVG, PNG, splash, startup, provisioning, or updates.
- Keep hidden built-in and user themes hidden through `bin/omarchy-theme-blacklist` and the `hidden-themes` preference; do not delete theme files to hide them.
- Menus, themes, package lists, and configs are declarative data. Keep custom personal preferences on `local` unless the user asks for a separate upstream proposal.
- Bash stays Bash. Sourced helpers live in `scripts/`; isolated Python, Lua, JavaScript, and PowerShell live in `py/`, `lua/`, `js/`, and `ps1/` directories. No embedded Python/Lua/JS in Bash, no `|| true` in runtime `bin/` commands, and no conflict markers.
- Privileged work on `local` uses `bin/omarchy-pkexec`, which opens one pkexec dialog per session and routes later calls through the root helper in `default/py/update-privilege.py` (`omarchy-pkexec` upstream PR #26434), with a short reason through `omarchy-shell -q omarchy.polkit expect`. Terminal sudo password feedback uses `bin/omarchy-sudo-askpass` and `default/py/sudo-askpass.py`, not sudoers `pwfeedback`.
- Local additions merged into `local` on 2026-12-30: grouped clipboard deletion (mark with `Ctrl+Space`/`Ctrl+click`, `Delete` removes the group, `Shift+Delete` clears all), multi-select theme blacklist, fixed background removal for linked/user-theme/user pictures, multi-select `Remove > Multiple`, and bullet sudo askpass adapted to the local `default/py/` layout.
- Existing local policy files are `.github/local-policy/removed-paths` and `.github/local-policy/removed-packages`; `bin/omarchy-local-enforce` and `.github/scripts/enforce-local-policy.sh` enforce them after updates and CI sync.

## Upstream PR workflow

- Every bot and human review comment on an open `aattilio` PR gets a decision: fix with a focused test, explain why it is already addressed or non-blocking, or leave unchanged only with a clear reason. Do not close PRs unless the user asks.
- Keep PR titles and bodies concise English prose. Avoid markdown lists and headings in the PR body unless the user asks for them.
- Before editing, inspect branch commits, existing tests, and review comments. After editing, run the smallest relevant test, push with lease, and update the PR body.
- New shared features added on 2026-12-30: #25869 removes the default titlebar tile button, #25871 adds `Remove > Multiple`, #25873 adds grouped clipboard deletion, and #20021 replaces sudoers asterisks with bullet askpass feedback.
- PR #23175 keeps the Braille logo in `logo.txt` and generates Braille glyphs in the console font. PR #20023 adds multi-select hide/restore for bundled and user themes. PR #23275 keeps the USB panel and encrypted-drive unmount locking. PR #22760 maps install categories and excludes browser language packs.
- PR #23675 resolves cached theme backgrounds to their source, allows user theme backgrounds, removes only symlinks for linked user pictures, preserves user pictures with the same name as theme backgrounds, and notifies on failure.
- PR #26434 adds `omarchy-pkexec`, a per-session shared pkexec broker, backed by `default/py/update-privilege.py` and covered by `test/shell.d/pkexec-broker-test.sh`.

## Publishing and CI

- Local CI merges upstream and open `aattilio` PRs into `local` every twelve hours, resolving only policy conflicts and reapplying removals before verifying and pushing.
- `omarchy-update-dev` follows only the published `local` ref. `/omarchy` is the persistent source checkout (`OMARCHY_SOURCE_PATH`); `OMARCHY_PATH` stays `/usr/share/omarchy`. Diverged or unpublished checkout commits are preserved on `backup/local-unpublished-*` before resetting to the published tip.
- ISO and runtime details live in `docs/local-runtime.md`. CI sync and policy enforcement live in `.github/scripts/sync-local.sh` and `.github/scripts/enforce-local-policy.sh`.

## Verification recipes

- Workspace layouts: `env -u OMARCHY_WORKSPACE_LAYOUTS bash test/shell.d/hyprland-workspace-layout-test.sh`.
- Local policy: `bash test/shell.d/local-enforce-test.sh`.
- Focused feature tests: `bash test/shell.d/clipboard-test.sh`, `bash test/shell.d/remove-multiple-test.sh`, `bash test/shell.d/sudo-askpass-test.sh`, `bash test/shell.d/theme-install-guards-test.sh`, `bash test/shell.d/image-picker-test.sh`, `bash test/shell.d/i18n-test.sh`, `bash test/shell.d/menu-test.sh`.
- The local pre-commit hook runs the x86 test suite. Long commits may need a 300-second command timeout.
- Existing local branch quirks can show up in broad tests unrelated to a change (for example old `|| true` in three bin commands or unreferenced catalog keys); do not hide new failures behind them. Fix anything introduced by the change and report pre-existing failures separately.

## Session handoff

When ending a session, update this file with new branch decisions, PR numbers, and next steps. Keep `README.md`, `AGENTS.md`, and `agents/skills/local-downstream.md` consistent with any policy or workflow change.
