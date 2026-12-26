# Local Omarchy runtime

`local` is the canonical downstream branch and the default branch of `aattilio/os`. The repository tracks the default branch of Omacom's public `omacom/omarchy` repository, resolved from the upstream remote on every sync, so an upstream branch rename needs no code or workflow change; `local` carries the personal desktop changes. A package-backed install keeps `OMARCHY_PATH` at `/usr/share/omarchy` and sets `OMARCHY_SOURCE_PATH` to the persistent `local` checkout.

`omarchy-local-update-candidate` discovers the current published `local` tip and prints its full SHA only if the checkout and exact-revision CI preflight accept it. Network failures, a moving tip, and failed or pending CI produce no candidate. This is a discovery primitive, not an automatic updater.

An ordinary local update clears its previous completion record before changing packages. A pinned interactive `omarchy update` writes its SHA atomically to `${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/local-update-completed` only after the full update, optional mise and AUR work, and boot verification succeed. The post-CI runner instead stages the record and publishes it only after an independent source/package check; once mutation starts, a failed attempt removes the canonical record. A missing record means that completion is unknown, not that the source checkout or installed packages are necessarily unchanged. The record alone does not establish that the currently installed runtime still matches it.

`omarchy-local-update-complete <sha>` checks that record against the clean `local` checkout and the recorded full 40-character source versions of both installed runtime packages. It returns 0 for a match, 1 for an incomplete or mismatched state, and 2 when it cannot inspect the state. `OMARCHY_LOCAL_UPDATE_RECORD` can point the check at a staging record for the runner. It does not check the current published tip, CI, or installed file integrity and does not start an update.

`OMARCHY_UPDATE_PRESERVE_ORPHANS=1` skips the update's usual automatic orphan-package removal for an interactive caller that explicitly wants to keep them. The post-CI full-system runner does not set it, so it follows the normal `omarchy update -y` orphan-package behavior. The ordinary `-y` behavior is otherwise unchanged.

`OMARCHY_UPDATE_PACMAN_PKEXEC=1` makes `omarchy-update-pacman` request authorization through `pkexec` while preserving the package transaction's working directory and update environment. The post-CI runner also supplies a temporary `sudo` adapter for the other update stages and passes the same adapter to `yay`; it never falls back to passwordless sudo.

The downstream `local-release-iso.yml` workflow builds and tests the local ISO in GitHub Actions. Its daily schedule runs at midnight in Europe/Rome. Do not build the release ISO locally. A successful run publishes the tested ISO as numbered `.part-00`, `.part-01`, … files in a GitHub Release, alongside the part list, SHA-256 checksum, source-revision manifest, and assembly scripts. Each part is kept below GitHub's per-asset size limit. The scripts fetch the latest release, assemble `omarchy-local.iso` in the current directory, and verify its checksum before keeping the file; they do not write to a USB drive.

If publication fails after `.github/workflows/` changed on `local` during the build, GitHub's workflow-permission restriction can prevent the tested older revision from being tagged. The failed run requests one new ISO build of the current `local` branch instead of attaching the tested image to a different commit. Other publication failures remain failures and do not trigger this retry.

On Linux, run:

```bash
curl -fsSL https://github.com/aattilio/os/releases/latest/download/assemble-local-iso.sh | bash
```

On Windows PowerShell, run:

```powershell
iex (iwr -UseBasicParsing https://github.com/aattilio/os/releases/latest/download/assemble-local-iso.ps1).Content
```

Both commands download the release parts and leave the verified `omarchy-local.iso` in the current directory. The scripts refuse to overwrite an existing ISO with that name.

## Self-hosted post-CI full-system updates

`.github/workflows/local-update.yml` listens for a completed `Tests` run on `aattilio/os:local`. It accepts only successful `push` and `workflow_dispatch` events whose `head_repository.full_name` is exactly `aattilio/os` and whose workflow path is `.github/workflows/test.yml`; the downstream repository's own `fork: true` identity is expected. Pull-request runs never reach it. The job checks out the exact `workflow_run.head_sha` with a checkout action locked to a commit in `.github/workflows/actions.lock` and `clean: true`. That checkout is verification-only: it is never the runner entrypoint or a PATH entry. The packaged `/usr/bin/omarchy-local-update-runner` runs on a runner labelled `self-hosted, omarchy-local, Linux`. Before trusting the checkout or the update, the runner rechecks the same contract at the privilege boundary: event `workflow_run` on `aattilio/os` and `refs/heads/local` for `local-update.yml`, plus the `test.yml` path, `local` branch, push or dispatch event, successful conclusion, and tested SHA in the event payload. `omarchy-update-local-watch` polls the published `local` branch and runs `omarchy-update-dev` when it moves, but skips while a graphical session is active (Hyprland, quickshell, or `graphical-session.target`), so it does not replace runtime files under the live desktop.

