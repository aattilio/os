#!/bin/bash

set -euo pipefail

if (( $# != 2 )) || [[ -z ${GITHUB_REPOSITORY:-} || ! ${GITHUB_RUN_NUMBER:-} =~ ^[0-9]+$ || ! ${GITHUB_RUN_ID:-} =~ ^[0-9]+$ ]]; then
  echo "Usage: local-iso-publish-release.sh <source-checkout> <assets-directory>" >&2
  exit 2
fi

source_dir=$1
assets_dir=$2
tag="local-iso-$GITHUB_RUN_NUMBER"
tested_commit=$(git -C "$source_dir" rev-parse --verify HEAD)

if gh release create "$tag" "$assets_dir"/* \
  --repo "$GITHUB_REPOSITORY" \
  --target "$tested_commit" \
  --title "Omarchy local ISO $GITHUB_RUN_NUMBER" \
  --notes "Tested local ISO from source commit $tested_commit. Download and assemble it with the Bash or PowerShell script included in this release." \
  --latest; then
  exit 0
fi

echo "Error: publishing the tested ISO failed." >&2
if ! GIT_TERMINAL_PROMPT=0 git -C "$source_dir" fetch --quiet --no-tags --depth=1 origin refs/heads/local; then
  echo "Error: cannot check whether local workflows changed during the build." >&2
  exit 1
fi

diff_status=0
git -C "$source_dir" diff --quiet "$tested_commit" FETCH_HEAD -- .github/workflows || diff_status=$?
if (( diff_status == 1 )); then
  if ! runs=$(gh run list --workflow local-release-iso.yml --repo "$GITHUB_REPOSITORY" \
    --branch local --limit 100 --json databaseId,status) ||
    ! queued=$(jq -r --argjson current "$GITHUB_RUN_ID" \
      'if type != "array" then error("invalid workflow runs") else
        any(.[]; .databaseId != $current and
          (.status == "queued" or .status == "pending" or .status == "waiting" or .status == "requested"))
       end' <<<"$runs"); then
    echo "Error: cannot check for a queued replacement ISO build." >&2
    exit 1
  fi
  if [[ $queued == "true" ]]; then
    echo "Local workflows changed during the build; a replacement ISO build is already queued." >&2
  elif [[ $queued == "false" ]]; then
    echo "Local workflows changed during the build; requesting a fresh ISO build." >&2
    if ! gh workflow run local-release-iso.yml --repo "$GITHUB_REPOSITORY" --ref local; then
      echo "Error: cannot request the replacement ISO build." >&2
    fi
  else
    echo "Error: invalid queued ISO build response." >&2
  fi
elif (( diff_status != 0 )); then
  echo "Error: cannot compare local workflows with the tested revision." >&2
fi
exit 1
