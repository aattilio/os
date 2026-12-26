import fcntl, glob, os, re, struct, sys

VIDIOC_QUERYCAP = 0x80685600
VIDIOC_G_CTRL = 0xC008561B
V4L2_CID_PRIVACY = 0x009A0910
V4L2_CAP_VIDEO_CAPTURE = 0x00000001
V4L2_CAP_VIDEO_CAPTURE_MPLANE = 0x00001000
V4L2_CAP_DEVICE_CAPS = 0x80000000

def sort_key(path):
  m = re.search(r"(\d+)$", path)
  return (0, int(m.group(1)), path) if m else (1, 0, path)

def classify_camera(dev_path, v4l_class_dir):
  """Return 'internal', 'external', or None for virtual cameras with no parent device."""
  dev_dir = os.path.join(v4l_class_dir, os.path.basename(dev_path), "device")
  if not os.path.exists(dev_dir):
    return None
  try:
    cur = os.path.realpath(dev_dir)
  except OSError:
    return None

  while True:
    rem = os.path.join(cur, "removable")
    if os.path.isfile(rem):
      try:
        with open(rem, encoding="utf-8") as fh:
          if fh.read().strip() == "removable":
            return "external"
      except OSError:
        pass
    parent = os.path.dirname(cur)
    if parent == cur:
      break
    cur = parent
  return "internal"

internal_values = []
external_values = []

for path in sorted(glob.glob(sys.argv[1]), key=sort_key):
  kind = classify_camera(path, sys.argv[2])
  if kind is None:
    continue
  fd = None
  try:
    fd = os.open(path, os.O_RDWR | os.O_NONBLOCK)
    cap = bytearray(104)
    fcntl.ioctl(fd, VIDIOC_QUERYCAP, cap)
    caps, dev_caps = struct.unpack_from("II", cap, 84)
    effective_caps = dev_caps if (caps & V4L2_CAP_DEVICE_CAPS) else caps
    if not (effective_caps & (V4L2_CAP_VIDEO_CAPTURE | V4L2_CAP_VIDEO_CAPTURE_MPLANE)):
      continue

    buf = bytearray(struct.pack("Ii", V4L2_CID_PRIVACY, 0))
    fcntl.ioctl(fd, VIDIOC_G_CTRL, buf)
    _, val = struct.unpack("Ii", buf)
    priv = val != 0
  except OSError:
    # A busy or unreadable physical node may still be capturing. Keep it in
    # its group so another camera cannot establish privacy on its behalf.
    priv = None
  finally:
    if fd is not None:
      os.close(fd)

  if kind == "external":
    external_values.append(priv)
  else:
    internal_values.append(priv)

if internal_values:
  if any(v is not None for v in internal_values):
    print("internal", "off" if all(v is True for v in internal_values) else "on")
  else:
    print("none", "unsupported")
elif external_values and any(v is not None for v in external_values):
  print("external", "off" if all(v is True for v in external_values) else "on")
else:
  print("none", "unsupported")
