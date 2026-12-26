#!/bin/bash

set -euo pipefail

builder_path=${1:?Usage: local-iso-patch-builder.sh <build-iso.sh>}

python3 "$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/py/local-iso-patch-builder.py" "$builder_path"
