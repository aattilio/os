# Local downstream ecosystem

This plan keeps `aattilio/os:local` as the only published downstream line. Upstream Omarchy and the account's Omacom pull requests flow into `local`; local patches and removals are then enforced again instead of being lost in a merge. The persistent runtime checkout is a consumer of that published branch, not a second line of private merges.

## Invariants

- `omacom/omarchy:quattro` and approved user PRs → CI local-wins sync → `aattilio/os:local` → working checkout → `/omarchy`.
- `/omarchy` tracks the published `local` ref exactly. It fast-forwards only; it never creates an upstream merge or a policy commit of its own.
- Conflicting edits keep the local side. Paths and packages listed in `.github/local-policy/` stay removed after every upstream or PR merge.
- The default desktop remains pure-scrolling: no dock, no glass, no compositor titlebars, no floating terminal, and no floating application menu.
- `omarchy-dev` and `omarchy-settings-dev` are built from the same clean `/omarchy` HEAD as `dev.local.<sha>`. The channel remains `dev`.
- Migrations are idempotent and remain the mechanism for repairing existing user state; Git ancestry is repaired by the update flow, not by migrations.
- Graphical acceptance and screenshots run only in a disposable VM. The live desktop is never captured.

## Sprint 1 — Canonical source and deletion policy

**Goal:** make published `local` canonical and prevent removed files or packages from returning.

**Applied:** `.github/local-policy/removed-paths` and `removed-packages` now drive `.github/scripts/enforce-local-policy.sh`; the focused policy test covers directory removal, platform package lists, and preservation of new upstream entries.

**Next:** make `/omarchy` fast-forward-only and reject dirty, ahead, or diverged source checkouts before a runtime build.

**Exit evidence:** `test/shell.d/local-enforce-test.sh`, `test/shell.d/update-dev-recovery-test.sh`, and a clean `/omarchy == aattilio/os:local` check.

## Sprint 2 — CI sync hardening

**Goal:** make the six-hour upstream/PR sync safe by construction.

**Work:** remove blind fast-forward and force-create behavior, reject unpublished work instead of discarding it, reapply the declarative removal policy after every merge, and run invariant checks before pushing `local`.

**Exit evidence:** sync fixtures cover local deletion versus upstream edit/re-add, conflicting edits, and ahead/behind histories; CI pushes only a policy-clean branch.

## Sprint 3 — Runtime alignment and migrations

**Goal:** keep the installed runtime identical to the published source.

**Work:** preserve the current private `/omarchy` merge on a backup ref, align it to published `local`, guard `omarchy-update-dev-install`, and add only the migrations needed for existing user state.

**Exit evidence:** package versions carry the published SHA, pending migrations are empty after the update, and the menu works from the rebuilt runtime.

## Sprint 4 — Image-free theme preview and palette

**Goal:** remove shipped theme preview artwork and redesign preview/palette selection from `colors.toml` without screenshot or PNG dependencies.

**Work:** inventory every preview consumer, replace the image-grid theme picker with native palette swatches and text rows, remove bundled `preview.png` assets and fallback artwork, and preserve user themes without `colors.toml` through an explicit fallback.

**Exit evidence:** no bundled theme preview images remain, focused theme tests pass, and the picker is verified visually only in the VM.

## Sprint 5 — Menu and VM acceptance

**Goal:** prove the complete menu and the new theme picker on the actual installed product.

**Work:** run the menu acceptance suite in the dedicated CI VM, capture synthetic states only inside that VM, and keep screenshots and logs in the local test artifact directory.

**Exit evidence:** Apps, Install, Appearance/theme, and related submenus pass in the VM; artifact paths and any remaining failures are reported explicitly.

## Sprint 6 — Documentation and continuous guardrails

**Goal:** keep the ecosystem maintainable.

**Work:** update `docs/local-runtime.md`, `agents/skills/local-downstream.md`, theming documentation, and the relevant skills with the canonical flow, policy manifests, and VM-only visual verification rule.

**Exit evidence:** no document describes `/omarchy` as allowed to create private upstream merges, and focused tests cover every new invariant.
