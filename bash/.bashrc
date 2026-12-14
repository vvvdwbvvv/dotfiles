case $- in
  *i*) ;;
  *) return ;;
esac

if [[ -z ${XDG_STATE_HOME-} && -r ~/.profile ]]; then
  . ~/.profile
fi

. "$HOME/.config/bash/vermgr.bash"

mkdir -p "$XDG_STATE_HOME/bash"
HISTFILE="$XDG_STATE_HOME/bash/history"
HISTSIZE=100000
HISTFILESIZE=100000
shopt -s histappend

if [[ -r "$HOME/.local/share/bash-completion/bash_completion" ]]; then
  . "$HOME/.local/share/bash-completion/bash_completion"
fi

[[ -r /Library/Developer/CommandLineTools/usr/share/git-core/git-completion.bash ]] \
  && . /Library/Developer/CommandLineTools/usr/share/git-core/git-completion.bash

[[ -r "$HOME/.grok/completions/bash/grok.bash" ]] \
  && . "$HOME/.grok/completions/bash/grok.bash"

_ZO_DOCTOR=0
eval "$(zoxide init bash)"
eval "$(atuin init bash)"
[ -f ~/.fzf.bash ] && . ~/.fzf.bash

if [[ -r /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh ]]; then
  . /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh
  GIT_PS1_SHOWDIRTYSTATE=1

  __short_pwd() {
    echo "$PWD" | sed -e "s|^$HOME|~|" -e 's|\([^/]\)[^/]*/|\1/|g'
  }

  __custom_prompt() {
    PS1="\[\033[38;5;34m\]$(__short_pwd)$(__git_ps1 " (%s)") $\[\033[0m\] "
  }

  if declare -p precmd_functions >/dev/null 2>&1; then
    precmd_functions+=(__custom_prompt)
  else
    PROMPT_COMMAND="__custom_prompt${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
  fi
fi

alias d='docker'
alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --grid'
alias ..='cd ..'
alias ...='cd ../..'
alias ga='git add'
alias gc='git commit'
alias gcm='git commit -m'
alias gs='git status'
alias gd='git diff'
alias gf='git fetch'
alias gm='git merge'
alias gr='git rebase'
alias gp='git push'
alias gu='git unstage'
alias gco='git checkout'
alias gb='git branch'
alias cd='z'
alias copy='pbcopy'


# Added by Antigravity CLI installer
export PATH="/Users/vvvdwbvvv/.local/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
. "/Users/vvvdwbvvv/.config/vite-plus/env"
