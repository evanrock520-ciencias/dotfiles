set -l fzf_theme_opts "\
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

if set -q FZF_DEFAULT_OPTS[1]; and test -n "$FZF_DEFAULT_OPTS"
    set -Ux FZF_DEFAULT_OPTS "$FZF_DEFAULT_OPTS
$fzf_theme_opts"
else
    set -Ux FZF_DEFAULT_OPTS "$fzf_theme_opts"
end
