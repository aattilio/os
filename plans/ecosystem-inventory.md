# Ecosystem inventory and root roadmap

Snapshot: 2026-12-24T17:08:46Z. This is a read-only GitHub inventory, not a claim that the listed work is complete. No repository, milestone, issue, or pull request was changed while producing it.

## Scope and source of truth

- `aattilio/oma*` is the set returned by `gh repo list aattilio` for names beginning with `oma`: 15 repositories. `aattilio/omarchy` redirects to `aattilio/os`, so the downstream repository is tracked separately below.
- `omacom` contains 105 visible repositories. GitHub's search API reports 7,743 open pull requests across the organization and 5,291 in `omacom/omarchy` alone. These counts are large enough that automatic merging or claiming completion would be unsafe.
- A “roadmap path” below means a path whose name contains milestone, roadmap, sprint, or plan in the default-branch tree. It does not imply that the document is complete or current.
- `MILESTONE.md` is the root index. `plans/local-ecosystem.md` remains the detailed downstream plan, `plans/quality-sprints.md` the quality backlog, and the C++ app plan remains the app implementation detail. This inventory is a dated snapshot and triage index, not another independent backlog.

## Downstream root

| Repository | Default branch | Open PRs | GitHub milestones | Local roadmap documents |
|---|---|---:|---|---|
| `aattilio/os` | `local` | 0 | none | `MILESTONE.md`, `plans/local-ecosystem.md`, `plans/quality-sprints.md`, `docs/superpowers/plans/2026-12-04-omarchy-cpp-apps-monorepo.md` |

## `aattilio/oma*` inventory

| Repository | Branch | Open PRs | GitHub milestones | Roadmap paths found | Root sprint / next action |
|---|---|---:|---|---|---|
| `aattilio/omaclock` | `main` | 0 | none | `docs/roadmap.md` | A1: review that roadmap against the app tokens, packaging, and tests. |
| `aattilio/omarchy-iso` | `quattro` | 0 | none | `plans/`, `plans/consumer-secure-boot.md`, `test/vm-image/nightly-plan` | Q1: keep ISO and VM acceptance tied to the exact local source and package revisions. |
| `aattilio/oma-cast` | `main` | 0 | none | none found | A1: add the app to the common parity checklist; do not invent a separate backlog. |
| `aattilio/omarchy-screensaver` | `main` | 0 | none | none found | A1: verify theme and lifecycle behavior against the common checklist. |
| `aattilio/omazed` | `master` | 0 | none | none found | A1: verify opaque theme generation and locale handling; keep any upstream proposal separate. |
| `aattilio/omasnap` | `main` | 0 | none | none found | A1: verify theme and packaging behavior against the common checklist. |
| `aattilio/omaview` | `master` | 0 | none | `plans/omaview.md`, `plans/mockups/` | A1: review the existing plan and mockups before changing the app. |
| `aattilio/omacalc` | `master` | 0 | none | none found | A1: verify theme tokens, package pin, and tests. |
| `aattilio/omawrite` | `master` | 0 | none | none found | A1: verify theme tokens, package pin, and tests. |
| `aattilio/omacut` | `master` | 0 | none | none found | A1: verify theme tokens, package pin, and tests. |
| `aattilio/omarchy-ssh-askpass` | `main` | 0 | none | none found | A1: verify agent isolation and packaging against the common checklist. |
| `aattilio/omadisk` | `main` | 0 | none | none found | A1: verify disk workflows, package pin, and clean-install tests. |
| `aattilio/omadoc` | `main` | 0 | none | none found | A1: verify selection/markup, theme behavior, package pin, and tests. |
| `aattilio/omasecrets` | `main` | 1 | none | none found | A1: triage PR #15, `Bound secret portal descriptor writes`, then verify import, recovery, and Secret Service interoperability. |
| `aattilio/omarchy-pkgs` | `master` | 0 | none | `bin/unpublish-plan`, `tests/published-build-plan.sh`, `tests/unpublish-plan.sh` | P1: keep package pins and clean builds aligned with the published app revisions. |

