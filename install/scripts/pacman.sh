# Pacman repository templates for the single downstream local source.
# Each platform has one pacman.conf and mirrorlist pair, copied into place
# whole at install finalization and refresh. Sourcing this file only defines
# functions; it never changes the system.

# The directory holding <platform>'s pacman-local.conf and mirrorlist-local.
omarchy_pacman_templates() {
  case ${1:-} in
    x86) echo "$OMARCHY_PATH/default/pacman" ;;
    aarch64 | aarch64-apple) echo "$OMARCHY_PATH/default/pacman/$1" ;;
    # Snapdragon, the N1x and the GB10 use Arch Linux ARM and Omarchy's aarch64
    # repository like any other ARM machine, so they share its templates.
    aarch64-qualcomm | aarch64-n1x | aarch64-gb10) echo "$OMARCHY_PATH/default/pacman/aarch64" ;;
    *)
      echo "Error: Unknown platform '${1:-}'." >&2
      return 1
      ;;
  esac
}

# Every downstream installation uses the same local source and package mirror.
omarchy_pacman_default() {
  case ${1:-} in
    x86 | aarch64 | aarch64-qualcomm | aarch64-n1x | aarch64-gb10 | aarch64-apple) echo local ;;
    *)
      echo "Error: Unknown platform '${1:-}'." >&2
      return 1
      ;;
  esac
}
