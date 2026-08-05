export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

export GVM_ROOT="$XDG_DATA_HOME/gvm"
export NVM_DIR="$XDG_DATA_HOME/nvm"
export SDKMAN_DIR="$XDG_DATA_HOME/sdkman"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"
export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
export LESSHISTFILE="$XDG_STATE_HOME/less/history"
export SQLITE_HISTORY="$XDG_STATE_HOME/sqlite/history"

export PATH="$CARGO_HOME/bin:$HOME/.local/bin:$PATH"

# macOS Terminal otherwise creates ~/.zsh_sessions.
export SHELL_SESSIONS_DISABLE=1
