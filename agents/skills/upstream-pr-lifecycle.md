# Upstream PR lifecycle

Use this for every pull request to `omacom/omarchy` from `aattilio/os`.

## Create or resume a branch

1. Resolve the upstream default branch from `git ls-remote --symref upstream HEAD` or the project's existing updater helper; do not hardcode `quattro`.
2. Fetch upstream and the downstream branch before touching an existing PR: `git fetch upstream`, then `git fetch downstream refs/heads/<branch>:refs/remotes/downstream/<branch>`.
3. Create a focused branch based on the upstream default (`downstream/feature/<name>`, `downstream/fix/<name>`, or `downstream/feat/<name>`). Never base an upstream PR on `local` and never push `local` as a PR head.
4. Keep one coherent change per branch, with tests covering the behavior and the smallest relevant test run passing.

## Open and update

- Run the smallest focused test, push with `git push --force-with-lease downstream HEAD:refs/heads/<branch>`, and open or update the PR with `gh pr ... --repo omacom/omarchy`.
- Keep the title concise and the body short English prose: what changed, why, and how it was checked. Do not use markdown lists or headings unless the user asks.
- Do not close a PR unless the user explicitly asks. If a PR is closed by upstream, record that in `MEMORY.md` and do not reopen it without instruction.
- When a remote branch gains Omarchybot commits, rebase or merge locally without overwriting them; never force-push an older tip over a bot commit.

## Handoff to local

After the PR is updated, check whether the change belongs on `local` under `agents/skills/local-cherry-pick.md`. Record the PR number and decision in `MEMORY.md`.
