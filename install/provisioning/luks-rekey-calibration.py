import json, os, re, stat, sys
from pathlib import Path

path = Path(sys.argv[1])
fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
with os.fdopen(fd) as stream:
    st = os.fstat(stream.fileno())
    if not stat.S_ISREG(st.st_mode) or st.st_uid != os.geteuid() or st.st_mode & 0o022 or st.st_size > 4096:
        sys.exit(0)
    data = json.load(stream)
if not isinstance(data, dict):
    sys.exit(0)
if (type(data.get("schema")) is not int or data.get("schema") != 1
        or type(data.get("iter_time")) is not int or data.get("iter_time") != 2000
        or type(data.get("key_size")) is not int or data.get("key_size") != 512):
    sys.exit(0)
if data.get("cpus") != os.cpu_count():
    sys.exit(0)
iterations = data.get("iterations")
memory = data.get("memory")
parallel = data.get("parallel")
if (type(iterations) is not int or not 4 <= iterations <= 2**32 - 1
        or type(memory) is not int or memory != 1048576
        or type(parallel) is not int or not 1 <= parallel <= 4):
    sys.exit(0)
meminfo_path = "/proc/meminfo"
if os.environ.get("OMARCHY_MEMINFO_PATH") and (
    os.geteuid() != 0 or os.path.realpath(path) != "/var/lib/omarchy/provisioning/luks-calibration.json"
):
    meminfo_path = os.environ["OMARCHY_MEMINFO_PATH"]
meminfo = Path(meminfo_path).read_text()
mem_total = int(re.search(r"^MemTotal:\s+(\d+)", meminfo, re.M)[1])
mem_avail = int(re.search(r"^MemAvailable:\s+(\d+)", meminfo, re.M)[1])
if mem_total < 4 * 1024 * 1024 or memory + 256 * 1024 > mem_avail:
    sys.exit(0)
print(f"--pbkdf=argon2id\n--pbkdf-force-iterations={iterations}\n--pbkdf-memory={memory}\n--pbkdf-parallel={parallel}")
