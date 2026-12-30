# Documentation and project memory

Use this after any workflow, branch, policy, or feature change.

## Keep these in sync

- `MEMORY.md` at the repository root is the session handoff: branch layout, current local decisions, PR numbers, verification recipes, and next steps.
- `README.md` summarizes the downstream `local` branch for a new contributor, including pure-scrolling/debloat policy, hidden themes, CI sync, and new local features.
- `AGENTS.md` lists task guides, style rules, local checkout rules, privilege rules, and where skills live.
- `agents/skills/local-downstream.md` is the reference for working on `local`; update it when policy or runtime behavior changes.
- `docs/local-runtime.md` holds runtime/update/ISO details; link to it instead of duplicating long reference text.

## Style

- Write full lines in markdown; break only at headings and list items. Use concise, direct English.
- Link skills from the Task Guides list in `AGENTS.md` and mention major additions in `README.md`.
- Keep `MEMORY.md` current after each PR batch or local cherry-pick; state what changed, what passed, and what remains to verify.
