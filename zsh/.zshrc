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

alias cl='clear'
alias l='eza'
alias tree='eza -T -L 2 -I'
alias d='docker'
alias la='lsd -A'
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
alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --grid'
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
