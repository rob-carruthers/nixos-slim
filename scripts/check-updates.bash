#!/usr/bin/env bash
set -euo pipefail

src=~/code/nixos-slim
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cp -r "$src" "$tmp/flake"
cd "$tmp/flake"

nix flake update
nix build ".#nixosConfigurations.$HOSTNAME.config.system.build.toplevel" -o "$tmp/new-system"

out=${XDG_CACHE_HOME:-~/.cache}/nix-updates
mkdir -p "$(dirname "$out")"
n=$(nix store diff-closures /run/current-system "$tmp/new-system" | grep -c '→' || true)
echo "$n" > "$out.tmp" && mv "$out.tmp" "$out"
