fzf_theme_opts="\
--color=bg+:#524343
--color=bg:#1a1111
--color=spinner:#f0dede
--color=hl:#ffb4ab
--color=fg:#f0dede
--color=header:#ffb4ab
--color=info:#ffb3b3
--color=pointer:#f0dede
--color=marker:#d7c1c1
--color=fg+:#f0dede
--color=prompt:#ffb3b3
--color=hl+:#ffb4ab
--color=selected-bg:#524343
--color=border:#524343
--color=label:#f0dede"

export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:+$FZF_DEFAULT_OPTS
}$fzf_theme_opts"