The runner verifies the exact Actions checkout with absolute Git, including ignored files, and independently verifies that `/omarchy` is a clean local branch that can fast-forward to the same SHA. Actions Git environment is scrubbed, and repository-local hooks, fsmonitor, SSH command, and worktree settings are disabled for these checks. The runtime installer likewise uses packaged provenance/CI helpers and isolated Git attributes in runner mode. The runner then verifies the published tip and exact successful CI run before invoking the packaged real `omarchy update -y`. The update changes system packages first, fast-forwards `/omarchy`, rebuilds `omarchy-settings-dev` and `omarchy-dev`, runs strict migrations, updates mise and AUR packages, applies the normal orphan-package handling, and verifies the boot chain. The Actions work directory must be dedicated to this job and separate from the persistent `/omarchy` checkout. CI tests the source revision; the two runtime packages are rebuilt afterward from the pinned `local-packaging.ref`, so the Tests workflow is not represented as a build of those exact packages.

A temporary PATH adapter routes the update's `sudo` calls and `yay`'s elevation to the packaged root-owned helper through `/usr/bin/pkexec`. The main pacman transaction and runtime installer use the same adapter in runner mode. The helper starts with a fixed system PATH and root environment, allows only update commands with restricted operands, rejects caller-selected Omarchy/source/adapter paths and pacman root/config redirection, and does not accept shell or `env` execution. Migrations that require privileged shell forms defer in strict mode instead of running unverified code and must be completed interactively. The initial authorization and every real privileged command require polkit `auth_admin`; `sudo -n` probes grant no privilege and fail closed. The runner does not disable polkit or use passwordless sudo. Strict mode also requires a successful snapshot and rejects deferred migrations, AUR discovery or update failures, optional-tool failures, and an unverified or not-applicable boot chain.

The runner stages `local-update-completed`, checks the clean source and both full-SHA package versions with `omarchy-local-update-complete`, and atomically renames the record only after those checks pass. Preflight, lock-acquisition, explicit authorization, and failures before the snapshot/mutation gate preserve the last-known-good record. Once mutation starts, a failed attempt leaves no canonical completion record; the runner publishes only after the independent final checks pass. Source, packages, and migrations are not one transaction, so partial system state remains possible even though a false completion record is not published.

