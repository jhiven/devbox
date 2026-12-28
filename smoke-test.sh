#!/usr/bin/env bash
# Runs inside the image: every tool must start, and Distrobox's commands must exist.
set -euo pipefail
for c in "fish --version" "nvim --version" "tmux -V" "git --version" "stow --version" \
         "rg --version" "fd --version" "fzf --version" "jq --version" "gcc --version" \
         "g++ --version" "make --version" "psql --version" "docker --version" \
         "docker compose version" "tree-sitter --version" "pkg-config --modversion openssl"; do
  out=$($c 2>&1) || { echo "FAILED: $c"; echo "$out"; exit 1; }
  printf '%-34s %s\n' "$c" "${out%%$'\n'*}"
done
nvim --headless -u NONE '+lua if not vim.pack then vim.cmd("cquit") end' +qa || { echo "FAILED: nvim lacks vim.pack"; exit 1; }
missing=
for c in bc bzip2 chpasswd curl diff find findmnt gpg hostname less lsof man mount passwd \
         pigz pinentry ping ps rsync script ssh sudo time tree umount unzip useradd wget xauth zip; do
  command -v "$c" >/dev/null || type -P "$c" >/dev/null || missing+=" $c"
done
[ -z "$missing" ] || { echo "MISSING:$missing"; exit 1; }
# distrobox-init installs these by name and fails if another package conflicts.
rpm -q man less >/dev/null || { echo "MISSING: real man/less packages"; exit 1; }
for t in tmux-256color xterm-256color; do
  TERM=$t clear >/dev/null || { echo "MISSING: terminfo for $t"; exit 1; }
done
echo "smoke test passed"
