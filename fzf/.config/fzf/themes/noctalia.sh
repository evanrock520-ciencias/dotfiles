fzf_theme_opts="\
--color=bg+:#48454e
--color=bg:#141318
--color=spinner:#e6e1e9
--color=hl:#ffb4ab
--color=fg:#e6e1e9
--color=header:#ffb4ab
--color=info:#cdbdff
--color=pointer:#e6e1e9
--color=marker:#cac4cf
--color=fg+:#e6e1e9
--color=prompt:#cdbdff
--color=hl+:#ffb4ab
--color=selected-bg:#48454e
--color=border:#48454e
--color=label:#e6e1e9"

export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:+$FZF_DEFAULT_OPTS
}$fzf_theme_opts"
