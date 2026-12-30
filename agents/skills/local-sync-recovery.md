# Local sync and CI recovery

Use this when the twelve-hour `local` sync or an ISO/update job fails.

## Diagnose

1. Read `.github/scripts/sync-local.sh` and the failing workflow log; identify whether the failure is a policy conflict, a normal merge conflict, a missing policy entry, or a test failure.
2. Confirm the working checkout is on `local` and clean. Fetch `downstream` and compare with `downstream/local`.
3. Run the narrowest failing test first, then `bash test/shell.d/local-enforce-test.sh`.

## Recover

- Policy conflicts are resolved only for paths and packages declared in `.github/local-policy/removed-paths` and `.github/local-policy/removed-packages`; reapply removals and neutralizations with `.github/scripts/enforce-local-policy.sh`.
- Normal conflicts stop sync without pushing. Fix them intentionally on a feature branch or `local`, test, and push only to `downstream/local`.
- Never bypass policy enforcement, delete policy entries to make a merge pass, or push an unpublished `/omarchy` checkout. `omarchy-update-dev` preserves diverged commits on `backup/local-unpublished-*`.
- Re-run relevant CI after the fix and update `MEMORY.md` with the cause and recovery if it is likely to recur.

See [`docs/local-runtime.md`](../../docs/local-runtime.md) for the runtime and update pipeline.
