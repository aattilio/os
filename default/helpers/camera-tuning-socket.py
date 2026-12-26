import socket, sys
sock_path, gamma, contrast, saturation, brightness, warmth, tint = sys.argv[1:8]
parts = []
if gamma: parts.append(f"gamma={gamma}")
if contrast: parts.append(f"contrast={contrast}")
if saturation: parts.append(f"saturation={saturation}")
if brightness: parts.append(f"brightness={brightness}")
if warmth: parts.append(f"warmth={warmth}")
if tint: parts.append(f"tint={tint}")
if not parts:
    raise SystemExit(0)
s = socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM)
try:
    s.sendto(" ".join(parts).encode("utf-8"), sock_path)
finally:
    s.close()
