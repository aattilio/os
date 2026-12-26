import fcntl, math, mmap, os, struct, sys, time, zlib

tty, icon_file, go, mask = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
KDSETMODE, KDGETMODE, KD_TEXT, KD_GRAPHICS = 0x4B3A, 0x4B3B, 0, 1
background, color = bytes.fromhex("1a1b26"), bytes.fromhex("9ece6a")

# Setup's finished icon, which comes only once it has finished.
while not os.path.exists(icon_file):
  if os.path.exists(go):
    sys.exit(1)
  time.sleep(0.05)
with open(icon_file) as f:
  icon = f.read().split()
os.unlink(icon_file)
width, height, left, top, column, row = (float(n) for n in icon[:6])
owner = icon[6]

fb = os.open("/dev/fb0", os.O_RDWR)
# fb_var_screeninfo: the resolution, the depth and where each channel sits.
var = fcntl.ioctl(fb, 0x4600, bytes(160))  # FBIOGET_VSCREENINFO
xres, yres = struct.unpack_from("II", var)
bits, = struct.unpack_from("I", var, 24)
red, green, blue = (struct.unpack_from("I", var, offset)[0] for offset in (32, 44, 56))
if bits != 32 or (xres, yres) != (int(width), int(height)):
  sys.exit(f"show_finished_icon: a {xres}x{yres} {bits}-bit framebuffer is not the {int(width)}x{int(height)} console kmscon drew on")
with open("/sys/class/graphics/fb0/stride") as f:
  stride = int(f.read())

def edge(n):
  return math.floor(n + 0.5)

# The icon's squares as [x0, x1) x [y0, y1) rectangles of the console's pixels.
squares = [(edge(left + x * column), edge(left + (x + 1) * column), edge(top + y * row), edge(top + (y + 1) * row))
           for y, line in enumerate(mask) for x, filled in enumerate(line) if filled == "1"]

def picture(back, fore, line_length):
  image = bytearray(back * xres).ljust(line_length, b"\0") * yres
  for x0, x1, y0, y1 in squares:
    for y in range(y0, y1):
      start = y * line_length + x0 * len(fore)
      image[start:start + (x1 - x0) * len(fore)] = fore * (x1 - x0)
  return image

def pixel(rgb):
  value = rgb[0] << red | rgb[1] << green | rgb[2] << blue
  return struct.pack("<I", value | (0xFF << 24 if 24 not in (red, green, blue) else 0))

frame = bytes(picture(pixel(background), pixel(color), stride))
screen = mmap.mmap(fb, stride * yres)

# The top left square's middle, in the icon's colour or not.
probe = edge(top + row / 2) * stride + edge(left + column / 2) * 4
channels = struct.pack("<I", 0xFF << red | 0xFF << green | 0xFF << blue)
def shows_icon():
  return all(a & m == b & m for a, b, m in zip(screen[probe:probe + 4], pixel(color), channels))

# kmscon keeps the console in graphics mode until it lets go of it. Drawing on
# /dev/fb0 itself (--no-drm), it clears the screen first, so the icon goes
# back the moment it does; drawing through DRM, /dev/fb0 isn't on screen until
# kmscon has gone, and painting it early shows nothing.
console = os.open(tty, os.O_RDWR)
mode = bytearray(4)
while not os.path.exists(go):
  fcntl.ioctl(console, KDGETMODE, mode)
  if struct.unpack("i", mode)[0] == KD_TEXT:
    break
  if not shows_icon():
    screen[:] = frame
  time.sleep(0.002)
fcntl.ioctl(console, KDSETMODE, KD_GRAPHICS)
screen[:] = frame

# The same picture as a PNG, for the owner's first login.
rgb = picture(background, color, xres * 3)
rows = b"".join(b"\0" + rgb[y * xres * 3:(y + 1) * xres * 3] for y in range(yres))
def chunk(kind, body):
  return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body))
with open(icon_file + ".png", "wb") as f:
  f.write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", xres, yres, 8, 2, 0, 0, 0))
          + chunk(b"IDAT", zlib.compress(rows, 1)) + chunk(b"IEND", b""))
print(owner)
