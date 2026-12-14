mkdir -p "$XDG_STATE_HOME/zsh" "$XDG_CACHE_HOME/zsh"

fpath=(~/.grok/completions/zsh $fpath)

autoload -Uz compinit
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

HISTSIZE=100000
SAVEHIST=100000
HISTFILE="$XDG_STATE_HOME/zsh/history"
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

if [[ ! -o login ]] && [[ -f ~/.zprofile ]]; then
  source ~/.zprofile
fi

eval "$(zoxide init zsh)"
eval "$(atuin init zsh)"
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Git 圖型目前 (vcs_info) - 顯示格式像 bash
# autoload -Uz vcs_info
# setopt prompt_subst
# zstyle ':vcs_info:git*' formats '%F{0}%K{yellow}  %b %k%F{yellow}%f'
# zstyle ':vcs_info:*' nvcsformats ''
# zstyle ':vcs_info:*' enable git
# zstyle ':vcs_info:*' check-for-changes false
# zstyle ':vcs_info:*' stagedstr ' %F{green}✚%f'
# zstyle ':vcs_info:*' unstagedstr ' %F{red}●%f'

# precmd() {
#     vcs_info
# }

PROMPT='%F{yellow}%n@%m %1~ %f%F{yellow} %# %f'

cat() {
      if [[ -t 1 ]]; then
        pygmentize "$@" | awk '{print NR, $0}' | less -FXR
      else
        command cat "$@"
      fi
    }

export EZA_CONFIG_DIR="$HOME/.config/eza"

eza() {
  if [[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" == "Dark" ]]; then
    EZA_CONFIG_DIR="$HOME/.config/eza/dark" command eza "$@"
  else
    EZA_CONFIG_DIR="$HOME/.config/eza/light" command eza "$@"
  fi
}
alias cdx='codex'
alias me='muse exec'
alias cl='clear'
alias l='eza'
alias tree='eza -T -L 2 -I'
alias d='docker'
alias dcu='docker context use'
#alias la='lsd -A'
alias ..='cd ..'
alias ...='cd ../..'
alias gadd='git add'
alias gc='git commit'
alias gcm='git commit -m'
alias gs='git status'
alias gdiff='git diff'
alias gf='git fetch'
alias gm='git merge'
alias gr='git rebase'
alias gp='git push'
alias gu='git unstage'
alias gco='git checkout'
alias gbr='git branch'
alias ls='eza --group-directories-first'
alias ll='eza -lh --grid --git --time-style relative'
alias cd='z'
alias cp='pbcopy'

[[ -r "$HOME/.zsh/shortcuts.zsh" ]] && source "$HOME/.zsh/shortcuts.zsh"

bindkey '^[[A' atuin-up-search

if [[ -n "$WEZTERM_PANE" ]]; then
  export TERM=wezterm-italic
  export TERMINFO="$HOME/.terminfo"
fi

source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/vvvdwbvvv/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/vvvdwbvvv/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/vvvdwbvvv/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/vvvdwbvvv/google-cloud-sdk/completion.zsh.inc'; fi

# Entire CLI shell completion
autoload -Uz compinit && compinit && source <(entire completion zsh)


# Added by Antigravity CLI installer
export PATH="/Users/vvvdwbvvv/.local/bin:$PATH"

# opencode
export PATH=/Users/vvvdwbvvv/.opencode/bin:$PATH

# Vite+ bin (https://viteplus.dev)
. "/Users/vvvdwbvvv/.config/vite-plus/env"

# >>> ai-notify >>>
# Long-running commands get an AI-written (luna) iTerm2 notification.
# Tune with AI_NOTIFY_MIN_SECONDS (default 30) and AI_NOTIFY_SKIP (space list).
# Set AI_NOTIFY_DISABLE=1 to turn it off.
if [[ -o interactive && -x $HOME/.local/bin/ai-notify ]]; then
  autoload -Uz add-zsh-hook
  zmodload zsh/datetime 2>/dev/null
  typeset -g __ai_notify_start=0 __ai_notify_cmd=""
  __ai_notify_preexec() {
    __ai_notify_start=$EPOCHSECONDS
    __ai_notify_cmd="$1"
  }
  __ai_notify_precmd() {
    local ec=$?
    (( __ai_notify_start > 0 )) || return
    local dur=$(( EPOCHSECONDS - __ai_notify_start ))
    local cmd="$__ai_notify_cmd"
    __ai_notify_start=0; __ai_notify_cmd=""
    [[ -n ${AI_NOTIFY_DISABLE:-} ]] && return
    (( dur >= ${AI_NOTIFY_MIN_SECONDS:-30} )) || return
    local prog="${cmd%% *}"
    local skip=" ${AI_NOTIFY_SKIP:-vim nvim vi nano emacs less more man top htop ssh mosh claude codex muse} "
    [[ "$skip" == *" $prog "* ]] && return
    local session_tty="${TTY:-$(tty)}"
    ( $HOME/.local/bin/ai-notify --exit $ec --secs $dur --cwd "$PWD" \
        --tty "$session_tty" --cmd "$cmd" >/dev/null 2>&1 & )
  }
  add-zsh-hook preexec __ai_notify_preexec
  add-zsh-hook precmd __ai_notify_precmd
fi
# <<< ai-notify <<<
