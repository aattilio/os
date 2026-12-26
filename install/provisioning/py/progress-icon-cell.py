import fcntl
import struct
import sys
import termios

with open(sys.argv[1], "r+b", buffering=0) as terminal:
  fd = terminal.fileno()
  rows, cols, width, height = struct.unpack(
    "HHHH", fcntl.ioctl(fd, termios.TIOCGWINSZ, bytes(8)))
  if rows and cols and width and height:
    print(round(width / cols), round(height / rows))
    sys.exit()
  try:
    # KD_FONT_OP_GET with no data pointer fills in only the size, but the
    # kernel refuses with ENOSPC a font larger than the width and height
    # passed in. A plain GET returns fonts up to 32 rows, and none here is
    # wider than 16, so 32 x 32 lets it answer.
    font = bytearray(struct.pack("@5IP", 1, 0, 32, 32, 0, 0))
    fcntl.ioctl(fd, 0x4B72, font)  # KDFONTOP / KD_FONT_OP_GET, no glyph data
    _, _, width, height, _ = struct.unpack_from("@5I", font)
    if width and height:
      print(width, height)
      sys.exit()
  except OSError:
    pass
  print(8, 16)  # Conventional console font when dimensions aren't available.