The only open PR in this `aattilio/oma*` set at snapshot time is [aattilio/omasecrets#15](https://github.com/aattilio/omasecrets/pull/15). The other repositories have no open PRs according to the same search API. No milestone exists in these repositories.

## `omacom` inventory and triage boundary

| Scope | Verified snapshot |
|---|---|
| Organization | 105 visible repositories; 7,743 open PRs organization-wide. |
| `omacom/omarchy` | 5,291 open PRs; milestone `4.7.0` is open with 68 open issues and 186 closed issues. |
| Oldest open PR in the main repository | [#3507 — Support theming for multiple Chromium Profiles](https://github.com/omacom/omarchy/pull/3507), created 2025-11-22. |
| Newest open PR in the main repository | [#24501 — Avoid silently arming Cancel on Agents sign-in](https://github.com/omacom/omarchy/pull/24501), created 2026-12-24. |

The existing downstream sync merges only pull requests authored by `aattilio` into `local`; it does not merge every Omacom PR. The root triage plan is therefore:

1. Paginate the complete open-PR inventory instead of treating the first 100 results as the whole backlog.
2. Separate maintainer-owned PRs, user-authored PRs eligible for the downstream sync, stale PRs, and PRs with unresolved bot findings.
3. Assign each item to an existing sprint or to a new atomic fix with reproduction and focused tests.
4. Address `omacom/omarchy` milestone `4.7.0` only through its actual issues and PRs; do not close it as a documentation exercise.
5. Never merge or close a PR automatically as part of this inventory. Shared fixes use an upstream feature branch based on the upstream default and target `quattro`.

## Root sprints

| ID | Outcome | Exit evidence |
|---|---|---|
| R0 — Single source | Remove release-channel commands, menu rows, templates, and channel-specific tests from the downstream; keep one local pacman template pair per platform. | Focused pacman, region, menu, i18n, CLI, and policy tests pass; old channel paths stay absent after sync. |
| R1 — Root roadmap | Make `MILESTONE.md` the root index and link the detailed downstream, quality, app, and inventory documents. | Every existing roadmap has one owner and a link; no duplicate independent backlog is presented as canonical. |
| R2 — Post-CI full-system local update | Use GitHub Actions for CI and a packaged self-hosted runner for the exact tested `local` SHA, with a clean verification-only Actions checkout, a separate fast-forward-only `/omarchy` target, the full `omarchy update` sequence, strict snapshot/migrations/boot verification, and an allowlisted pkexec boundary. | A runner registered in the user's polkit session picks up a successful `test.yml` run for the exact SHA, applies the normal orphan-package handling, records completion only after full-system and package verification, and refuses dirty, ignored-file-spoofed, diverged, untested, moving, or incomplete revisions. |
| A1 — App parity | Apply the common theme, packaging, migration, and test checklist to every `aattilio/oma*` repository. | Each repository has a named owner, current roadmap link, and focused verification; no app is declared complete from tokens alone. |
| P1 — Packaging | Keep `omarchy-pkgs` pins and clean builds aligned with app source revisions. | Clean package builds and the published-build/unpublish tests pass for the pinned revisions. |
| Q1 — Installed-product acceptance | Validate the exact downstream source and package revisions in a disposable VM. | Installation, first update, menu routes, and synthetic acceptance checks pass; screenshots remain local to the VM run. |
| O1 — Omacom triage | Inventory and prioritize the Omacom PR backlog and milestone `4.7.0` without automatic merges. | A complete paginated triage list has owner, state, root cause, and verification for each item; maintainer approval is required for merges. |

## Regeneration

The snapshot can be refreshed with read-only GitHub CLI commands. Counts come from GitHub search; roadmap paths come from each default-branch Git tree. A full PR triage must use pagination rather than relying on the first page.

```bash
gh repo list aattilio --limit 1000 --json name,defaultBranchRef
gh api 'search/issues?q=org%3Aomacom%20is%3Apr%20is%3Aopen&per_page=100'
gh api 'search/issues?q=repo%3Aomacom%2Fomarchy%20is%3Apr%20is%3Aopen&per_page=100'
gh api repos/omacom/omarchy/milestones/15
```
