FROM registry.opensuse.org/opensuse/tumbleweed:latest
RUN zypper -n refresh && zypper -n dup && zypper -n install \
      fish neovim tmux git stow ripgrep fd fzf jq curl unzip \
      gcc gcc-c++ make pkg-config libopenssl-devel tree-sitter \
      postgresql docker docker-compose \
    && zypper clean -a
# What distrobox-init needs, so the first start does not have to install it.
# mandoc already provides man; busybox-less has to make way for the real less.
RUN zypper -n refresh && zypper -n install \
      bash-completion bc bzip2 diffutils findutils glibc-locale gpg2 hostname \
      iputils keyutils less -busybox-less lsof man-pages mtr ncurses-utils nss-mdns \
      openssh-clients pigz pinentry procps rsync shadow sudo \
      system-group-wheel time timezone tree util-linux util-linux-systemd \
      wget words xauth zip \
    && zypper clean -a
