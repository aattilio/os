import sys
import tomllib

try:
    with open(sys.argv[1], "rb") as config:
        print("set" if "update" in tomllib.load(config) else "unset")
except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError):
    print("unreadable")
