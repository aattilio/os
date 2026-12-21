# Local downstream ecosystem

This plan keeps `aattilio/os:local` as the only published downstream line. Upstream Omarchy and the account's Omacom pull requests flow into `local`; local patches and removals are then enforced again instead of being lost in a merge. The persistent runtime checkout is a consumer of that published branch, not a second line of private merges.

## Grand milestone — Omarchy local ecosystem 1.0

**Outcome:** make `aattilio/os:local` a reliable, automated downstream product whose updates, desktop defaults, themes, first-party apps, and validation all follow one traceable source of truth.

**Completion contract:** upstream `quattro` and approved Omacom pull requests flow through the local-wins sync into `local`; the declarative removal policy is reapplied and verified after every merge; `/omarchy` fast-forwards to the published `local` ref and builds the runtime from that exact revision; the shipped desktop has one supported window manager (Hyprland) and retains the current pure-scrolling default; existing user state is repaired idempotently by runtime enforcement or a forward migration where persistent state requires one; themes use `colors.toml` palette swatches and ship no preview artwork; each first-party C++ app remains independently buildable and packageable for its supported architectures; and the installed menu and theme picker pass visual acceptance in a disposable VM with screenshots tied to the tested revision.

**Delivery sequence:** Sprints 1–3 establish source, policy, runtime, and migration safety; Sprints 4–6 finish the image-free theme path, menu acceptance, and guardrail documentation; Sprints 7–9 complete first-party app packaging, the Omarchy icon language, and evidence-based CPU performance work; Sprint 10 is the installed-product release gate. Keep each sprint a separately reviewable, atomic change. Do not begin a dependent sprint until its prerequisite exit evidence is available.

## Verified problem inventory

This is the evidence-backed backlog for the milestone, not a claim that every possible defect in every upstream project has already been found. Before changing a sprint's implementation, add any newly reproduced issue here with its root cause, owner sprint, and verification; close it only with evidence from that sprint.

