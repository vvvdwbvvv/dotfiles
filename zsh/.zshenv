[[ -r "$HOME/.profile" ]] && source "$HOME/.profile"

export GVM_ROOT="$XDG_DATA_HOME/gvm"
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"

# macOS Terminal otherwise creates ~/.zsh_sessions.
export SHELL_SESSIONS_DISABLE=1
