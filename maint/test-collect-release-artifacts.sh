#!/usr/bin/env bash
set -euo pipefail

repo_root="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT

downloads="$tmp/downloads"
assets="$tmp/assets"
output="$tmp/github-output"
mkdir -p "$downloads/first-artifact" "$downloads/second-artifact" "$downloads/dwl-artifact" \
  "$downloads/noctalia-artifact" "$downloads/new-packages"
: > "$output"

run_collector() {
  PACKAGE_SELECTION="$1" \
  DOWNLOAD_DIR="$downloads" \
  ASSET_DIR="$assets" \
  GITHUB_OUTPUT="$output" \
    bash "$repo_root/maint/collect-release-artifacts.sh"
}

# Collect a package from an artifact directory whose name is not significant.
printf 'mock aria2 musl package\n' > "$downloads/first-artifact/aria2-1.37.0_1.x86_64-musl.xbps"
run_collector aria2
grep -Fxq 'built_packages=aria2' "$output"
grep -Fxq 'missing_packages=' "$output"
grep -Fxq 'has_packages=true' "$output"
[[ -s "$assets/aria2-1.37.0_1.x86_64-musl.xbps" ]]

# Foot emits the main executable and a terminfo subpackage.
printf 'mock foot executable\n' > "$downloads/second-artifact/foot-1.28.0_1.x86_64-musl.xbps"
printf 'mock foot terminfo\n' > "$downloads/second-artifact/foot-terminfo-1.28.0_1.x86_64-musl.xbps"
: > "$output"
run_collector foot
grep -Fxq 'built_packages=foot' "$output"
grep -Fxq 'missing_packages=' "$output"
[[ -s "$assets/foot-1.28.0_1.x86_64-musl.xbps" ]]
[[ -s "$assets/foot-terminfo-1.28.0_1.x86_64-musl.xbps" ]]

# dwl emits one musl package.
printf 'mock dwl compositor\n' > "$downloads/dwl-artifact/dwl-0.9_1.x86_64-musl.xbps"
: > "$output"
run_collector dwl
grep -Fxq 'built_packages=dwl' "$output"
grep -Fxq 'missing_packages=' "$output"
[[ -s "$assets/dwl-0.9_1.x86_64-musl.xbps" ]]

# Existing Noctalia package remains publishable.
printf 'mock Noctalia shell\n' > "$downloads/noctalia-artifact/noctalia-5.7.0_1.x86_64-musl.xbps"
: > "$output"
run_collector noctalia
grep -Fxq 'built_packages=noctalia' "$output"
grep -Fxq 'missing_packages=' "$output"
[[ -s "$assets/noctalia-5.7.0_1.x86_64-musl.xbps" ]]

# Every package added recently must be accepted by the collector as a selection.
declare -A versions=(
  [manuscript]="1.6.3_1"
  [scribe]="0.3.54_1"
  [shoin]="0.2.6_1"
  [wawa]="0.1.0_3"
)
for package in manuscript scribe shoin wawa; do
  version="${versions[$package]}"
  printf 'mock %s package\n' "$package" > "$downloads/new-packages/$package-${version}.x86_64-musl.xbps"
  : > "$output"
  run_collector "$package"
  grep -Fxq "built_packages=$package" "$output"
  grep -Fxq 'missing_packages=' "$output"
  [[ -s "$assets/$package-${version}.x86_64-musl.xbps" ]]
done

# The all selection must contain every repository package, not just the old list.
: > "$output"
run_collector all
grep -Fxq 'has_packages=true' "$output"
grep -Fq 'manuscript' "$output"
grep -Fq 'scribe' "$output"
grep -Fq 'shoin' "$output"
grep -Fq 'wawa' "$output"

echo "musl release artifact selection, classification and subpackage collection tests passed"
