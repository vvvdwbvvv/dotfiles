export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

export CARGO_HOME="${CARGO_HOME:-$XDG_DATA_HOME/cargo}"
export RUSTUP_HOME="${RUSTUP_HOME:-$XDG_DATA_HOME/rustup}"
export PATH="$CARGO_HOME/bin:$HOME/.local/bin:$PATH"

export NVM_DIR="${NVM_DIR:-$XDG_DATA_HOME/nvm}"
export SDKMAN_DIR="${SDKMAN_DIR:-$XDG_DATA_HOME/sdkman}"
