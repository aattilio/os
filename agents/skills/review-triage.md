# Review triage for aattilio PRs

Use this when bot or human review comments arrive on any open `aattilio` PR.

## Triage each comment

1. List all open PRs and their unresolved review threads; group by PR so each PR gets one coherent fix and one push.
2. For each comment, decide: fix it with a focused test, state why it is already addressed, or mark it non-blocking with a concrete reason. Do not close a PR to resolve a review.
3. Check the current remote tip first. If Omarchybot already pushed a fix, keep that commit and update the PR body instead of duplicating or force-pushing over it.
4. Verify the exact behavior named in the review with a focused test. For shell tests that depend on workspace layouts, unset ambient state with `env -u OMARCHY_WORKSPACE_LAYOUTS`.
5. Push with lease, update the PR body to concise prose when the scope changed, and record the decision in `MEMORY.md`.

## What good fixes look like

- Preserve user state (cursor, backgrounds, linked pictures, hidden themes) unless the bug explicitly requires changing it.
- Prefer helper commands and existing style rules from `AGENTS.md`: two-space indentation, `[[ ]]`/`(( ))`, `#!/bin/bash`, and no `|| true` in runtime `bin/` commands.
- For local-only code, put non-Bash programs in their language directory; do not copy embedded Python from an upstream PR into `bin/`.
- Do not add speculative features beyond the review point. Fix the cause, add or adjust the smallest test, and stop when it passes.
