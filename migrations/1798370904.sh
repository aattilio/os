#!/bin/bash
# Enable motion wallpapers to animate everything by default
# Copy default owe config if it doesn't exist in user config
if [[ ! -f "$HOME/.config/owe/config.toml" ]]; then
  mkdir -p "$HOME/.config/owe"
  cp "$OMARCHY_PATH/config/owe/config.toml" "$HOME/.config/owe/config.toml"
fi

# Enable always-animate for the owe daemon
if command -v omarchy-theme-bg-animate &>/dev/null; then
  omarchy-theme-bg-animate on
fi