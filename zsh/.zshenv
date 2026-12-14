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

export SHELL_SESSIONS_DISABLE=1

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export EDITOR='nvim'

export PROTOC="$HOME/.local/protoc/bin/protoc"
export PATH="$HOME/.local/protoc/bin:$PATH"

export PATH="$HOME/.grok/bin:$PATH"

export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac

[[ -r "$XDG_CONFIG_HOME/shell/secrets.sh" ]] && . "$XDG_CONFIG_HOME/shell/secrets.sh"

# --- sglang-omni (no Homebrew) FFmpeg libs ---
export DYLD_LIBRARY_PATH="$HOME/.local/sglang-omni/ffmpeg-build/lib${DYLD_LIBRARY_PATH:+:$DYLD_LIBRARY_PATH}"


# Vite+ bin (https://viteplus.dev)
. "/Users/vvvdwbvvv/.config/vite-plus/env"
