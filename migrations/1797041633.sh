echo "Install the Capitaine cursor theme"

# The base package list seeds capitaine-cursors on fresh installs. Without it
# here, an existing install selects a cursor theme that is not installed.
# AUR forks such as capitaine-cursors-sainnhe-git already provide it, so do not
# force the base package (and its conflict) onto those installs. Never block later
# migrations if the package cannot be installed.
if ! pacman -Qq 2>/dev/null | grep -q '^capitaine-cursors'; then
  omarchy-pkg-add capitaine-cursors || true
fi
