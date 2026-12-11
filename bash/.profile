
# >>> Codex installer >>>
export PATH="/home/evanmm/.local/bin:$PATH"
# <<< Codex installer <<<
if [ -r "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi
