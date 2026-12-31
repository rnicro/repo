#!/usr/bin/env bash
set -euo pipefail

repo_root="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
target_arch="${XBPS_TARGET_ARCH:-x86_64-musl}"
void_packages=""
download_cache=false

usage() {
  cat <<'EOF'
Usage: XBPS_TARGET_ARCH=x86_64|x86_64-musl bash maint/check-updates.sh [--download-cache] [void-packages-directory]

Checks binary dependency upgrades in the xbps-src build root. It does not
check upstream versions of this repository's package templates.

Options:
  --download-cache  Download available upgrades to repocache without installing.
  -h, --help        Show this help.

Environment:
  XBPS_TARGET_ARCH  x86_64 (glibc) or x86_64-musl (musl); default: x86_64-musl

Uses void-packages' masterdir and hostdir, not the host operating system.
Run as an unprivileged user.
EOF
}

while (($#)); do
  case "$1" in
    --download-cache) download_cache=true ;;
    -h|--help) usage; exit 0 ;;
    --*)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      if [[ -n "$void_packages" ]]; then
        echo "Only one void-packages directory may be specified." >&2
        exit 2
      fi
      void_packages="$1"
      ;;
  esac
  shift
done

case "$target_arch" in
  x86_64|x86_64-musl) ;;
  *) echo "Unsupported target: $target_arch (choose x86_64 for glibc or x86_64-musl for musl)." >&2; exit 1 ;;
esac

if [[ -z "$void_packages" ]]; then
  void_packages="$repo_root/../void-packages"
fi
if [[ "$void_packages" != /* ]]; then
  void_parent="$(cd -- "$(dirname -- "$void_packages")" && pwd)"
  void_packages="$void_parent/$(basename -- "$void_packages")"
fi
if [[ ! -x "$void_packages/xbps-src" ]]; then
  echo "Void build tree not found: $void_packages" >&2
  echo "Clone https://github.com/void-linux/void-packages.git first." >&2
  exit 1
fi
if (( EUID == 0 )); then
  echo "Do not run this script as root; xbps-src requires an unprivileged user." >&2
  exit 1
fi
if ! command -v xbps-install >/dev/null 2>&1; then
  echo "xbps-install is required. Add Void's xbps-static tools to PATH first." >&2
  exit 1
fi

echo "Preparing the xbps-src build root"
(cd "$void_packages" && ./xbps-src -A "$target_arch" binary-bootstrap)

show_var() {
  (cd "$void_packages" && ./xbps-src -A "$target_arch" show-var "$1")
}
masterdir="$(show_var XBPS_MASTERDIR)"
hostdir="$(show_var XBPS_HOSTDIR)"
machine="$(show_var XBPS_MACHINE)"

if [[ -z "$masterdir" || ! -d "$masterdir" ]]; then
  echo "Could not resolve an existing XBPS masterdir: $masterdir" >&2
  exit 1
fi
if [[ -z "$hostdir" || -z "$machine" ]]; then
  echo "Could not resolve XBPS_HOSTDIR or XBPS_MACHINE." >&2
  exit 1
fi

cachedir="$hostdir/repocache-$machine"
mkdir -p -- "$cachedir"
echo "Build root: $masterdir"
echo "Binary dependency cache: $cachedir"

echo "Refreshing repository indexes"
XBPS_ARCH="$target_arch" XBPS_TARGET_ARCH="$target_arch" \
  xbps-install -r "$masterdir" -c "$cachedir" -C etc/xbps.d -Sy

echo "Checking available binary dependency upgrades"
XBPS_ARCH="$target_arch" XBPS_TARGET_ARCH="$target_arch" \
  xbps-install -r "$masterdir" -c "$cachedir" -C etc/xbps.d -un

if [[ "$download_cache" == true ]]; then
  echo "Downloading available upgrades to repocache"
  XBPS_ARCH="$target_arch" XBPS_TARGET_ARCH="$target_arch" \
    xbps-install -r "$masterdir" -c "$cachedir" -C etc/xbps.d -uDy
  echo "Upgrades cached; nothing was installed."
else
  echo "Checking available binary dependency upgrades"
  XBPS_ARCH="$target_arch" XBPS_TARGET_ARCH="$target_arch" \
    xbps-install -r "$masterdir" -c "$cachedir" -C etc/xbps.d -un
fi

echo "Binary dependency check complete; package templates were not checked."
