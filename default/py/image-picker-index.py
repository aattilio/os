import hashlib
import os
import sys

cache_dir, index_file, pending_path, resolved_path = sys.argv[1:5]
VIDEO_EXTS = (".mp4", ".m4v", ".mov", ".webm", ".mkv", ".avi")

indexed = {}
try:
  with open(index_file, "r", encoding="utf-8", errors="surrogateescape") as f:
    for line in f:
      parts = line.rstrip("\n").split("\t")
      if len(parts) >= 3 and parts[2]:
        indexed.setdefault((parts[0], parts[1]), parts[2])
except OSError:
  pass

cached_jpgs = set()
failed_markers = set()
try:
  with os.scandir(cache_dir) as it:
    for entry in it:
      if not entry.is_file():
        continue
      name = entry.name
      if name.endswith(".jpg"):
        cached_jpgs.add(name)
      elif name.endswith(".jpg.failed"):
        failed_markers.add(name)
except OSError:
  pass

raw_paths = sys.stdin.buffer.read().split(b"\0")
entries = []
matched_jpgs = set()

for raw in raw_paths:
  if not raw:
    continue
  image = os.fsdecode(raw)
  try:
    st = os.stat(image)
  except OSError:
    continue
  sig = f"{st.st_size}:{int(st.st_mtime)}"
  h = indexed.get((image, sig))
  if not h:
    h = hashlib.md5(f"{image}\t{sig}".encode("utf-8", "surrogateescape")).hexdigest()
  jpg_name = f"{h}.jpg"
  if jpg_name in cached_jpgs:
    matched_jpgs.add(jpg_name)
  is_video = image.lower().endswith(VIDEO_EXTS)
  entries.append((image, is_video, os.path.join(cache_dir, jpg_name), jpg_name))

has_legacy_candidates = bool(cached_jpgs - matched_jpgs)
pending = []
resolved = []

for image, is_video, thumbnail, jpg_name in entries:
  if is_video:
    if jpg_name in cached_jpgs:
      resolved.append((image, True, thumbnail))
    elif f"{jpg_name}.failed" not in failed_markers:
      pending.append((image, thumbnail))
      resolved.append((image, True, thumbnail))
  else:
    if jpg_name in cached_jpgs:
      resolved.append((image, False, thumbnail))
    else:
      chosen = image
      if has_legacy_candidates:
        try:
          with open(image, "rb") as f:
            legacy_name = hashlib.file_digest(f, "md5").hexdigest() + ".jpg"
          if legacy_name in cached_jpgs:
            chosen = os.path.join(cache_dir, legacy_name)
        except OSError:
          pass
      resolved.append((image, False, chosen))

if pending:
  with open(pending_path, "wb") as pf:
    for image, thumbnail in pending:
      pf.write(os.fsencode(image) + b"\0" + os.fsencode(thumbnail) + b"\0")
  with open(resolved_path, "wb") as rf:
    for image, is_video, thumbnail in resolved:
      rf.write(
        os.fsencode(image) + b"\0"
        + (b"1" if is_video else b"0") + b"\0"
        + os.fsencode(thumbnail) + b"\0"
      )
else:
  out = sys.stdout.buffer
  for image, _, thumbnail in resolved:
    out.write(os.fsencode(image) + b"\t" + os.fsencode(thumbnail) + b"\n")
