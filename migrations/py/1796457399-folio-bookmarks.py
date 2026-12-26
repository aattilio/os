import ipaddress
import json
import re
import sys
from urllib.parse import urlsplit

def valid_uri(uri: str) -> bool:
    if not uri or any(ord(c) < 0x20 or ord(c) == 0x7F or c == " " for c in uri):
        return False
    try:
        parts = urlsplit(uri)
    except ValueError:
        return False
    if not parts.scheme or not parts.scheme[0].isalpha():
        return False
    if parts.scheme == "file":
        return parts.netloc in ("", "localhost") and parts.path.startswith("/")
    if not parts.netloc:
        return False
    try:
        _ = parts.port
    except ValueError:
        return False
    host = parts.hostname
    if not host:
        return False
    if "[" in parts.netloc or "]" in parts.netloc:
        try:
            ipaddress.ip_address(host)
        except ValueError:
            return False
    return True

def dedupe_key(uri: str) -> str:
    if uri.startswith("file:///"):
        rest = re.sub(r"/+", "/", uri[8:]).rstrip("/")
        return "file:///" + rest
    return uri

seen = set()
items = []
with open(sys.argv[1], "r", encoding="utf-8", errors="replace") as fh:
    for raw in fh:
        line = raw.rstrip("\r\n").lstrip(" \t")
        if not line:
            continue
        if " " in line:
            uri, rest = line.split(" ", 1)
            label = rest.strip()
        else:
            uri = line.strip()
            label = ""
        if not valid_uri(uri):
            continue
        key = dedupe_key(uri)
        if key in seen:
            continue
        seen.add(key)
        items.append({"uri": uri, "label": label})

json.dump(items, sys.stdout, indent=4, ensure_ascii=False)
sys.stdout.write("\n")