| ID | Problem and verified root cause | Resolution / owner |
|---|---|---|
| LCE-01 | The reusable menu-acceptance ISO points to the 2026-12-10 image, while the local menu and theme work is from 2026-12-20. Its installed menu still declares the obsolete `install-apps` provider, which the current source menu no longer declares; the 2026-12-20 VM run therefore cannot validate the current product. | Build a test ISO from the exact local source and package revisions, run menu and shell-surface acceptance in that disposable VM, and keep the screenshots/logs with that run. Sprint 5 and Sprint 10. |
| LCE-02 | The `omarchy-pkgs` working checkout used for local app work contains untracked `omadisk`, `omasecrets`, and `omarchy-ssh-askpass` package trees. A clean checkout or CI job cannot reproduce package behavior that exists only as untracked files. | Commit and pin the required recipes or explicitly stage reviewed package overlays in the CI/build flow before depending on them. Sprint 7. |
| LCE-03 | The C++ app plan still has unfinished shared-source package recipes, app migrations, and clean-install validation; apps that are not packaged from a pinned common revision cannot be installed or migrated reliably on a clean system. | Complete and verify per-app recipes and architecture support before changing default packages or retiring existing apps. Use `docs/superpowers/plans/2026-12-04-omarchy-cpp-apps-monorepo.md` as the detailed backlog. Sprint 7. |
| LCE-04 | First-party app readiness is uneven: Gliff still lacks listed client/server capabilities; Omadoc and Omadisk have remaining package/default migrations; Omasecrets still needs real vault-import, recovery, and Secret Service interoperability verification. | Finish each app's missing workflows and migration/recovery tests before declaring it a replacement. Sprint 7. |
| LCE-05 | GNOME-specific defaults and integrations are not all retired; the C++ app plan still lists SSH askpass wiring and remaining GNOME package/runtime references as open. | Inventory references, preserve immutable migration reads, and remove runtime dependencies only after their replacements are installed and validated. Sprint 7. |
| LCE-06 | The Omarchy-owned icon system has a direction but no completed inventory, shared visual rules, or per-surface verification. | Define ownership/licensing and palette roles, then migrate and verify icons in focused groups without replacing third-party identity. Sprint 8. |
| LCE-07 | The 4.8/5 GHz and parallel-build stability report has not yet been reproduced against named hardware with frequency, thermal, power-limit, and build evidence. | Establish a repeatable baseline first; keep any initial application read-only and model-specific, and do not claim a universal safe overclock. Sprint 9. |
| LCE-08 | The first current-source ISO attempt did not follow `.github/workflows/local-release-iso.yml`: although the tracked `omadoc` recipe exists in the package checkout, it was not included in `OMARCHY_LOCAL_PACKAGES`, and the base ISO builder rejects extra local package names unless the workflow's overlay-enablement step is applied. Since `install/omarchy-base.packages` already requires `omadoc` and the package is not available from the edge mirror, pacman could not resolve the image. | Use the pinned package source containing the recipe, include `omadoc` in the local package build, apply the workflow's builder overlay, and rerun exact-source VM acceptance. Sprint 5. |
| LCE-09 | The installed `omarchy` package recipe appends `omasecrets` and `omarchy-ssh-askpass` to its packaged base list after the local removal policy has filtered source manifests. The clean local package manifest omits both by design, but the package's post-copy additions silently restore them and make acceptance report them missing. | The ISO package overlay now removes those post-copy additions for stable and dev runtime recipes; `test/shell.d/platform-packages-test.sh` covers both upstream and already-adapted recipe shapes. Rebuild and VM confirmation remain open. Sprint 2 and Sprint 5. |
| LCE-10 | The first current-source VM acceptance run used the upstream ISO smoke-test expectations without applying `.github/scripts/local-iso-patch-isotest.sh`: it expected `foot` and Google Chrome although this local desktop ships Kitty and Brave Origin. | The compatibility patch was applied to the clean harness for the latest VM run; the package and shortcut checks now match the local desktop. Sprint 5. |
| LCE-11 | The existing `/tmp/omarchy-iso` test checkout is not a usable rebuild source: 458 tracked files are absent, its Git configuration has no remote, and its object database cannot provide at least one indexed blob. It also contains a pre-existing modified test harness and generated artifacts that must be preserved. | A separate complete checkout was used for the latest build; the incomplete checkout and its artifacts remain untouched. Sprint 5. |
| LCE-12 | `omarchy-iso-test --sync-all` runs `test/all` before graphical acceptance but leaves the disposable guest's idle service enabled. The service locks after its configured 300-second timeout; the later `success-emoji-picker-search.png` shows the lock password field with the synthetic search text masked instead of the emoji picker, even though the test's layer-presence check passes. This makes later visual assertions unreliable. | The ISO-test compatibility patch now enables stay-awake for the VM test session and restores the prior state during cleanup; the emoji acceptance test also requires the visible `rocket` search text. The focused idle test passes; fresh-VM verification remains pending. Sprint 5 and Sprint 10. |

**Current acceptance status:** A rehearsal ISO was built from Omarchy `859e9de8f` and package recipes `7c3d5d5f`, with Omadoc included. The disposable VM installed successfully; its package check found zero missing core packages, and the root menu visibly rendered `Install` in the captured VM image. The acceptance run still failed: `test/all` and the graphical suite reported failures, and the emoji-picker screenshot proves the session had locked over the UI. Since that run, published `local` advanced to `4fff3fc47`; the working branch has been fast-forwarded to that commit, so the rehearsal ISO is not exact-source evidence for the current HEAD. LCE-09 and LCE-10 were addressed in the rehearsal build, and LCE-11 was avoided by using a complete isolated checkout. LCE-12's test-harness mitigation is implemented; the focused package and idle tests pass, but fresh VM acceptance against current `local` remains required. The rerun could not start because the required `pkexec` authorization for Docker was not granted. All screenshots are synthetic VM artifacts; none were captured from the host desktop.

