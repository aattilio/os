#!/bin/bash

set -euo pipefail

# omarchy-theme-install feeds a pasted URL to git and a name derived from it to
# rm, and omarchy-theme-remove feeds its argument to rm. Both are exercised here
# with git and the themes directory stubbed, so a guard that stopped working
# shows up as a clone or a removal that should never have been reached.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/git" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_GIT_CALLS"
[[ ${OMARCHY_TEST_GIT_FAIL:-0} != 1 ]] || exit 1
if [[ $1 == "clone" ]]; then
  mkdir -p "${*: -1}"
  printf 'replacement\n' >"${*: -1}/replacement.toml"
fi
exit 0
SH

cat >"$mock_bin/gum" <<'SH'
#!/bin/bash
exit 1
SH

for command in omarchy-theme-set omarchy-notification-send omarchy-menu-select; do
  printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"$OMARCHY_TEST_THEME_CALLS"\n[[ ${OMARCHY_TEST_THEME_FAIL:-0} != 1 ]] || exit 1\nexit 0\n' >"$mock_bin/$command"
done

chmod +x "$mock_bin"/*

git_calls="$test_tmp/git-calls"
theme_calls="$test_tmp/theme-calls"

install_theme() {
  : >"$git_calls"
  : >"$theme_calls"

  HOME="$test_tmp/home" PATH="${2-$mock_bin:$ROOT/bin:$PATH}" \
    OMARCHY_TEST_GIT_CALLS="$git_calls" OMARCHY_TEST_THEME_CALLS="$theme_calls" \
    OMARCHY_TEST_GIT_FAIL="${OMARCHY_TEST_GIT_FAIL:-0}" \
    OMARCHY_TEST_THEME_FAIL="${OMARCHY_TEST_THEME_FAIL:-0}" \
    bash "$ROOT/bin/omarchy-theme-install" "$1" >"$test_tmp/out" 2>&1 || return $?
}

mkdir -p "$test_tmp/home/.config/omarchy/themes"

# A URL git would read as an option or as a remote helper to run.
for url in "-x" "--upload-pack=touch /tmp/pwned" "ext::sh -c id" "fd::0,1"; do
  if install_theme "$url"; then
    fail "omarchy-theme-install refuses the URL '$url'"
  fi

  [[ ! -s $git_calls ]] || fail "omarchy-theme-install refuses '$url' before running git" "$(cat "$git_calls")"
done

pass "a URL that names a git option or a transport helper never reaches git"

# git resolves git-remote-<scheme> for any scheme it does not implement itself,
# so the `://` spelling of a helper has to be refused as well as the `::` one.
for url in "ext://sh -c id" "fd://17" "gcrypt://example.com/x"; do
  if install_theme "$url"; then
    fail "omarchy-theme-install refuses the URL '$url'"
  fi

  [[ ! -s $git_calls ]] || fail "omarchy-theme-install refuses '$url' before running git" "$(cat "$git_calls")"
done

pass "a URL naming a transport git does not implement never reaches git"

# The checker is a separate command, so its absence has to refuse the URL rather
# than wave it through to git. Installed machines carry the packaged checker in
# /usr/bin, so absence is simulated by shadowing it with a stub that reports
# command-not-found instead of thinning the PATH.
missing_checker_bin="$test_tmp/missing-checker-bin"
mkdir -p "$missing_checker_bin"
printf '#!/bin/bash\nexit 127\n' >"$missing_checker_bin/omarchy-git-url-check"
chmod +x "$missing_checker_bin/omarchy-git-url-check"

if install_theme "https://github.com/example/omarchy-cool-theme.git" "$missing_checker_bin:$mock_bin:$ROOT/bin:$PATH"; then
  fail "omarchy-theme-install refuses a URL it cannot check"
fi

[[ ! -s $git_calls ]] ||
  fail "omarchy-theme-install refuses an unchecked URL before running git" "$(cat "$git_calls")"

pass "a missing url checker refuses the URL instead of cloning it"

# A URL whose derived name would escape the themes directory.
for url in "https://example.com/..git" "https://example.com/.git"; do
  if install_theme "$url"; then
    fail "omarchy-theme-install refuses the derived name from '$url'"
  fi

  [[ ! -s $git_calls ]] || fail "omarchy-theme-install refuses '$url' before running git" "$(cat "$git_calls")"
done

pass "a URL whose name would climb out of the themes directory never reaches git"

# The derived name outlives the clone: it is the theme's directory name, and
# Appearance > Unlock builds a command line out of the name the picker returned. A
# repo whose name carries shell syntax would hand that picker its own command,
# so the name is refused here rather than quoted at each place it lands.
for url in \
  "https://example.com/omarchy-a';id;'b-theme.git" \
  'https://example.com/a$(id).git' \
  'https://example.com/a`id`.git' \
  "https://example.com/a b.git" \
  "https://example.com/-a.git"; do
  if install_theme "$url"; then
    fail "omarchy-theme-install refuses the derived name from '$url'"
  fi

  [[ ! -s $git_calls ]] || fail "omarchy-theme-install refuses '$url' before running git" "$(cat "$git_calls")"
done

pass "a URL whose name would be shell syntax never reaches git"

# And the check is an allowlist, so the punctuation a real theme name uses has
# to keep working.
install_theme "https://github.com/example/omarchy-tokyo_night.2-theme.git" ||
  fail "omarchy-theme-install accepts the punctuation a theme name uses"
grep -Fq "/themes/.tokyo_night.2." "$git_calls" ||
  fail "omarchy-theme-install derives a name carrying an underscore and a dot" "$(cat "$git_calls")"

pass "a theme name may still hold an underscore, a dot, and a dash"

# A plus is neither path-climb nor shell syntax, and a leading underscore is
# neither the `..` climb nor the dash that reads as an option, so the allowlist
# keeps both rather than stranding a repo that names itself with them.
install_theme "https://github.com/example/omarchy-c++-theme.git" ||
  fail "omarchy-theme-install accepts a name holding a plus"
grep -Fq "/themes/.c++." "$git_calls" ||
  fail "omarchy-theme-install derives a name carrying a plus" "$(cat "$git_calls")"

install_theme "https://github.com/example/_private.git" ||
  fail "omarchy-theme-install accepts a name starting with an underscore"
grep -Fq "/themes/._private." "$git_calls" ||
  fail "omarchy-theme-install derives a name starting with an underscore" "$(cat "$git_calls")"

pass "a plus and a leading underscore are still usable theme names"

# git reads a colon before any slash as the scp-style separator, so the path
# after it does not have to hold one. Without that reading, the whole URL becomes
# the theme name and the allowlist above refuses a repo that clones fine.
install_theme "git@example.com:omarchy-blue-theme.git" ||
  fail "omarchy-theme-install accepts a home-relative scp-style URL"
grep -Fq "/themes/.blue." "$git_calls" ||
  fail "omarchy-theme-install names the theme after the repo, not the whole URL" "$(cat "$git_calls")"

# A colon that is part of a local path, not an scp separator, keeps its prefix.
install_theme "/srv/git:mirrors/omarchy-blue-theme.git" ||
  fail "omarchy-theme-install accepts a local path holding a colon"
grep -Fq "/themes/.blue." "$git_calls" ||
  fail "omarchy-theme-install reads a colon after a slash as part of the path" "$(cat "$git_calls")"

pass "an scp-style URL with no slash after the colon still names the theme"

# The allowlist is a bracket range, and a range follows the locale's collation
# rather than ASCII: under en_US.UTF-8 an unpinned `[a-z]` takes in `é`, so the
# same URL would install on one desktop and be refused on the next.
if locale -a 2>/dev/null | grep -qix 'en_US.utf-\?8'; then
  for locale_name in C en_US.UTF-8; do
    if LC_ALL=$locale_name install_theme "https://github.com/example/omarchy-café-theme.git"; then
      fail "omarchy-theme-install refuses a non-ASCII theme name under LC_ALL=$locale_name" "$(cat "$git_calls")"
    fi

    [[ ! -s $git_calls ]] ||
      fail "omarchy-theme-install refuses a non-ASCII name before running git" "$(cat "$git_calls")"
  done

  pass "the accepted set does not move with the desktop's locale"
else
  skip "no en_US.UTF-8 locale; skipping the locale-pinning check"
fi

# basename reads a leading dash as an option once the scp-style prefix is gone.
install_theme "host:-s/foo.git" || fail "omarchy-theme-install accepts a normal scp-style URL"
grep -Fq -- "-- host:-s/foo.git" "$git_calls" || fail "omarchy-theme-install passes the URL after --" "$(cat "$git_calls")"
grep -Fq "/themes/.foo." "$git_calls" || fail "omarchy-theme-install derives 'foo', not '.git'" "$(cat "$git_calls")"

pass "a dash inside the path does not become a basename option"

# And the ordinary case still works.
install_theme "https://github.com/example/omarchy-cool-theme.git" || fail "omarchy-theme-install clones a normal URL"
grep -Fq "/themes/.cool." "$git_calls" || fail "omarchy-theme-install derives the theme name" "$(cat "$git_calls")"
grep -Fxq "cool" "$theme_calls" || fail "omarchy-theme-install applies the theme it installed" "$(cat "$theme_calls")"

pass "an ordinary theme URL still clones and applies"

# A failed replacement clone must not delete an installed theme or its local
# edits before a usable replacement has been fetched.
existing_theme="$test_tmp/home/.config/omarchy/themes/cool"
rm -rf -- "$existing_theme"
mkdir -p "$existing_theme"
printf 'user customization\n' >"$existing_theme/user.toml"
if OMARCHY_TEST_GIT_FAIL=1 install_theme "https://github.com/example/omarchy-cool-theme.git"; then
  fail "omarchy-theme-install reports a failed replacement clone"
fi
[[ -f $existing_theme/user.toml ]] || fail "a failed replacement clone preserves the installed theme and user edits"
[[ -z $(find "$test_tmp/home/.config/omarchy/themes" -maxdepth 1 -type d \( -name '.cool.*' -o -name '.cool.backup.*' \) -print -quit) ]] ||
  fail "a failed replacement clone leaves no staging or backup directories"
pass "a failed replacement clone preserves the installed theme and user edits"

if OMARCHY_TEST_THEME_FAIL=1 install_theme "https://github.com/example/omarchy-cool-theme.git"; then
  fail "omarchy-theme-install reports a failed theme application"
fi
[[ -f $existing_theme/user.toml ]] || fail "a failed theme application restores the previous theme and user edits"
[[ ! -e $test_tmp/home/.config/omarchy/themes/cool/replacement.toml ]] ||
  fail "a failed theme application removes the incomplete replacement"
[[ -z $(find "$test_tmp/home/.config/omarchy/themes" -maxdepth 1 -type d \( -name '.cool.*' -o -name '.cool.backup.*' \) -print -quit) ]] ||
  fail "a failed theme application leaves no staging or backup directories"
pass "a failed theme application restores the previous theme and user edits"

# omarchy-theme-remove joins its argument into the path it deletes.
remove_theme() {
  : >"$theme_calls"

  HOME="$test_tmp/home" OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" OMARCHY_TEST_THEME_CALLS="$theme_calls" \
    bash "$ROOT/bin/omarchy-theme-remove" "$@" >"$test_tmp/out" 2>&1 || return $?
}

canary="$test_tmp/home/.config/omarchy/canary"
printf 'still here\n' >"$canary"

for name in ".." "." "../../evil" ".git"; do
  if remove_theme "$name"; then
    fail "omarchy-theme-remove refuses the theme name '$name'"
  fi

  [[ -f $canary ]] || fail "omarchy-theme-remove refuses '$name' before removing anything"
done

pass "a theme name cannot climb out of the themes directory on the way to rm"

# The name omarchy-theme-list shows finds the folder, and the exact folder name the menu passes still does.
mkdir -p "$test_tmp/home/.config/omarchy/themes/my-theme" "$test_tmp/home/.config/omarchy/themes/Walk Handmade Theme"
remove_theme "My Theme" || fail "omarchy-theme-remove removes my-theme by its listed name" "$(cat "$test_tmp/out")"
remove_theme "Walk Handmade Theme" || fail "omarchy-theme-remove removes a folder by its exact name" "$(cat "$test_tmp/out")"
[[ ! -e $test_tmp/home/.config/omarchy/themes/my-theme && ! -e "$test_tmp/home/.config/omarchy/themes/Walk Handmade Theme" ]] ||
  fail "omarchy-theme-remove deletes the folders it named"

switcher_rows() {
  HOME="$test_tmp/home" OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" \
    bash "$ROOT/bin/omarchy-theme-switcher" --print-rows
}

switcher_rows | grep -F $'\ttokyo-night' >/dev/null || fail "a bundled theme initially appears in the picker"
remove_theme "Tokyo Night" || fail "a bundled theme can be hidden" "$(cat "$test_tmp/out")"
if HOME="$test_tmp/home" OMARCHY_PATH="$ROOT" bash "$ROOT/bin/omarchy-theme-list" | grep -Fx "Tokyo Night" >/dev/null; then
  fail "a hidden bundled theme is still listed"
fi
if switcher_rows | grep -F $'\ttokyo-night' >/dev/null; then
  fail "the picker still shows the hidden theme"
fi
[[ -d $ROOT/themes/tokyo-night ]] || fail "hiding a theme must preserve the packaged files"
mkdir -p "$test_tmp/home/.local/state/omarchy/current"
printf 'everforest\n' >"$test_tmp/home/.local/state/omarchy/current/theme.name"
remove_theme --restore "Tokyo Night" || fail "a bundled theme can be restored"
HOME="$test_tmp/home" OMARCHY_PATH="$ROOT" bash "$ROOT/bin/omarchy-theme-list" | grep -Fx "Tokyo Night" >/dev/null ||
  fail "a restored bundled theme is missing from the list"
switcher_rows | grep -F $'\ttokyo-night' >/dev/null || fail "a restored bundled theme is missing from the picker"
pass "a bundled theme can be hidden and restored without changing its files"

printf 'tokyo-night\n' >"$test_tmp/home/.local/state/omarchy/current/theme.name"
personal_theme_folders=$(HOME="$test_tmp/home" OMARCHY_PATH="$ROOT" bash "$ROOT/bin/omarchy-theme-list" --folders)
grep -Fxq tokyo-night <<<"$personal_theme_folders" || fail "restored themes remain selectable when inactive"

# Theme rows show only their display name and return the exact folder key.
switcher_root="$test_tmp/switcher-omarchy"
switcher_home="$test_tmp/switcher-home"
mkdir -p "$switcher_root/themes" \
  "$switcher_home/.config/omarchy/themes/colors-only" \
  "$switcher_home/.config/omarchy/themes/artwork-only" \
  "$switcher_home/.config/omarchy/themes/Walk Handmade Theme"
printf 'accent = "#88c0a0"\nbackground = "#101418"\nforeground = "#eceff4"\nred = "#bf616a"\nyellow = "#ebcb8b"\ngreen = "#a3be8c"\ncyan = "#88c0d0"\nblue = "#81a1c1"\nmagenta = "#b48ead"\n' >"$switcher_home/.config/omarchy/themes/colors-only/colors.toml"
printf 'not an image\n' >"$switcher_home/.config/omarchy/themes/artwork-only/preview.png"
theme_rows=$(HOME="$switcher_home" OMARCHY_PATH="$switcher_root" PATH="$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-theme-switcher" --print-rows) || fail "theme switcher lists name-only rows"
grep -Fq $'\tColors Only\t\tcolors-only' <<<"$theme_rows" || fail "a theme row shows only its name and keeps a hidden stable key" "$theme_rows"
grep -Fq $'\tArtwork Only\t\tartwork-only' <<<"$theme_rows" || fail "a theme without colors.toml remains selectable by name" "$theme_rows"
grep -Fq $'\tWalk Handmade Theme\t\tWalk Handmade Theme' <<<"$theme_rows" || fail "theme names with spaces keep their exact folder key" "$theme_rows"
! grep -Eq '^(palette:|.*preview\.png)' <<<"$theme_rows" || fail "theme rows contain no preview swatches or image paths" "$theme_rows"
pass "theme rows show only names and preserve stable folder keys"

# The interactive selection returns the hidden stable folder key and applies
# exactly that theme.
cat >"$mock_bin/omarchy-menu-select" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_THEME_CALLS"
printf 'Walk Handmade Theme\n'
SH
chmod +x "$mock_bin/omarchy-menu-select"
: >"$test_tmp/theme-calls"
HOME="$switcher_home" OMARCHY_PATH="$switcher_root" PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_THEME_CALLS="$test_tmp/theme-calls" \
  bash "$ROOT/bin/omarchy-theme-switcher" >/dev/null || fail "the interactive theme switcher fails"
grep -Fxq "Walk Handmade Theme" "$test_tmp/theme-calls" ||
  fail "the interactive theme switcher applies the selected folder" "$(cat "$test_tmp/theme-calls")"
pass "the interactive theme switcher applies the selected theme"

# A blank theme-list row produces no nameless row or image fallback.
empty_theme_home="$test_tmp/empty-theme-home"
empty_theme_omarchy="$test_tmp/empty-theme-omarchy"
empty_theme_bin="$test_tmp/empty-theme-bin"
mkdir -p "$empty_theme_home/.config/omarchy/themes" "$empty_theme_omarchy/themes" "$empty_theme_bin"
printf '#!/bin/bash\nprintf "\\n"\n' >"$empty_theme_bin/omarchy-theme-list"
chmod +x "$empty_theme_bin/omarchy-theme-list"
empty_theme_rows=$(HOME="$empty_theme_home" OMARCHY_PATH="$empty_theme_omarchy" PATH="$empty_theme_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-theme-switcher" --print-rows)
[[ -z $empty_theme_rows ]] || fail "the theme selector skips blank theme names" "rows=$empty_theme_rows"
pass "the theme selector skips blank theme names"

select_only_bin="$test_tmp/select-only-bin"
mkdir -p "$select_only_bin"
cat >"$select_only_bin/omarchy-menu-select" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_MENU_CALLS"
printf 'Walk Handmade Theme\n'
SH
cat >"$select_only_bin/omarchy-theme-set" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >"$OMARCHY_TEST_THEME_SET_CALLS"
SH
chmod +x "$select_only_bin/omarchy-menu-select" "$select_only_bin/omarchy-theme-set"
select_only_theme=$(HOME="$switcher_home" OMARCHY_PATH="$switcher_root" PATH="$select_only_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_MENU_CALLS="$test_tmp/select-only-menu-calls" OMARCHY_TEST_THEME_SET_CALLS="$test_tmp/select-only-theme-set-calls" \
  bash "$ROOT/bin/omarchy-theme-switcher" --select-only) || fail "the theme selector returns the selected key for legacy callers"
[[ $select_only_theme == "Walk Handmade Theme" ]] || fail "legacy selection returns the exact theme folder key" "$select_only_theme"
[[ ! -e $test_tmp/select-only-theme-set-calls ]] || fail "legacy selection-only mode does not apply the theme"
pass "the theme selector returns a folder key without applying the theme"

filtered_theme=$(HOME="$switcher_home" OMARCHY_PATH="$switcher_root" PATH="$select_only_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_MENU_CALLS="$test_tmp/filtered-menu-calls" OMARCHY_TEST_THEME_SET_CALLS="$test_tmp/filtered-theme-calls" \
  bash "$ROOT/bin/omarchy-theme-switcher" --select-only --only 'Walk Handmade Theme') ||
  fail "a restricted theme selector returns an allowed theme"
[[ $filtered_theme == "Walk Handmade Theme" ]] || fail "the restricted selector preserves the exact key"
grep -Fq 'Walk Handmade Theme' "$test_tmp/filtered-menu-calls" || fail "the allowed theme is offered"
! grep -Fq 'Colors Only' "$test_tmp/filtered-menu-calls" || fail "themes outside the caller rows are not offered"
pass "the theme selector restricts legacy requests to the caller's themes"

mkdir -p "$switcher_home/.local/state/omarchy/current"
printf 'colors-only\n' >"$switcher_home/.local/state/omarchy/current/theme.name"
HOME="$switcher_home" OMARCHY_PATH="$switcher_root" PATH="$select_only_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_MENU_CALLS="$test_tmp/preselected-menu-calls" OMARCHY_TEST_THEME_SET_CALLS="$test_tmp/preselected-theme-calls" \
  bash "$ROOT/bin/omarchy-theme-switcher" --select-only --selected 'Walk Handmade Theme' >/dev/null ||
  fail "a legacy caller can preselect a different theme"
grep -Fq -- '--selected Walk Handmade Theme' "$test_tmp/preselected-menu-calls" ||
  fail "the caller's selected theme takes precedence over the active theme"
pass "the theme selector honors an explicit legacy selection"
