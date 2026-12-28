# Distrobox shares /tmp with the host, so tmux in the container would join the
# host's tmux server. Give each container its own socket folder instead.
if set -q CONTAINER_ID; and not set -q TMUX
    set -gx TMUX_TMPDIR $HOME/.cache/tmux-$CONTAINER_ID
    mkdir -p -m 700 $TMUX_TMPDIR
end
