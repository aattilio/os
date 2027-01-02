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
menu_policy = json.loads((policy / "menu.json").read_text(encoding="utf-8"))
removed_prefixes = tuple(menu_policy["removePrefixes"])
removed_ids = set(menu_policy["removeIds"])
removed_menu_key = lambda key: key in removed_ids or key.startswith(removed_prefixes)
menu_exists = menu.exists()
if menu_exists:
    original = menu.read_text(encoding="utf-8")
    updated = original
    for old, new in menu_policy.get("rewrite", {}).items():
        updated = updated.replace(old, new)
    overrides = menu_policy.get("overrides", {})
    additions = menu_policy.get("add", {})
    out = []
    seen_additions = set()
    entry_re = re.compile(r'^(\s*)"([^"]+)":\s*(\{.*\}),?\s*$')
    for line in updated.splitlines(keepends=True):
        match = entry_re.match(line.rstrip("\n"))
        if match:
            mid = match.group(2)
            if removed_menu_key(mid) or mid in additions:
                continue
            if mid in overrides:
                entry = json.loads(match.group(3))
                entry.update(overrides[mid])
                out.append(f'  "{mid}": {json.dumps(entry, ensure_ascii=False, separators=(",", ":"))},\n')
                continue
        out.append(line)
    if additions:
        # Drop the closing brace of the menu object so local rows can be
        # appended before it, keeping the upstream menu as the base.
        close_index = next(i for i in range(len(out) - 1, -1, -1) if out[i].strip() == "}")
        added_lines = [
            f'  "{mid}": {json.dumps(entry, ensure_ascii=False, separators=(",", ":"))},\n'
            for mid, entry in additions.items() if mid not in seen_additions
        ]
        out[close_index:close_index] = added_lines
    # Keep the rewritten menu strict JSON when comments are stripped by
    # removing a trailing comma from the last entry before the closing brace.
    close_index = next(i for i in range(len(out) - 1, -1, -1) if out[i].strip() == "}")
    for i in range(close_index - 1, -1, -1):
        if out[i].strip():
            out[i] = re.sub(r",\s*$\n?", "\n", out[i])
            break
    updated = "".join(out)
    if updated != original:
        menu.write_text(updated, encoding="utf-8")

# The local menu no longer declares dock, channel, glass, or transparency
# strings; leaving them behind would fail the i18n orphan check after every
# sync. English is refreshed from the final menu definition, then every locale
# gets the local rows in English so no catalog key is left without a value.
english_menu = root / "default/i18n/en/menu.json"
if menu_exists and english_menu.exists():
    i18n = runpy.run_path(str(root / "default/python/i18n-sync.py"))
    expected, current = i18n["menu_catalog_stale"](root)
    if expected != current:
        i18n["write_json"](english_menu, expected, sort_keys=False)
    english = expected
    for catalog in sorted((root / "default/i18n").glob("*/menu.json")):
        if catalog == english_menu:
            continue
        data = json.loads(catalog.read_text(encoding="utf-8"))
        trimmed = {
            k: v for k, v in data.items()
            if k in english and not removed_menu_key(k)
        }
        for mid, entry in english.items():
            if mid not in trimmed:
                trimmed[mid] = entry
        if trimmed != data:
            catalog.write_text(
                json.dumps(trimmed, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
            )

# Every locale catalog carries a value for each English key. Upstream may add
# keys before its translation workflow reaches them, and fork-only runs never
# run that workflow; fall back to English so no key is left without a value.
english_shell = root / "default/i18n/en/shell.json"
if english_shell.exists():
    shell_data = json.loads(english_shell.read_text(encoding="utf-8"))
    trimmed_shell = {
        k: v for k, v in shell_data.items()
        if not k.startswith("dock.") and k != "imagePicker.moreThemes"
    }
    if trimmed_shell != shell_data:
        english_shell.write_text(
            json.dumps(trimmed_shell, indent=2, ensure_ascii=False) + "\n",
            encoding="utf-8",
        )
for kind in ("cli", "shell", "keybindings"):
    english_path = root / "default/i18n/en" / f"{kind}.json"
    if not english_path.exists():
        continue
    english = json.loads(english_path.read_text(encoding="utf-8"))
    for catalog in sorted((root / "default/i18n").glob(f"*/{kind}.json")):
        if catalog == english_path:
            continue
        data = json.loads(catalog.read_text(encoding="utf-8"))
        filled = {
            k: v for k, v in data.items()
            if k in english and not (kind == "shell" and (
                k.startswith("dock.") or k == "imagePicker.moreThemes"
            ))
        }
        for key, value in english.items():
            if key not in filled:
                filled[key] = value
        if filled != data:
            catalog.write_text(
                json.dumps(filled, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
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
            mid = unit.split(":", 1)[1].rsplit(".", 1)[0] if unit.startswith("menu:") else ""
            if mid and removed_menu_key(mid):
                del units[unit]
                changed = True
    if changed:
        manifest_path.write_text(
            json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )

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
