import sys

with open(sys.argv[1], encoding="utf-8", errors="replace") as payload:
  text = payload.read(501)
preview = text[:500].replace("\0", "�")
print(preview + ("…" if len(text) > 500 else ""), end="")
