import subprocess
import sys

base = sys.argv[1]


def show(revision, path):
    result = subprocess.run(
        ["git", "show", f"{revision}:{path}"],
        capture_output=True,
        text=True,
    )
    return result.stdout.splitlines() if result.returncode == 0 else []


files = subprocess.check_output(
    ["git", "diff", "--name-only", f"{base}..HEAD", "--", "install"],
    text=True,
).splitlines()
removed = set()
for path in files:
    if not path.endswith(".packages"):
        continue
    before = show(base, path)
    after = {line.strip() for line in show("HEAD", path)}
    for line in before:
        name = line.strip()
        if name and not name.startswith("#") and name not in after:
            removed.add(name)
for name in sorted(removed):
    print(name)
