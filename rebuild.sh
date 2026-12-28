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
