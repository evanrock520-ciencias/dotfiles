set -l fzf_theme_opts "\
--color=bg+:#45483c
--color=bg:#12140d
--color=spinner:#e3e3d8
--color=hl:#ffb4ab
--color=fg:#e3e3d8
--color=header:#ffb4ab
--color=info:#b7d085
--color=pointer:#e3e3d8
--color=marker:#c6c8b9
--color=fg+:#e3e3d8
--color=prompt:#b7d085
--color=hl+:#ffb4ab
--color=selected-bg:#45483c
--color=border:#45483c
--color=label:#e3e3d8"

if set -q FZF_DEFAULT_OPTS[1]; and test -n "$FZF_DEFAULT_OPTS"
    set -Ux FZF_DEFAULT_OPTS "$FZF_DEFAULT_OPTS
$fzf_theme_opts"
else
    set -Ux FZF_DEFAULT_OPTS "$fzf_theme_opts"
end
