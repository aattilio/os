echo "Install and select the Omarchy icon theme for existing users"

omarchy-pkg-drop papirus-icon-theme
icon_theme_index="${XDG_DATA_HOME:-$HOME/.local/share}/icons/Omarchy/index.theme"
if [[ ! -e $icon_theme_index ]]; then
  install -Dm644 "$OMARCHY_PATH/config/icons/Omarchy/index.theme" "$icon_theme_index"
fi
omarchy-theme-set-gtk
omarchy-theme-set-qt
