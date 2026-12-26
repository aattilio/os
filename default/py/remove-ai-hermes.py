import os
import re
import signal
import sys
import time
from pathlib import Path

mode, home = sys.argv[1], Path(sys.argv[2])
roots = [str((home / relative).resolve()) for relative in ('.hermes', '.config/Hermes')]
roots.append('/opt/hermes-desktop')
runtime = [str((home / relative).resolve()) for relative in ('.hermes/hermes-agent', '.hermes/installs', '.hermes/tools', '.hermes/node', '.hermes/bin')]
runtime.append('/opt/hermes-desktop')

def under(target, directories):
    target = target.removesuffix(' (deleted)')
    return any(target == directory or target.startswith(directory + '/') for directory in directories)

def processes():
    found = []
    for process in Path('/proc').iterdir():
        if not process.name.isdigit() or int(process.name) == os.getpid():
            continue
        try:
            if process.stat().st_uid != os.getuid():
                continue
            argv = [os.fsdecode(arg) for arg in (process / 'cmdline').read_bytes().split(b'\0')]
            program = []
            try:
                program.append(os.readlink(process / 'exe'))
            except OSError:
                pass
            touched = list(program)
            try:
                touched.append(os.readlink(process / 'cwd'))
            except OSError:
                pass
            try:
                for entry in (process / 'fd').iterdir():
                    try:
                        touched.append(os.readlink(entry))
                    except OSError:
                        pass
            except PermissionError:
                pass
            started_as = argv[:1]
            interpreter = bool(started_as) and re.fullmatch(r'(python[0-9.]*|node|bash|sh)', os.path.basename(started_as[0]))
            if interpreter:
                started_as = argv[:2]
            # Hermes's own package, run as a module from an activated venv.
            ours = any(under(target, runtime) for target in started_as + program) or \
                (bool(interpreter) and argv[1:3] and argv[1] == '-m' and argv[2].startswith('hermes_cli'))
            if ours or any(under(target, roots) for target in touched):
                try:
                    name = (process / 'comm').read_text().strip()
                except OSError:
                    name = '?'
                found.append((int(process.name), ours, name))
        except (FileNotFoundError, ProcessLookupError, PermissionError):
            continue
    return found

def named(entries):
    return ', '.join(f'{pid} {name}' for pid, ours, name in entries)

def refuse(entries):
    print('Something other than Hermes still has its files open (PIDs: ' + named(entries)
          + '). Close it, then run the removal again.', file=sys.stderr)
    sys.exit(1)

strangers = [entry for entry in processes() if not entry[1]]
if strangers:
    refuse(strangers)
if mode == 'check':
    sys.exit(0)

mine = [entry for entry in processes() if entry[1]]
if mine:
    print('Stopping Hermes (PIDs: ' + named(mine) + ')...')
    for signum, patience in ((signal.SIGTERM, 10), (signal.SIGKILL, 3)):
        for pid, ours, name in mine:
            try:
                os.kill(pid, signum)
            except ProcessLookupError:
                pass
        deadline = time.monotonic() + patience
        while mine and time.monotonic() < deadline:
            time.sleep(0.2)
            mine = [entry for entry in processes() if entry[1]]
        if not mine:
            break
    if mine:
        print('Hermes did not stop (PIDs: ' + named(mine) + '). Close it, then run the removal again.', file=sys.stderr)
        sys.exit(1)
left = processes()
if left:
    refuse(left)
