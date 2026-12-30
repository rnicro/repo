#!/usr/bin/env bash
set -euo pipefail
repo_root="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
manifest="$repo_root/maint/packages"
package_selection="${PACKAGE_SELECTION:-none}"
libc_selection="${LIBC_SELECTION:-musl}"
case "$libc_selection" in
  glibc) requested_archs=(x86_64) ;;
  musl) requested_archs=(x86_64-musl) ;;
  both) requested_archs=(x86_64 x86_64-musl) ;;
  *) echo "Unsupported libc selection: $libc_selection (choose glibc, musl, or both)." >&2; exit 2 ;;
esac
if [[ "$package_selection" == "none" ]]; then
  printf '%s\n' '{"include":[{"package":"none","libc":"musl"}]}'
  exit 0
fi
[[ -r "$manifest" ]] || { echo "Package manifest not found: $manifest" >&2; exit 1; }
matrix_rows=()
selected_found=false
while read -r package supported_archs; do
  [[ -n "$package" && "$package" != \#* ]] || continue
  [[ "$package_selection" == "all" || "$package_selection" == "$package" ]] || continue
  selected_found=true
  # The prepare job builds wlroots0.20 as a dependency for labwc in an all build.
  # Keep it as a direct matrix target when selected on its own.
  if [[ "$package_selection" == "all" && "$package" == "wlroots0.20" ]]; then
    continue
  fi
  for arch in "${requested_archs[@]}"; do
    case " $supported_archs " in
      *" $arch "*)
        if [[ "$arch" == "x86_64" ]]; then libc=glibc; else libc=musl; fi
        matrix_rows+=("{\"package\":\"$package\",\"libc\":\"$libc\"}")
        ;;
    esac
  done
done < "$manifest"
[[ "$selected_found" == true ]] || { echo "Unknown package selection: $package_selection" >&2; exit 2; }
if (( ${#matrix_rows[@]} == 0 )); then
  echo "No compatible build target for $package_selection with libc selection '$libc_selection'." >&2
  echo "LibreWolf, dwl, and mew are musl-only; Helium is glibc-only." >&2
  exit 1
fi
json='{"include":['
separator=""
for row in "${matrix_rows[@]}"; do json+="$separator$row"; separator=","; done
json+=']}'
printf '%s\n' "$json"
