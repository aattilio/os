echo "Unlock encrypted drives with the keyfiles udiskie was configured to use"

# udiskie read the first of these that exists.
config=""
for candidate in "${XDG_CONFIG_HOME:-$HOME/.config}"/udiskie/config.{yml,json}; do
  if [[ -f $candidate ]]; then
    config=$candidate
    break
  fi
done

[[ -n $config ]] && grep -qE '^[^#]*keyfile' "$config" || exit 0

# The system Python, since mise may put its own first on PATH without system packages.
migration_dir=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
if [[ $config == *.yml ]] && ! /usr/bin/python3 -I "$migration_dir/../default/helpers/python-has-module.py" yaml 2>/dev/null; then
  omarchy-pkg-add python-yaml
fi

# omarchy-drive-unlock finds a keyfile by the LUKS UUID alone, so only a drive
# named by exactly one UUID translates. Anything less certain is named, not guessed.
/usr/bin/python3 -I "$migration_dir/helpers/1795799308-drive-keys.py" "$config" "$HOME/.config/omarchy/drive-keys"
