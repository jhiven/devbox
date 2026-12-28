#!/usr/bin/env bash
# Run on Ubuntu (ssh oracle-dev), not inside the container.
#   ./rebuild.sh           use the image built by GitHub Actions
#   ./rebuild.sh --local   build the image on this machine instead
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$HOME/.local/bin:$PATH"
remote=${TW_IMAGE:-ghcr.io/jhiven/devbox:latest}
local=localhost/tw-dev:latest

case "${1:-}" in
  --local)
    podman pull registry.opensuse.org/opensuse/tumbleweed:latest
    podman build -t "$local" . ;;
  "")
    podman pull "$remote"
    podman tag "$remote" "$local" ;;
  *) echo "usage: $0 [--local]" >&2; exit 2 ;;
esac
distrobox assemble create --replace --file distrobox.ini
distrobox enter tw -- stow --restow --no-folding --dir="$PWD" --target="$HOME" home

# Install the tmux plugins listed in the config. Existing ones are left alone.
{ grep -oP "^set -g @plugin '\\K[^']+" home/.tmux.conf 2>/dev/null || true; } | while read -r plugin; do
  dir="$HOME/.tmux/plugins/${plugin##*/}"
  [ -d "$dir" ] || git clone -q --depth 1 "https://github.com/$plugin" "$dir"
done
