# Loaded both in the tw container and on plain Ubuntu: guard optional tools.
fish_add_path --global --move $HOME/.local/bin
set -g fish_greeting

if command -q nvim
    set -gx EDITOR nvim
    set -gx VISUAL nvim
end

if status is-interactive
    # vi mode, with jj to enter normal mode
    set -g fish_key_bindings fish_user_key_bindings

    if command -q mise
        mise activate fish | source
    end
end
