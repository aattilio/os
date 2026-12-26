import struct
import sys

with open(sys.argv[1], "rb") as f:
    compat = f.read()

if not compat:
    raise SystemExit(0)

header = struct.pack(">II", 3, len(compat))
matches = []
for path in sys.argv[2:]:
    try:
        with open(path, "rb") as f:
            data = f.read()
    except OSError:
        continue
    pos = 0
    while True:
        idx = data.find(compat, pos)
        if idx == -1:
            break
        if idx >= 12 and data[idx - 12:idx - 4] == header:
            matches.append(path)
            break
        pos = idx + 1

if len(matches) == 1:
    print(matches[0])
