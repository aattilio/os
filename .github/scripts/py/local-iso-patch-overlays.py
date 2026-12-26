from pathlib import Path
import sys

root = Path(sys.argv[1])


def replace_once(text, old, new, description):
    if new in text:
        return text
    if old in text:
        if text.count(old) != 1:
            raise SystemExit(f"Multiple {description} anchors; update the local overlay")
        return text.replace(old, new, 1)
    raise SystemExit(f"Missing {description} anchor; update the local overlay")


builder = root / "builder/build-iso.sh"
source = builder.read_text()
source = replace_once(
    source,
    '    *) echo "ERROR: OMARCHY_LOCAL_PACKAGES names $local_package_name, which this build does not install" >&2; exit 1 ;;',
    "\n".join([
        "    *)",
        "      [[ -d /omarchy-pkgs/pkgbuilds/$local_package_name ]] || {",
        '        echo "ERROR: local package recipe not found: $local_package_name" >&2',
        "        exit 1",
        "      }",
        "      ;;",
    ]),
    "local package validation",
)
source = replace_once(
    source,
    'bash /builder/build-omarchy-packages.sh "$offline_mirror_dir"',
    'bash /builder/build-omarchy-packages.sh "$offline_mirror_dir" "$online_pacman_conf"',
    "package builder invocation",
)
iso_source = source

package_builder = root / "builder/build-omarchy-packages.sh"
source = package_builder.read_text()
source = replace_once(
    source,
    'offline_mirror_dir="$1"\nif [[ -z $offline_mirror_dir ]]; then\n'
    '  echo "Usage: build-omarchy-packages.sh <offline-mirror-dir>" >&2\n'
    '  exit 1\nfi\n',
    'offline_mirror_dir="${1:-}"\nonline_pacman_conf="${2:-}"\n'
    'if [[ -z $offline_mirror_dir || -z $online_pacman_conf ]]; then\n'
    '  echo "Usage: build-omarchy-packages.sh <offline-mirror-dir> <online-pacman-conf>" >&2\n'
    '  exit 1\nfi\n'
    'if [[ ! -f $online_pacman_conf ]]; then\n'
    '  echo "ERROR: online pacman config not found: $online_pacman_conf" >&2\n'
    '  exit 1\nfi\n',
    "package builder arguments",
)
source = replace_once(
    source,
    "pacman -Sy --noconfirm",
    'pacman --config "$online_pacman_conf" -Sy --noconfirm',
    "package repository refresh",
)
helper = """install_build_dependencies() {
  local pkg_work="$1" srcinfo arch="${OMARCHY_ARCH:-x86_64}"
  local -a package_build_dependencies=()
  if ! srcinfo=$(su builder -c "cd '$pkg_work' && makepkg --printsrcinfo"); then
    echo "ERROR: cannot read build dependencies for $pkg_work" >&2
    return 1
  fi
  mapfile -t package_build_dependencies < <(
    printf '%s\\n' "$srcinfo" |
      awk -F ' = ' -v arch="$arch" '{
        sub(/^[[:space:]]+/, "", $1)
        if ($1 == "depends" || $1 == "makedepends" || $1 == "checkdepends" ||
            $1 == "depends_" arch || $1 == "makedepends_" arch || $1 == "checkdepends_" arch)
          print $2
      }' |
      sort -u
  )
  if (( ${#package_build_dependencies[@]} > 0 )); then
    pacman --config "$online_pacman_conf" -S --needed --noconfirm "${package_build_dependencies[@]}"
  fi
}
"""
if helper not in source:
    if "install_build_dependencies() {" in source:
        raise SystemExit("Package dependency installer changed; update the local overlay")
    anchor = 'if [[ ! -d /omarchy-source ]]; then\n'
    if source.count(anchor) != 1:
        raise SystemExit("Package builder preflight changed; update the local overlay")
    source = source.replace(anchor, helper + "\n" + anchor, 1)
repository_helper = """register_local_builds() {
  local package_file
  local -a archives=()
  shopt -s nullglob
  for package_file in "$work_dir"/*.pkg.tar.*; do
    [[ $package_file == *.sig ]] || archives+=("$package_file")
  done
  shopt -u nullglob
  if (( ${#archives[@]} == 0 )); then
    echo "ERROR: makepkg produced no package archives in $work_dir" >&2
    return 1
  fi
  repo-add "$work_dir/omarchy-local-build.db.tar.gz" "${archives[@]}"
  pacman --config "$local_pacman_conf" -Sy --noconfirm
  online_pacman_conf="$local_pacman_conf"
}
"""
if repository_helper not in source:
    if "register_local_builds() {" in source:
        raise SystemExit("Local build repository changed; update the local overlay")
    anchor = 'if [[ ! -d /omarchy-source ]]; then\n'
    if source.count(anchor) != 1:
        raise SystemExit("Package builder preflight changed; update the local overlay")
    source = source.replace(anchor, repository_helper + "\n" + anchor, 1)
source = replace_once(
    source,
    'pacman --config "$online_pacman_conf" -Sy --noconfirm\n',
    'pacman --config "$online_pacman_conf" -Sy --noconfirm\n'
    'local_pacman_conf="$work_dir/local-pacman.conf"\n'
    '{\n'
    "  printf '[omarchy-local-build]\\nSigLevel = Optional DatabaseOptional\\nServer = file://%s\\n\\n' \"$work_dir\"\n"
    '  cat "$online_pacman_conf"\n'
    '} >"$local_pacman_conf"\n',
    "local build repository configuration",
)
source = replace_once(
    source,
    '  cp -a "/omarchy-pkgs/pkgbuilds/$pkg" "$pkg_work"\n'
    '  chown -R builder:builder "$pkg_work"\n',
    '  cp -a "/omarchy-pkgs/pkgbuilds/$pkg" "$pkg_work"\n'
    '  chown -R builder:builder "$pkg_work"\n\n'
    '  install_build_dependencies "$pkg_work"\n',
    "package dependency installation",
)
source = replace_once(
    source,
    '    makepkg --noconfirm --skippgpcheck --skipchecksums --nodeps -f\n  "\n',
    '    makepkg --noconfirm --skippgpcheck --skipchecksums --nodeps -f\n  "\n'
    '  register_local_builds\n',
    "local build repository registration",
)
builder.write_text(iso_source)
package_builder.write_text(source)
