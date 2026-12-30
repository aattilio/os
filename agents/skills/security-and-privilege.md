# Security and privilege on local

Use this for privileged commands, password prompts, sudoers files, and desktop authorization.

## Rules

- Always request local privilege with `pkexec` and announce a short reason through `omarchy-shell -q omarchy.polkit expect`. Never ask for a password in chat.
- When a repository command calls `sudo` internally, route it through the `pkexec`-backed adapter that preserves user build paths and ownership.
- Interactive bash sudo prompts use `bin/omarchy-sudo-askpass`, which calls `default/py/sudo-askpass.py` and shows one bullet per character on `/dev/tty`. Do not ship sudoers `Defaults pwfeedback` on `local` and do not put Python inside the Bash command.
- Keep secrets and credentials out of commits, PR bodies, and chat. Do not echo password bytes; write only the final password line to stdout for sudo.
- Verify privilege changes with focused tests such as `bash test/shell.d/sudo-askpass-test.sh`, `bash test/shell.d/sudoers-test.sh`, and the relevant polkit/notification test.

See [`docs/passwordless-sudo.md`](../../docs/passwordless-sudo.md) and [`docs/polkit-lock-boundary.md`](../../docs/polkit-lock-boundary.md) for the system model.
