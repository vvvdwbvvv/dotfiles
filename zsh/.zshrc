export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

HISTSIZE=100000
SAVEHIST=100000
HISTFILE="$XDG_STATE_HOME/zsh/history"
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

mkdir -p "$XDG_STATE_HOME/zsh" "$XDG_CACHE_HOME/zsh"

# -d keeps the dump out of ~/.zcompdump.
autoload -Uz compinit
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

autoload -Uz vcs_info
setopt prompt_subst
zstyle ':vcs_info:git*' formats '%F{0}%K{46}  %b %k%F{46}%f'
zstyle ':vcs_info:*' nvcsformats '%F{0}%f'
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes false
zstyle ':vcs_info:*' stagedstr ' %F{green}✚%f'
zstyle ':vcs_info:*' unstagedstr ' %F{red}●%f'

precmd() {
    vcs_info
}

alias d='docker'
alias ll='lsd -lAh'
alias la='lsd -A'

[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"

export JAVA_HOME="/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"
export PATH="$JAVA_HOME/bin:$PATH"

PROMPT='%K{0}%F{15} %~ %f%k${vcs_info_msg_0_} '

[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] &&
  source "$SDKMAN_DIR/bin/sdkman-init.sh"

[[ -s "$GVM_ROOT/scripts/gvm" ]] && source "$GVM_ROOT/scripts/gvm"

[[ -r "$HOME/.local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] &&
  source "$HOME/.local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
eval "$(zoxide init zsh)"
