echo "Remove stale IgnorePkg entries for omarchy-dev and gnome-keyring from pacman.conf"

pacman_conf=/etc/pacman.conf
[[ -f $pacman_conf ]] || exit 0

# Drop the two tokens Omarchy no longer manages through IgnorePkg, keeping any
# other entries the user may have added. Remove the line entirely when empty.
if grep -q '^IgnorePkg' "$pacman_conf"; then
  tmp=$(mktemp)
  awk '
    /^IgnorePkg[[:space:]]*=/ {
      sub(/^IgnorePkg[[:space:]]*=[[:space:]]*/, "")
      n = split($0, tokens, /[[:space:]]+/)
      out = ""
      for (i = 1; i <= n; i++) {
        if (tokens[i] == "omarchy-dev" || tokens[i] == "gnome-keyring") continue
        out = (out == "" ? tokens[i] : out " " tokens[i])
      }
      if (out != "") print "IgnorePkg = " out
      next
    }
    { print }
  ' "$pacman_conf" > "$tmp"
  if ! cmp -s "$pacman_conf" "$tmp"; then
    sudo install -m 644 -o root -g root "$tmp" "$pacman_conf"
  fi
  rm -f "$tmp"
fi
