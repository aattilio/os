echo "Restore Caps Lock in legacy personal keyboard options"

# #14939 changed the defaults, but a copied personal kb_options still wins.
# Only migrate the old default pair; a standalone Compose remap is intentional.
python3 "$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/helpers/1795477164-caps-lock.py"
