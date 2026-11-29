if status is-interactive
    # Commands to run in interactive sessions can go here
    alias ls="eza --icons=always"
    alias hython="/opt/hfs22.0/python/bin/python3.13"

    fzf --fish | source
    zoxide init fish | source
end

starship init fish | source

# opencode
fish_add_path /home/evanmm/.opencode/bin
