path_prepend() {
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$1:$PATH" ;;
  esac
}

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

export CARGO_HOME="${CARGO_HOME:-$XDG_DATA_HOME/cargo}"
export RUSTUP_HOME="${RUSTUP_HOME:-$XDG_DATA_HOME/rustup}"
export NVM_DIR="${NVM_DIR:-$XDG_DATA_HOME/nvm}"
export SDKMAN_DIR="${SDKMAN_DIR:-$XDG_DATA_HOME/sdkman}"
export GVM_ROOT="${GVM_ROOT:-$XDG_DATA_HOME/gvm}"

export NPM_CONFIG_CACHE="${NPM_CONFIG_CACHE:-$XDG_CACHE_HOME/npm}"
export DOCKER_CONFIG="${DOCKER_CONFIG:-$XDG_CONFIG_HOME/docker}"
export LESSHISTFILE="${LESSHISTFILE:-$XDG_STATE_HOME/less/history}"
export SQLITE_HISTORY="${SQLITE_HISTORY:-$XDG_STATE_HOME/sqlite/history}"

export LANG=en_US.UTF-8
export EDITOR=nvim

export PROTOC="$HOME/.local/protoc/bin/protoc"
export PNPM_HOME="$XDG_DATA_HOME/pnpm"

path_prepend /opt/homebrew/sbin
path_prepend /opt/homebrew/bin
path_prepend "$HOME/.local/protoc/bin"
path_prepend "$HOME/.grok/bin"
path_prepend "$PNPM_HOME/bin"
path_prepend "$CARGO_HOME/bin"
path_prepend "$HOME/.local/bin"

unset -f path_prepend

[ -r "$XDG_CONFIG_HOME/shell/secrets.sh" ] && . "$XDG_CONFIG_HOME/shell/secrets.sh"


# Added by Antigravity CLI installer
export PATH="/Users/vvvdwbvvv/.local/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
. "/Users/vvvdwbvvv/.config/vite-plus/env"
