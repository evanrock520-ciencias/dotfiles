if status is-interactive
    # Commands to run in interactive sessions can go here
    alias ls="eza --icons=always"

    fzf --fish | source
    zoxide init fish | source
end

starship init fish | source

fish_add_path ~/.local/bin


# Added by Antigravity CLI installer
set -gx PATH "/home/evanmm/.local/bin" $PATH
