fzf_theme_opts="\
--color=bg+:#42474e
--color=bg:#101418
--color=spinner:#e0e2e8
--color=hl:#ffb4ab
--color=fg:#e0e2e8
--color=header:#ffb4ab
--color=info:#99ccfa
--color=pointer:#e0e2e8
--color=marker:#c2c7ce
--color=fg+:#e0e2e8
--color=prompt:#99ccfa
--color=hl+:#ffb4ab
--color=selected-bg:#42474e
--color=border:#42474e
--color=label:#e0e2e8"

export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS:+$FZF_DEFAULT_OPTS
}$fzf_theme_opts"