## Invariants

- `omacom/omarchy:quattro` and approved user PRs → CI local-wins sync → `aattilio/os:local` → working checkout → `/omarchy`.
- `/omarchy` tracks the published `local` ref exactly. It fast-forwards only; it never creates an upstream merge or a policy commit of its own.
- Conflicting edits keep the local side. Paths and packages listed in `.github/local-policy/` stay removed after every upstream or PR merge.
- Hyprland remains the one supported window manager; the default desktop remains pure-scrolling with no dock, glass, compositor titlebars, floating terminal, or floating application menu.
- `omarchy-dev` and `omarchy-settings-dev` are built from the same clean `/omarchy` HEAD as `dev.local.<commit-count>.<sha>`. The numeric commit count keeps pacman upgrades ordered; the channel remains `dev`.
- Migrations are idempotent and remain the mechanism for repairing existing user state; Git ancestry is repaired by the update flow, not by migrations.
- Graphical acceptance and screenshots run only in a disposable VM. The live desktop is never captured.

## Sprint 1 — Canonical source and deletion policy

**Goal:** make published `local` canonical and prevent removed files or packages from returning.

**Applied:** `.github/local-policy/removed-paths` and `removed-packages` drive `.github/scripts/enforce-local-policy.sh`; `omarchy-update-dev` now fast-forwards only the published downstream ref and rejects dirty, ahead, or diverged source checkouts before a runtime build.

**Next:** align the current `/omarchy` checkout to the published branch and rebuild the runtime from it.

**Exit evidence:** `test/shell.d/local-enforce-test.sh`, `test/shell.d/update-dev-recovery-test.sh`, and a clean `/omarchy == aattilio/os:local` check.

## Sprint 2 — CI sync hardening

**Goal:** make the six-hour upstream/PR sync safe by construction.

**Applied:** the sync rejects unpublished work, fast-forwards only a clean behind branch, recomputes local deletions against the merge-base, reapplies them after every merge, and verifies the invariants before pushing.

**Exit evidence:** `test/shell.d/local-enforce-test.sh` covers local deletion versus upstream edit/re-add, conflicting edits, unpublished commits, and behind histories.

## Sprint 3 — Runtime alignment and migrations

**Goal:** keep the installed runtime identical to the published source.

**Work:** preserve the current private `/omarchy` merge on a backup ref, align it to published `local`, guard `omarchy-update-dev-install`, and add only the migrations needed for existing user state. Keep Hyprland as the single supported window manager and retain scrolling as the local default; normalize persisted layout state through the existing idempotent enforcement, adding a forward migration only if upgrade testing proves enforcement alone does not repair it.

**Exit evidence:** package versions carry the published SHA, pending migrations are empty after the update, legacy user state is normalized without loss, and the menu works from the rebuilt runtime.

## Sprint 4 — Image-free theme preview and palette

**Goal:** remove shipped theme preview artwork and redesign preview/palette selection from `colors.toml` without screenshot or PNG dependencies.

**Applied:** the theme switcher uses native palette swatches and text-only rows, bundled `preview.png` assets, the fallback image, and the image preview generator are removed, and the policy keeps them out of future merges. The menu, background action, and legacy image-picker payloads use the native switcher/remover; the image carousel has no theme mode.

**Exit evidence:** focused theme, menu, staging, and policy tests pass; visual picker verification remains assigned to the dedicated VM.

## Sprint 5 — Menu and VM acceptance

**Goal:** prove the complete menu and the new theme picker on the actual installed product.

**Work:** run the menu acceptance suite against the installed product in a dedicated VM, capture synthetic states only inside the VM, and keep screenshots and logs in that run's local artifact directory. Reuse an installed base only when its package and shipped-default revisions match the source being tested; otherwise build a fresh test ISO from the local source and package checkouts.

**Exit evidence:** every visible menu route and runtime provider returns usable content; Apps, Install, Appearance/theme, and related submenus pass in the VM; screenshots and logs identify the tested revision; artifact paths and any remaining failures are reported explicitly.

