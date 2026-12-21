#!/usr/bin/env bash
# Builds the patched Cemu flatpak bundle and with --release uploads it as the next GitHub release
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
app=info.cemu.Cemu
repo=jsphgei-dot/cemu-htpc
work=${XDG_CACHE_HOME:-$HOME/.cache}/cemu-htpc
bundle=$work/cemu-htpc.flatpak

mkdir -p "$work"
flatpak install --user -y --noninteractive flathub org.flatpak.Builder
# The builder runs in its own sandbox so it is pointed at the user flatpak folder to find the SDK
flatpak run --env=FLATPAK_USER_DIR="$HOME/.local/share/flatpak" --command=flatpak-builder org.flatpak.Builder \
    --user --install-deps-from=flathub --force-clean --disable-rofiles-fuse \
    --state-dir="$work/state" --repo="$work/repo" "$work/build" "$here/$app.yml"
flatpak build-bundle --runtime-repo=https://dl.flathub.org/repo/flathub.flatpakrepo "$work/repo" "$bundle" "$app"
echo "Built $bundle"

[ "${1:-}" = "--release" ] || exit 0
version=$(awk '/- name: Cemu/ {found = 1} found && /tag: v/ {sub(/.*tag: v/, ""); print; exit}' "$here/$app.yml")
count=$(gh release list --repo "$repo" --limit 100 --json tagName --jq "[.[] | select(.tagName | startswith(\"$version-htpc\"))] | length")
tag=$version-htpc$((count + 1))
notes="Cemu $version from Flathub with these patches"$'\n'
for p in "$here"/patches/htpc/*.patch; do
    notes+=$'\n'"* $(sed -n '/^Subject:/,/^$/p' "$p" | tr -s '\n ' ' ' | sed -E 's/^Subject: (\[PATCH[^]]*\] )?//; s/ $//')"
done
gh release create "$tag" "$bundle" --repo "$repo" --title "Cemu $tag" --notes "$notes"
echo "Released $tag"
