import struct, sys
data = open(sys.argv[1], "rb").read()
if len(data) >= 12 and data[:8] == b"\x00\xff\xff\xff\xff\xff\xff\x00":
    mfg_raw = struct.unpack(">H", data[8:10])[0]
    mfg = "".join(chr(((mfg_raw >> s) & 0x1f) + 64) for s in (10, 5, 0))
    prod = struct.unpack("<H", data[10:12])[0]
    print(f"{mfg}{prod:04X}")
