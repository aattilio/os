# Resolves the upstream remote's default branch from the remote itself, so a
# branch rename upstream needs no change here. Source this file; it only
# defines a function.
omarchy_upstream_default_branch() {
  local remote=$1 repo=${2:-.} branch

  branch=$(git -C "$repo" ls-remote --symref "$remote" HEAD 2>/dev/null | awk '
    $1 == "ref:" && $3 == "HEAD" { sub("refs/heads/", "", $2); print $2; exit }
  ') || return 1
  [[ -n $branch ]] || return 1
  printf '%s\n' "$branch"
}
