import importlib
import sys

if len(sys.argv) != 2:
  raise SystemExit(2)
try:
  importlib.import_module(sys.argv[1])
except Exception:
  raise SystemExit(1)
