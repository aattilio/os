# Omarchy

Omarchy is a beautiful, fun and agentic Linux distribution by DHH.

## The manual

The [Omarchy manual](manual/01-welcome-to-omarchy.md) is the authoritative guide. It covers [installing Omarchy](manual/02-getting-started.md), [the desktop](manual/07-coming-from-mac-or-windows.md), [themes](manual/39-themes.md), [updates](manual/47-updates.md) and [troubleshooting](manual/50-troubleshooting.md). Read more at [omarchy.org](https://omarchy.org).

## The downstream `local` branch

`local` is the default branch of `aattilio/os` and the only downstream channel. It follows the default branch of upstream `omacom/omarchy`, which CI resolves from the upstream remote on every sync instead of hardcoding a branch name, so an upstream rename such as `cinque` needs no change here. Personal changes live on `local`. The desktop is pure-scrolling and debloated: windows do not float, and the dock, glass effects, the floating terminal launcher, theme previews and emoji menu glyphs are gone. Menus use icon glyphs instead. Every Omarchy mark is the 15×15 glyph: the terminal logo, the boot and login splash, the startup cover, the About branding, updates, the provisioning header, the plymouth logo and the screensaver default no longer carry the extended wordmark in text or Braille. Bash helpers live in `scripts/` directories and isolated Python, Lua and JavaScript programs live in language directories such as `py/`, `lua/` and `js/`.

CI merges upstream and my pull requests into `local` every twelve hours. It resolves conflicts only for the removals and files declared in the local policy, stops without pushing when anything else conflicts, and keeps hidden built-in themes hidden. The updater follows only the published `local` ref. A diverged `/omarchy` checkout is reconciled automatically: unpublished commits are preserved on a `backup/local-unpublished-*` branch, then the checkout resets to the published tip and the runtime packages are rebuilt. `omarchy-update-local-watch` can do that in the background when the branch moves, but not while a graphical session is running. A completed CI run can trigger a self-hosted full-system update, and a scheduled workflow builds the local ISO as parts that the assembly scripts download and verify. The details are in [`docs/local-runtime.md`](docs/local-runtime.md).

Directives for this downstream: keep the desktop performant with many windows (measure before fixing); document every open omarchy PR in `plans/ecosystem-inventory.md` and cherry-pick only when aligned; move menus, themes, package lists and configs to declarative data; keep scripts Bash-only with no embedded blocks of other languages. `bin/omarchy-update-local-watch` polls the downstream `local` branch and runs `omarchy-update-dev` when it moves. Enable it with `systemctl --user enable --now omarchy-update-local-watch.service`.

The local desktop adds a multi-select theme blacklist (`Appearance → Theme Blacklist`), grouped clipboard deletion (`Ctrl+Space` or `Ctrl+click` to mark rows, `Delete` to remove the group, `Shift+Delete` to clear all), `Remove > Multiple` for multi-select debloat, fixed background removal for linked and user-theme pictures, and bullet feedback for interactive terminal sudo passwords through `bin/omarchy-sudo-askpass` and `default/py/sudo-askpass.py` without sudoers `pwfeedback`. Start with [`MEMORY.md`](MEMORY.md) for branch layout, current decisions and session handoff, and see the task guides in [`AGENTS.md`](AGENTS.md) and [`agents/skills/`](agents/skills/) for upstream PR lifecycle, review triage, local cherry-picking, sync recovery and documentation upkeep.

Thanks to David Heinemeier Hansson for making Omarchy and for letting people fork it, change it and publish their own version freely. Viva Omarchy, viva DHH.

## License

Omarchy is released under the [MIT License](https://opensource.org/licenses/MIT).
