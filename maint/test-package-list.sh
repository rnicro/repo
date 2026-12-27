#!/usr/bin/env bash
set -euo pipefail
repo_root="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
manifest="$repo_root/maint/packages"
workflow="$repo_root/.github/workflows/build.yml"
readme="$repo_root/README.md"
mapfile -t manifest_packages < <(awk 'NF && $1 !~ /^#/ { print $1 }' "$manifest")
mapfile -t readme_packages < <(sed -nE 's/^\| \[([^]]+)\]\(srcpkgs\/[^)]*\) \|.*/\1/p' "$readme")
mapfile -t workflow_packages < <(
  awk '
    /^        options:$/ && !seen_package_options { in_package_options = 1; seen_package_options = 1; next }
    /^      libc:$/ { in_package_options = 0 }
    in_package_options && /^          - / {
      sub(/^          - /, "")
      if ($0 != "none" && $0 != "all") print
    }
  ' "$workflow"
)
diff -u <(printf '%s\n' "${manifest_packages[@]}") <(printf '%s\n' "${readme_packages[@]}")
diff -u <(printf '%s\n' "${manifest_packages[@]}") <(printf '%s\n' "${workflow_packages[@]}")
while read -r package supported_archs; do
  [[ -n "$package" && "$package" != \#* ]] || continue
  template="$repo_root/srcpkgs/$package/template"
  [[ -s "$template" ]] || { echo "$package: package template is missing" >&2; exit 1; }
  grep -Fxq "archs=\"$supported_archs\"" "$template" || {
    echo "$package: template archs do not match maint/packages ($supported_archs)" >&2
    exit 1
  }
done < "$manifest"
both_matrix="$(PACKAGE_SELECTION=all LIBC_SELECTION=both bash "$repo_root/maint/plan-build-matrix.sh")"
[[ "$(jq '.include | length' <<< "$both_matrix")" -eq 28 ]]
jq -e '.include | all(.package != "wlroots0.20")' >/dev/null <<< "$both_matrix"
direct_wlroots="$(PACKAGE_SELECTION=wlroots0.20 LIBC_SELECTION=both bash "$repo_root/maint/plan-build-matrix.sh")"
[[ "$(jq '.include | length' <<< "$direct_wlroots")" -eq 2 ]]
jq -e '
  .include as $jobs
  | ([$jobs[] | select(.package == "librewolf" and .libc == "musl")] | length == 1)
  and ([$jobs[] | select(.package == "librewolf" and .libc == "glibc")] | length == 0)
  and ([$jobs[] | select(.package == "helium" and .libc == "glibc")] | length == 1)
  and ([$jobs[] | select(.package == "helium" and .libc == "musl")] | length == 0)
  and ([$jobs[] | select(.package == "limusic" and .libc == "glibc")] | length == 1)
  and ([$jobs[] | select(.package == "limusic" and .libc == "musl")] | length == 0)
  and ([$jobs[] | select(.package == "metrolist" and .libc == "glibc")] | length == 1)
  and ([$jobs[] | select(.package == "metrolist" and .libc == "musl")] | length == 0)
' >/dev/null <<< "$both_matrix"
if PACKAGE_SELECTION=librewolf LIBC_SELECTION=glibc bash "$repo_root/maint/plan-build-matrix.sh" >/dev/null 2>&1; then
  echo "LibreWolf was incorrectly planned for glibc." >&2; exit 1
fi
if PACKAGE_SELECTION=helium LIBC_SELECTION=musl bash "$repo_root/maint/plan-build-matrix.sh" >/dev/null 2>&1; then
  echo "Helium was incorrectly planned for musl." >&2; exit 1
fi
for package in limusic metrolist; do
  if PACKAGE_SELECTION="$package" LIBC_SELECTION=musl bash "$repo_root/maint/plan-build-matrix.sh" >/dev/null 2>&1; then
    echo "$package was incorrectly planned for musl." >&2; exit 1
  fi
done
echo "Package manifest, README, workflow choices, template architectures, and ABI matrix are consistent."
