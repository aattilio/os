#!/bin/bash

image_dirs=${1:-}
cache_dir=${XDG_CACHE_HOME:-$HOME/.cache}/omarchy/image-selector
index_file="$cache_dir/index.tsv"
pending_video_file=$(mktemp)
resolved_file=$(mktemp)

mkdir -p "$cache_dir"
trap 'rm -f "$pending_video_file" "$resolved_file"' EXIT

generate_video_thumbnail() {
  local image="$1"
  local thumbnail="$2"
  local lock="$thumbnail.lock"
  local lock_fd
  local tmp="$thumbnail.$$.jpg"

  if [[ -d $lock ]] && (( $(date +%s) - $(stat -c '%Y' "$lock" 2>/dev/null || date +%s) > 120 )); then
    rmdir "$lock" 2>/dev/null
  fi

  exec {lock_fd}>"$lock" || return
  flock -w 30 "$lock_fd" || return
  rm -f "$thumbnail".*.jpg

  [[ -f $thumbnail ]] && return

  if timeout -k 5 10 ffmpegthumbnailer -i "$image" -o "$tmp" -s 1536 -q 8 {lock_fd}>&-; then
    mv -f "$tmp" "$thumbnail"
  else
    status=$?
    rm -f "$tmp" "$thumbnail"
    # Remember a rejected video so it costs nothing on the next scan; the key
    # covers size and mtime, so a repaired file starts clean. A timeout is
    # left to retry: the machine may only have been busy.
    (( status == 124 || status == 137 )) || : >"$thumbnail.failed"
    return 1
  fi
}

drain_pending_video_thumbnails() {
  local video_jobs

  [[ -s $pending_video_file ]] || return 0

  video_jobs=$(( $(nproc) / 4 ))
  (( video_jobs > 0 )) || video_jobs=1
  export -f generate_video_thumbnail
  xargs -a "$pending_video_file" -0 -n 2 -P "$video_jobs" \
    bash -c 'generate_video_thumbnail "$1" "$2"' _ >/dev/null 2>&1 || true
}

# Resolve signatures, index lookups, and thumbnail hashes in one pass instead
# of forking stat/awk/md5sum per file, and only compute legacy content hashes
# when cache_dir actually holds unmatched .jpg thumbnails.
{
  while IFS= read -r dir; do
    [[ -n $dir && -d $dir ]] || continue
    find -L "$dir" -maxdepth 1 -type f \
      \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.gif' -o -iname '*.bmp' -o -iname '*.webp' \
         -o -iname '*.mp4' -o -iname '*.m4v' -o -iname '*.mov' -o -iname '*.webm' -o -iname '*.mkv' -o -iname '*.avi' \) \
      -print0 2>/dev/null
  done <<<"$image_dirs" | sort -z
} | python3 "$OMARCHY_PATH/default/py/image-picker-index.py" "$cache_dir" "$index_file" "$pending_video_file" "$resolved_file"

if [[ -s $pending_video_file ]]; then
  drain_pending_video_thumbnails
  while IFS= read -r -d '' image && IFS= read -r -d '' is_video && IFS= read -r -d '' thumbnail; do
    if [[ $is_video == "0" || -f $thumbnail ]]; then
      printf '%s\t%s\n' "$image" "$thumbnail"
    fi
  done <"$resolved_file"
fi
