#!/usr/bin/env bash
set -euo pipefail

repo_root="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
package="${1:-}"
void_packages="${2:-"$repo_root/../void-packages"}"
target_arch="${XBPS_TARGET_ARCH:-x86_64-musl}"
dist_dir="${DIST_DIR:-$repo_root/dist}"

if [[ "$void_packages" != /* ]]; then
  void_parent="$(cd -- "$(dirname -- "$void_packages")" && pwd)"
  void_packages="$void_parent/$(basename -- "$void_packages")"
fi

usage() {
  echo "Usage: XBPS_TARGET_ARCH=x86_64|x86_64-musl bash maint/build-package.sh <package> [void-packages-directory]" >&2
  exit 2
}

case "$target_arch" in
  x86_64|x86_64-musl) ;;
  *) echo "Unsupported target: $target_arch (choose x86_64 for glibc or x86_64-musl for musl)." >&2; exit 1 ;;
esac

if ! awk -v package="$package" -v arch="$target_arch" '$1 == package { for (i = 2; i <= NF; i++) if ($i == arch) found = 1 } END { exit !found }' "$repo_root/maint/packages"; then
  supported_archs="$(awk -v package="$package" '$1 == package { for (i = 2; i <= NF; i++) printf "%s%s", (i == 2 ? "" : " "), $i }' "$repo_root/maint/packages")"
  if [[ -z "$supported_archs" ]]; then echo "Unknown build package: $package" >&2; usage; fi
  echo "$package does not support $target_arch (supported: $supported_archs)." >&2
  exit 1
fi
if [[ ! -x "$void_packages/xbps-src" ]]; then
  echo "Void build tree not found: $void_packages" >&2
  echo "Clone https://github.com/void-linux/void-packages.git first." >&2
  exit 1
fi
if ! command -v xbps-install >/dev/null 2>&1; then
  echo "xbps-install is required. On CI, the shared workflow adds xbps-static to PATH." >&2
  exit 1
fi

cd "$repo_root"

export XBPS_CCACHE=1
mkdir -p -- "$void_packages/hostdir/ccache"
printf 'Using shared ccache directory: %s\n' "$void_packages/hostdir/ccache"

rm -rf -- "$void_packages/srcpkgs/$package"
mkdir -p -- "$void_packages/srcpkgs/$package"
cp -a -- "srcpkgs/$package/." "$void_packages/srcpkgs/$package/"

case "$package" in
  librewolf)
    bash maint/librewolf/scripts/prepare-source-fallbacks.sh \
      "$void_packages/srcpkgs/librewolf/files"
    ;;
esac

mkdir -p -- "$dist_dir"
rm -f -- "$dist_dir"/"$package"-*."$target_arch".xbps

(
  cd "$void_packages"
  ./xbps-src -A "$target_arch" binary-bootstrap

  if [[ "$package" == librewolf ]]; then
    # Give Mozilla's build system a stable source epoch tied to the package inputs.
    epoch="$(git -C "$repo_root" log -1 --format=%ct -- \
      srcpkgs/librewolf/template srcpkgs/librewolf/files srcpkgs/librewolf/patches 2>/dev/null || true)"
    [[ "$epoch" =~ ^[0-9]+$ ]] || epoch=0
    printf '%s\n' "$epoch" > hostdir/source-date-epoch
    chmod 644 hostdir/source-date-epoch
    ./xbps-src -A "$target_arch" -o pgo pkg "$package"
  else
    ./xbps-src -A "$target_arch" pkg "$package"
  fi
)

# Collect the main package and template subpackages for this target and revision.
package_version="$(sed -n 's/^version=//p' "srcpkgs/$package/template")"
package_revision="$(sed -n 's/^revision=//p' "srcpkgs/$package/template")"
binpkgs_dir="$void_packages/hostdir/binpkgs"
outputs=()
for candidate in \
  "$binpkgs_dir/$package-${package_version}_${package_revision}.${target_arch}.xbps" \
  "$binpkgs_dir/$package"-*-"${package_version}_${package_revision}.${target_arch}.xbps"; do
  [[ -f "$candidate" ]] && outputs+=("$candidate")
done
if (( ${#outputs[@]} == 0 )); then
  echo "No XBPS output found for $package version $package_version revision $package_revision." >&2
  find "$void_packages/hostdir/binpkgs" -type f -name "$package*.xbps" -print >&2
  exit 1
fi
cp -- "${outputs[@]}" "$dist_dir/"

printf 'Built %s for %s:\n' "$package" "$target_arch"
printf '  %s\n' "${outputs[@]##*/}"
