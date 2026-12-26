#!/bin/bash

set -euo pipefail

packages_path=${1:?Usage: local-iso-patch-pkgs.sh <omarchy-pkgs-checkout>}

python3 "$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/py/local-iso-patch-pkgs.py" "$packages_path"
