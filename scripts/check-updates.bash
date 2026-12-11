#!/usr/bin/env bash
set -euo pipefail

online() { curl -sS -o /dev/null --max-time 5 https://github.com; }

for _ in {1..30}; do
  online && break
  sleep 10
done
online || { echo "no network" >&2; exit 1; }

src=~/code/nixos-slim
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cp -r "$src" "$tmp/flake"
cd "$tmp/flake"

nix flake update
nix build ".#nixosConfigurations.$HOSTNAME.config.system.build.toplevel" -o "$tmp/new-system"

out=${XDG_CACHE_HOME:-~/.cache}/nix-updates
mkdir -p "$(dirname "$out")"
updates=$(nix store diff-closures /run/current-system "$tmp/new-system")
n=$(grep -c '→' <<< "$updates" || true)
echo "$n" > "$out.tmp" && mv "$out.tmp" "$out"
list=${XDG_CACHE_HOME:-~/.cache}/nix-updates.list
printf '%s\n' "$updates" > "$list.tmp" && mv "$list.tmp" "$list"