## Sprint 6 — Documentation and continuous guardrails

**Goal:** keep the ecosystem maintainable.

**Work:** update `docs/local-runtime.md`, `agents/skills/local-downstream.md`, theming documentation, and the relevant skills with the canonical flow, policy manifests, and VM-only visual verification rule.

**Exit evidence:** no document describes `/omarchy` as allowed to create private upstream merges, and focused tests cover every new invariant.

## Forward roadmap

The downstream invariants above are the foundation, not a reason to batch the remaining product work into one change. Take each sprint as a separately reviewable change, keep personal choices on `local`, and use the existing C++ app plan as the detailed source of truth for app-by-app implementation.

## Sprint 7 — First-party app integration

**Goal:** make the Omarchy-owned C++ app ecosystem buildable and installable without making a clean install depend on an incomplete or unpublished monorepo.

**Work:** finish the shared-source package recipes, verify that each package selects and installs exactly one app, then migrate defaults only after each replacement is packaged and its supported workflows pass. Keep each app independently launchable; use SOLID and GoF patterns where they clarify a real boundary, not as a requirement to add all 23 patterns.

**Exit evidence:** package builds and clean-install tests cover every migrated app; x86 and aarch64 availability is recorded; migrations preserve existing user data and can be safely rerun; GNOME-specific runtime dependencies are removed only when their replacements are ready. Track app-level tasks in [`docs/superpowers/plans/2026-12-04-omarchy-cpp-apps-monorepo.md`](../docs/superpowers/plans/2026-12-04-omarchy-cpp-apps-monorepo.md).

## Sprint 8 — Omarchy icon system

**Goal:** give Omarchy-owned apps and shell surfaces a coherent, recognizable icon language that fits the local visual direction while retaining correct application identity.

**Work:** inventory first-party icons and their consumers, define a small set of reusable visual rules and theme roles, then migrate icons in focused groups. Keep upstream and third-party branding intact; do not generate or replace assets merely to increase the icon count.

**Exit evidence:** every changed icon is owned or licensed for reuse, renders legibly at its shipped sizes, follows the same theme roles, and is verified in the disposable-VM acceptance workflow.

## Sprint 9 — CPU performance evidence and safe controls

**Goal:** find and remove software causes of lost performance or unstable parallel builds before proposing hardware tuning.

**Work:** reproduce the reported clock and build behavior on named hardware, capture supported CPU policy, thermal and power-limit telemetry, and correlate it with sustained parallel builds. First deliver read-only diagnosis and documented, reversible recommendations; only consider write controls when a model's firmware/vendor interface, safe bounds, rollback path, and user confirmation are all established.

**Safety boundary:** do not promise a universal "maximum safe clock", run unattended stress/overclock loops, or write voltage, clock, and firmware controls automatically. Silicon, cooling, power delivery, and firmware limits are model-specific; a diagnostic app must report uncertainty rather than invent a safe limit.

**Exit evidence:** baseline and changed results are repeatable on the same hardware, thermals and error checks remain within vendor-supported limits, and unsupported hardware gets a clear read-only result with no attempted writes. Implement any approved desktop utility as a separate C++ app in Sprint 7's monorepo, not as privileged shell code.

## Sprint 10 — Installed-product menu acceptance

**Goal:** verify the complete installed menu, its visible submenu routes, and the native theme palette in a disposable VM.

**Work:** run the acceptance suite against the installed product using the dedicated ISO/VM harness and an image built from the exact source and package revisions under review; capture synthetic menu states only inside the VM, keep screenshots and logs in that run's local artifact directory, and use the results to fix routing or missing-action defects at their source.

**Exit evidence:** every visible menu submenu opens and shows a meaningful row, runtime providers return valid rows, the theme picker uses `colors.toml` swatches without image assets, the tested image corresponds to the current source revision, and the run's screenshots/logs identify that revision. Never capture the active desktop.
