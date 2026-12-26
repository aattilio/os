import collections, sys
a, b = sys.argv[1].split(), sys.argv[2].split()
if collections.Counter(a) != collections.Counter(b):
    sys.exit(1)
key = lambda t: "ro/rw" if t in ("ro", "rw") else t.split("=", 1)[0]
for k in {key(t) for t in a}:
    if [t for t in a if key(t) == k] != [t for t in b if key(t) == k]:
        sys.exit(1)