No self-hosted runner is registered by this repository change. Register one as the user who owns `/omarchy`, with a dedicated Actions work directory separate from `/omarchy` and the label `omarchy-local`, using a short-lived GitHub runner registration token. Install and verify the packaged runner, root helper, adapter, and polkit policy before activating the workflow. Start it from the same graphical session as that user (or from a user service that preserves the session's `DBUS_SESSION_BUS_ADDRESS`, `XDG_RUNTIME_DIR`, and polkit agent); a headless SSH-only runner cannot authorize the package transaction. Do not register it as an untrusted PR runner. GitHub Actions provides the free CI/workflow side; the existing machine provides the self-hosted runner, so no paid third-party bot is required.

## Agent permission boundaries

`omarchy-agent` launches harnesses in their regular permission mode by default; `--ask-for-approval` remains accepted as a compatibility no-op. A task is passed directly only when the harness keeps its interactive approval flow, otherwise the launcher leaves it on the clipboard and opens the interactive session. Game Vibes Studio keeps Antigravity in sandboxed accept-edits mode, Claude limited to file tools, and Codex inside its workspace-write sandbox. Voice Codex sessions use read-only or workspace-write sandboxing; voice Claude sessions use accept-edits mode and file tools only. These boundaries prevent those unattended child processes from inheriting unrestricted shell and filesystem access.

## Glyph logo and source layout

The Omarchy mark is the 15×15 glyph everywhere. `logo.txt` is the block-glyph terminal form, `logo.svg` is the 300×300 glyph, `default/plymouth/logo.png` is the 300×300 five-band glyph, and `default/splash/ui/Logo.qml` draws the same glyph and bands for the boot splash, login screen and startup cover. `omarchy-show-logo` renders responsive Braille glyph tiers, and the provisioning header, About branding, updates and the screensaver default use the glyph, not the extended wordmark.

Bash helpers live under `scripts/` directories, such as `install/scripts/`, `default/scripts/`, `.github/scripts/` and repository tooling in `scripts/`. Isolated programs live under language directories: `default/py/`, `default/lua/`, `default/js/`, `migrations/py/`, `migrations/lua/`, `install/provisioning/py/`, `install/hardware/microsoft/py/`, `.github/scripts/py/`, `.github/scripts/ps1/` and `scripts/py/`. `test/shell.d/config-test.sh` rejects new embedded Python, Lua or JavaScript heredocs and inline interpreter calls in Bash scripts.

## Personal desktop choices

The private runtime defaults `OMARCHY_WORKSPACE_LAYOUTS` to `scrolling`, so saved dwindle or floating workspace settings are ignored. The layout engine remains configurable: a user who intentionally wants additional layouts can set a comma-separated list such as `dwindle,scrolling,floating` in a later `~/.config/uwsm/env.d` file. The workspace bar uses numeric workspace labels. Everforest is part of the maintained theme set; optional themes remain user-removable through the hidden-themes preference, which hides menu entries without deleting upstream theme data. Keep only the themes and icon sets actually used on this machine installed or exposed in its menus.

The local desktop is pure-scrolling and debloated. `.github/scripts/enforce-local-policy.sh` runs in CI after merges and reads `.github/local-policy/removed-paths` and `removed-packages`, so every local deletion stays deleted, including dock files, blocked packages, and theme preview artwork. It also neutralizes `float = true` rules and titlebars. `bin/omarchy-local-enforce` runs at the end of `omarchy update` and clears dock and glass toggles and rewrites saved floating or dwindle layouts to scrolling. There is no floating terminal launcher: `omarchy-launch-floating-terminal-with-presentation` is removed from the local branch; use `omarchy-launch-presentation-terminal`. Theme selection shows the theme name only; bundled `preview.png` files and the image preview generator are intentionally absent.

On the Samsung Galaxy Book4 NP750XGK-KG2IT, `Fn+F5` is mapped through hwdb to the standard touchpad toggle. The in-kernel `samsung-galaxybook` driver handles `Fn+F11` and cycles `/sys/firmware/acpi/platform_profile`; a live test emitted platform-profile change events and left `powerprofilesctl` reporting the selected profile. `Fn+F12` is Samsung's firmware Fn Lock toggle, so its effect is checked by using the top-row hotkeys without holding Fn, not by expecting a Hyprland keybinding. The driver exposes the keyboard backlight through the standard LED class when the model supports it.

Brave Origin uses native Wayland, keeps normal GPU compositing, and disables the Vulkan backend without forcing Chromium's experimental Linux VA-API decode and encode features. A prior Brave `SIGBUS` on `Chrome_IOThread` occurred with `AcceleratedVideoDecodeLinuxGL`, `AcceleratedVideoDecodeLinuxZeroCopyGL`, and `AcceleratedVideoEncoder` enabled. Those overrides are absent from the current launch configuration; since that configuration was updated, no newer Brave core dump is recorded and the running GPU process reports zero recent crashes. This is the machine's tested stability configuration, not a guarantee against future browser or driver regressions.

Never take, record, or OCR screenshots of the active desktop without the user's current, specific authorization. For visual acceptance, use a disposable VM with synthetic content and keep its captures local; CI artifacts must not include screenshots or screen recordings.

## Consolidation (2026-12-26)

This section records the downstream `local` consolidation work, item by item.

### Wordmark removal

- Every Omarchy mark is the 15×15 glyph from `omarchy-theme-set-splash-icon` / `icon.png`.
- Removed the extended wordmark from `logo.txt`, `logo.svg`, `default/plymouth/logo.png`, `default/splash/ui/Logo.qml`, `shell/startup-cover.qml`, `shell/services/BackgroundIntro.qml`, `bin/omarchy-show-logo`, and `bin/omarchy-provision-owner`.
- Theme selection shows the theme name only; no palette or image previews.
- No floating windows, no dock, no glass, no floating terminal launcher. `OMARCHY_WORKSPACE_LAYOUTS=scrolling` is enforced by `.github/scripts/enforce-local-policy.sh` and `bin/omarchy-local-enforce`.

### Helper reorganization

- Added `default/scripts/upstream.sh`.
- Moved `install/helpers` to `install/scripts`.
- Moved `default/helpers` to `default/{py,lua,js}`.
- Moved `migrations/helpers` to `migrations/{py,lua}`.
- Moved `.github/scripts/*.py` to `.github/scripts/py`.
- Moved `.ps1` to `.github/scripts/ps1`.
- Moved `scripts/i18n-sync.py` to `scripts/py/i18n-sync.py`.
- Moved `.github/release/assemble-local-iso.sh` to `.github/scripts/assemble-local-iso.sh`.
- No Python, Lua, or JavaScript is embedded in Bash. `test/shell.d/config-test.sh` guards this.

### Dynamic upstream default branch

- The default upstream branch is never hardcoded.
- `omarchy_upstream_default_branch <remote> [repo]` resolves it with `git ls-remote --symref <remote> HEAD`.
- Workflows use the GitHub default branch instead of `quattro`.
- Works if the upstream branch is renamed (for example to `cinque`).

### `/omarchy` divergence recovery

- A clean behind checkout fast-forwards to the published tip.
- A dirty worktree is refused.
- Unpublished or diverged commits are preserved on `backup/local-unpublished-<UTC timestamp>`, then the checkout resets to the published tip.
- Only the five most recent backup branches are kept; older ones are deleted.
- `/omarchy` must be on `local` and clean before a build.

### App launch failure root cause

- The failure was a package desync: an old `omarchy-dev` against a repo `omarchy-settings-dev`.
- System upgrade now ignores `omarchy-dev` and `omarchy-settings-dev` (`--ignore`), so the repo versions are never pulled.
- The local rebuild uses `--assume-installed gnome-keyring` because the upstream PKGBUILD still lists it.
- Both dev packages are rebuilt together from the same source commit.

### GNOME removal

- `gnome-keyring` is removed and replaced by `omasecrets`.
- `gnome-keyring` is in `.github/local-policy/removed-packages`.
- Migration `1796398240.sh` drops `gnome-disk-utility`, `papers`, and `gnome-keyring`, and installs `omadoc`, `omadisk`, `omasecrets`.
- Migration `1798290368.sh` removes stray `omarchy-dev` and `gnome-keyring` tokens from `IgnorePkg` in `/etc/pacman.conf`.
- `brave-origin-bin` only opt-depends on GNOME keyring support, so removal does not break it.

### Update robustness

- CI resolves every conflict with local-wins, then reapplies the policy removals. It does not stop on unhandled conflicts.
- The updater never merges upstream into `/omarchy`; it only fast-forwards to the published `local` ref.
- `omarchy-update-dev-install` copies the installer to a temp file before running it.
- Presentation terminal no longer shows logos or the done/failed prompt.
- Keyring update output is forced to `LC_ALL=C` so filters work in any locale.
- `omarchy-update-system-pkgs` hides benign "ignoring package upgrade" lines.

### Documentation and style

- README, `docs/`, `AGENTS.md`, `agents/skills/local-downstream.md`, `docs/local-runtime.md`, `docs/file-layout.md`, `docs/boot-splash.md`, `docs/i18n.md`, `docs/testing.md`, `plans/quality-sprints.md`, and `plans/root-consolidation-2026-12-26.md` rewritten in prose.
- Bash style: `#!/bin/bash`, two-space indent, `[[ ]]`, `(( ))`, full `if`/`else`.
- No coauthor trailer on commits. Push only to `downstream/local`.

### Tests verified

- `config-test.sh`, `local-enforce-test.sh`, `update-dev-recovery-test.sh`, `i18n-test.sh`, `pkg-drop-test.sh`, `region-pacman-test.sh`, `show-logo-test.sh`, `theme-set-splash-test.sh`, `provision-owner-keyboard-test.sh`, `apply-lock-test.sh`, `launch-browser-test.sh`, `security-fingerprint-remove-test.sh`, `fingerprint-package-test.sh`, `tailscale-receive-test.sh`, `desktop-entry-launch-test.sh`.
