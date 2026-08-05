# Interactive setup, including HISTFILE, lives in .bashrc so that non-login
# shells get it too.
[[ -r "$HOME/.profile" ]] && source "$HOME/.profile"
[[ -r "$HOME/.bashrc" ]] && source "$HOME/.bashrc"
