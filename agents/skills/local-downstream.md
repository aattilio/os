# Local downstream branch (aattilio/os `local`)

Read this before working on the private `local` downstream of Omarchy: upgrades,
runtime rebuilds, and the pure-scrolling desktop policy. See
[`docs/local-runtime.md`](../../docs/local-runtime.md) for the reference.

## The one base branch

All upgrades and runtime builds are based exclusively on the `local` branch of
`aattilio/os` (the downstream fork). No other branch, checkout, or private line
may be the base of an upgrade.

- The persistent source checkout is `/omarchy` (`OMARCHY_SOURCE_PATH`). It
  moves only to the configured downstream `local` ref and never merges
  upstream or creates policy commits. Clean behind checkouts fast-forward;
  unpublished or diverged commits are preserved automatically on a
  `backup/local-unpublished-*` branch and the checkout resets to
  `aattilio/local`. Dirty worktrees are refused.
- Working checkouts (for example `~/Projects/omarchy`) commit on `local` and
  push to `aattilio/os`. CI and those working checkouts perform upstream and
  PR merges with local-wins conflicts; `/omarchy` receives only the published
  result through `omarchy-update-dev`.

## Package version and source

- `omarchy-update-dev-install` builds `omarchy-settings-dev` and `omarchy-dev`
  from `$OMARCHY_SOURCE_PATH` with `pkgver=dev.<branch>.<commit-count>.<full-sha>`
  (for example `dev.local.20017.914fae4d08c75f2338d2e9abdf04c951447564ef-2`), so the installed runtime always
  shows which branch and commit it was built from. The numeric commit count
  keeps pacman upgrades ordered; SHA lexical order does not. A downstream
  `local` build refuses dirty or non-published source state.
- There is no selectable release channel. `OMARCHY_SOURCE_PATH` identifies the
  sole downstream `local` source. Keep `/etc/omarchy.conf` exporting both
  `OMARCHY_PATH=/usr/share/omarchy` and `OMARCHY_SOURCE_PATH=/omarchy`;
  `omarchy-dev-link` and `omarchy-dev-unlink` rewrite that file and preserve the
  source line.
- Upgrades always rebuild both packages from the latest commit of the branch. A
  system `pacman -Syu` outside `omarchy update` replaces `omarchy-settings-dev`
  with the repo build and desyncs `default/` (the menu) from `shell/` and
  `bin/`, which breaks menu entries.

## Pure-scrolling desktop policy

- No floating windows: the workspace layout is scrolling only
  (`OMARCHY_WORKSPACE_LAYOUTS=scrolling`). The dwindle and floating menu entries
  are hidden by their guards, and setting another default layout is refused.
- No dock, no glass: `.github/scripts/enforce-local-policy.sh` runs in CI after
  merges and reads `.github/local-policy/removed-paths` and `removed-packages`;
  it keeps every local deletion absent and neutralizes `float = true` rules.
  `bin/omarchy-local-enforce` (run at the end of `omarchy update`) clears dock
  and glass toggles and rewrites saved floating or dwindle layouts to scrolling.
- No floating terminal: `omarchy-launch-floating-terminal-with-presentation` is
  removed from the local branch; use `omarchy-launch-presentation-terminal`.
- Theme selection shows names without palette or image previews; bundled
  `preview.png` files and `omarchy-theme-preview-generate` stay removed by
  policy. The menu, background action, and legacy image-picker payloads use
  the native switcher/remover; the image carousel has no theme mode.
- Hide themes with `bin/omarchy-theme-blacklist` (`Appearance → Theme Blacklist`), which multi-selects bundled and user-installed themes without deleting files.
- Background removal resolves cached theme backgrounds to their source, removes linked user pictures without removing their target, preserves user pictures whose names match theme backgrounds, and notifies on failure.
- `Remove > Multiple` uses `default/omarchy/remove-catalog.json` to remove several installed entries together.
- The clipboard manager supports grouped deletion: mark rows with `Ctrl+Space` or `Ctrl+click`, press `Delete` to remove the group, keep single-row deletion in row and preview actions, and use `Shift+Delete` to clear all history.
- Interactive terminal sudo prompts show one bullet per character through `bin/omarchy-sudo-askpass` and `default/py/sudo-askpass.py`; no sudoers `pwfeedback` file is shipped.
- Read [`MEMORY.md`](../../MEMORY.md) before starting and follow the workflow guides under `agents/skills/` for upstream PRs, review triage, local cherry-picks, sync recovery and documentation.

## Verification

- Graphical and VM verification runs in the dedicated CI VM, never on the live
  desktop: `test/ci-vm <image_dir> <sources_dir> <out_dir>` boots a throwaway
  copy of an omarchy-iso image, copies the checkouts in, and runs `./test/all`
  inside the desktop session as the logged-in user. `image_dir` holds a
  `base.qcow2` with `vmlinuz`, `initrd` and `cmdline` beside it plus its
  unpacked files; `sources_dir` holds `omarchy/` (what is tested) and
  `omarchy-pkgs/`.
