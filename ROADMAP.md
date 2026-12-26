# Roadmap

Single channel: `local` (downstream `aattilio/os`). All milestones and work items are tracked here and under `plans/`.

## Remotes

Only `downstream` (aattilio/) and `upstream` (omacom/) are used. `origin` and `fork` are removed by default.

## Directives (2026-12-25)

1. **Performance with many open windows** — the desktop must stay performant and responsive even with hundreds of thousands of windows open. Measure before fixing; no speculative optimization.
2. **Correction of all omarchy PRs** — document every open omarchy PR in `plans/ecosystem-inventory.md`, then cherry-pick onto `local` only when aligned with downstream principles. Conflicting PRs must be rebased onto upstream and resolved at the root, not merged.
3. **Data-driven architecture** — data far from code, code far from code. Menus, themes, package lists and configs become declarative data read by generic code. Incremental per area.
4. **Bash-only scripting** — scripts in `bin/` and `install/` stay Bash. Inline Python/JavaScript/Lua blobs must be extracted into separate programs or rewritten in Bash. No new script may introduce embedded blocks of other languages. Completato il 2026-12-26: vedi [`plans/root-consolidation-2026-12-26.md`](plans/root-consolidation-2026-12-26.md), con guardia in `test/shell.d/config-test.sh`.
5. **omacom/* PR conflicts** — rebase onto upstream and resolve conflicts at the root. Known conflicts on `omacom/hyde`.

## Background update

`bin/omarchy-update-local-watch` polls the downstream `local` branch and runs `omarchy-update-dev` when it moves. Enable with `systemctl --user enable --now omarchy-update-local-watch.service`.