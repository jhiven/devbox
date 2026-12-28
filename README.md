# devbox

A ready-to-use terminal development environment in a container: an up-to-date
[openSUSE Tumbleweed](https://get.opensuse.org/tumbleweed/) shell with fish,
Neovim and common build tools, running on top of whatever Linux you already have.

It suits a server or VPS on a stable distribution, where you want recent tools
without upgrading the system or needing root for everyday work.

- **Recent tools on an old host.** The container follows a rolling release. The host stays as it is.
- **No root needed.** It runs in rootless [Podman](https://podman.io/) through [Distrobox](https://distrobox.it/).
- **Your normal home folder.** Projects, SSH keys and dotfiles are shared with the host, and dev server ports open directly on it.
- **Disposable.** One command recreates the container. Your home folder is kept.

> [!WARNING]
> This is a convenience, not a sandbox. Programs in the container can read and
> change everything your user can on the host.

## What's inside

| | |
|---|---|
| Shell | fish, tmux, fzf, ripgrep, fd, jq |
| Editor | Neovim |
| Build tools | gcc, g++, make, pkg-config, OpenSSL headers, tree-sitter |
| Clients | git, psql, Docker CLI with Compose |
| Dotfiles | fish with the [Tide](https://github.com/IlanCosman/tide) prompt, a [kickstart](https://github.com/nvim-lua/kickstart.nvim)-based Neovim config, tmux with [Catppuccin](https://github.com/catppuccin/tmux), Claude Code settings |

Rust, Node, Go and Claude Code are not in the image. Install them in your home
folder, for example with [rustup](https://rustup.rs/) and
[mise](https://mise.jdx.dev/), and they survive rebuilds.

The Docker CLI needs a Docker daemon on the host. None runs in the container.

## Requirements

- Linux with rootless Podman working for your user (`podman info` runs without errors)
- [Distrobox](https://distrobox.it/#installation) 1.x
- About 3 GB of free disk space

The published image is **ARM64 (aarch64) only**. On x86_64, build it yourself
with `--local`, as shown below. That should work but has not been tested.

## Quick start

> [!IMPORTANT]
> Setup links the dotfiles in `home/` into your real home folder. They are one
> person's preferences, so look through them first, and fork the repo if you want your own.

```bash
git clone https://github.com/jhiven/devbox.git ~/devbox
cd ~/devbox

./rebuild.sh           # ARM64: download the published image
./rebuild.sh --local   # any architecture: build the image yourself

distrobox enter tw -- fish
```

If you already have one of the linked files, such as `~/.config/fish/config.fish`,
the last step stops with a conflict and links nothing. Move your file aside and
run the script again.

## Everyday use

| Task | Command |
|---|---|
| Open the environment | `distrobox enter tw -- fish` |
| Update to the latest image | `./rebuild.sh` |
| Try a package temporarily | `sudo zypper install <package>` inside the container |
| Remove the container | `distrobox rm --force tw` |

`rebuild.sh` closes everything running in the container, including tmux
sessions, and drops packages you added by hand.

tmux uses `Ctrl-a` as its prefix. Sessions in the container are separate from
tmux sessions on the host.

To open it directly over SSH, add this to `~/.ssh/config` on your own computer:

```
Host devbox
  HostName your-server.example.com
  User your-user
  RequestTTY yes
  RemoteCommand distrobox enter tw -- fish
```

If `distrobox` is not found, use its full path, such as `~/.local/bin/distrobox`.

## Make it yours

1. Fork the repo.
2. Add packages to `Containerfile`.
3. Replace the files in `home/`. The folder mirrors your home folder, and [GNU Stow](https://www.gnu.org/software/stow/) links each file into place.
4. Push to `main` and enable Actions on your fork. GitHub builds the image as `ghcr.io/<you>/<repo>`.
5. Make that package public in its GitHub settings, then use it with `TW_IMAGE=ghcr.io/<you>/<repo>:latest ./rebuild.sh`.

Never commit secrets to `home/`. Everything in a public repo can be read by anyone.

## How it works

| File | Purpose |
|---|---|
| `Containerfile` | Packages in the image |
| `distrobox.ini` | Defines the `tw` container |
| `rebuild.sh` | Gets the image, recreates the container, links the dotfiles, installs tmux plugins |
| `smoke-test.sh` | Checks that every tool in the image starts |
| `home/` | Dotfiles |
| `.github/workflows/image.yml` | Builds, tests and publishes the image |

The image is rebuilt every week and whenever its definition changes, and it is
published only if the smoke test passes. Each build also gets its own `sha-…`
tag. If an update breaks something, go back to an earlier one:

```bash
TW_IMAGE=ghcr.io/jhiven/devbox:<tag> ./rebuild.sh
```

## Uninstall

Run this from the repo folder:

```bash
distrobox enter tw -- stow -D --no-folding --dir="$PWD" --target="$HOME" home
distrobox rm --force tw
```

## License

[MIT](LICENSE).

The dotfiles include code from these projects, also under the MIT license:

- [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) ([license](home/.config/nvim/LICENSE.md))
- [Tide](https://github.com/IlanCosman/tide) ([license](third-party-licenses/tide.txt))
- [Fisher](https://github.com/jorgebucaran/fisher) ([license](third-party-licenses/fisher.txt))
