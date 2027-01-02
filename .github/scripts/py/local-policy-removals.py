from pathlib import Path, PurePosixPath
import glob
import json
import re
import runpy
import shutil
import sys

root = Path(sys.argv[1])
policy = root / ".github/local-policy"
extra_policy = Path(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[2] else None


def entries(name):
    result = []
    manifests = [policy / name]
    if extra_policy is not None:
        manifests.append(extra_policy / name)
    for manifest in manifests:
        if not manifest.exists():
            continue
        for raw in manifest.read_text(encoding="utf-8").splitlines():
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            path = PurePosixPath(line)
            if path.is_absolute() or ".." in path.parts:
                raise SystemExit(f"Unsafe path in {manifest}: {line}")
            result.append(line)
    return result


def targets_for(line):
    if glob.has_magic(line):
        return list(root.glob(line))
    return [root / line]


def remove_target(target):
    if target.is_symlink() or target.is_file():
        target.unlink()
    elif target.is_dir():
        shutil.rmtree(target)


# 1. Keep every locally removed path absent, including whole directory trees.
for line in entries("removed-paths"):
    for target in targets_for(line):
        remove_target(target)

# Dock toggles use a prefix rather than one fixed filename.
for toggle in (root / "default/hypr/toggles").glob("dock-*.lua"):
    toggle.unlink()

menu = root / "default/omarchy/omarchy-menu.jsonc"
if menu.exists():
    lines = menu.read_text(encoding="utf-8").splitlines(keepends=True)
    # The downstream has no release-channel rows at all, rather than hidden
    # rows that would still leave channel commands and translations behind.
    lines = [
        line for line in lines
        if not re.match(r'\s*"update\.channel(?:\.[^"]+)?"\s*:', line)
    ]
    updated = "".join(lines)
    if updated != menu.read_text(encoding="utf-8"):
        menu.write_text(updated, encoding="utf-8")

# The local menu no longer declares dock or channel strings; leaving them
# behind would fail the i18n orphan check after every sync.
for catalog in sorted((root / "default/i18n").glob("*/menu.json")):
    data = json.loads(catalog.read_text(encoding="utf-8"))
    trimmed = {
        k: v for k, v in data.items()
        if not k.startswith("appearance.dock") and not k.startswith("update.channel") and
        not k.startswith("update.config.dock")
    }
    if trimmed != data:
        catalog.write_text(
            json.dumps(trimmed, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )

# Prune the corresponding manifest units too, so a later translation sync does
# not resurrect deleted channel or dock rows as pending work.
manifest_path = root / "default/i18n/translation-manifest.json"
if manifest_path.exists():
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    changed = False
    for units in manifest.values():
        if not isinstance(units, dict):
            continue
        for unit in list(units):
            if unit.startswith("menu:update.channel") or unit.startswith("menu:update.config.dock"):
                del units[unit]
                changed = True
    if changed:
        manifest_path.write_text(
            json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )

# A local-wins menu merge and an upstream catalog merge can select different
# labels. Refresh the English source from the merged menu before publishing.
english_menu = root / "default/i18n/en/menu.json"
if menu.exists() and english_menu.exists():
    i18n = runpy.run_path(str(root / "default/python/i18n-sync.py"))
    expected, current = i18n["menu_catalog_stale"](root)
    if expected != current:
        i18n["write_json"](english_menu, expected, sort_keys=False)

# 2. Keep every locally removed package out of every platform package list.
blocked = set(entries("removed-packages"))
for manifest in sorted((root / "install").rglob("*.packages")):
    lines = manifest.read_text(encoding="utf-8").splitlines()
    filtered = [line for line in lines if line.strip() not in blocked]
    if filtered != lines:
        manifest.write_text("\n".join(filtered) + "\n", encoding="utf-8")

# Verify the invariants before a caller is allowed to publish the branch.
for line in entries("removed-paths"):
    for target in targets_for(line):
        if target.exists() or target.is_symlink():
            raise SystemExit(f"Removed path is still present: {line}")
if any((root / "default/hypr/toggles").glob("dock-*.lua")):
    raise SystemExit("A dock toggle is still present")
for manifest in sorted((root / "install").rglob("*.packages")):
    remaining = blocked.intersection(
        line.strip() for line in manifest.read_text(encoding="utf-8").splitlines()
    )
    if remaining:
        raise SystemExit(f"Removed packages remain in {manifest}: {sorted(remaining)}")

# Guard against upstream renames of removed features. An exact path in
# removed-paths cannot catch a rename: upstream deletes the old path and adds
# a new one, and the new path survives the policy pass. Fail closed when a
# file or directory name contains a removed-feature stem, so the manifest is
# updated deliberately instead of silently letting the feature return. Only
# distinctive stems are guarded; ambiguous ones stay out of this list.
removed_feature_stems = {"dock", "channel"}
rename_guard_allowlist = {
    "manual/images/navigation-dock.webp",
    "manual/images/navigation-dock-windows.webp",
}
for candidate in sorted(root.rglob("*")):
    rel = candidate.relative_to(root).as_posix()
    if rel.startswith(".git/") or rel.startswith("node_modules/"):
        continue
    if rel in rename_guard_allowlist:
        continue
    tokens = set(re.split(r"[-_.]", candidate.name.lower()))
    hit = removed_feature_stems & tokens
    if hit:
        raise SystemExit(
            f"Removed feature stem {sorted(hit)} reappeared in {rel}; "
            "add it to removed-paths or the rename-guard allowlist"
        )
