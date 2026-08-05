case $- in *i*) ;; *) return ;; esac

# Non-login interactive shells never read .bash_profile, so pull the
# environment in here too. Sourcing twice is harmless; skipping it leaves
# HISTFILE unset and bash writes ~/.bash_history.
[[ -z "$XDG_STATE_HOME" && -r "$HOME/.profile" ]] && source "$HOME/.profile"

mkdir -p "$XDG_STATE_HOME/bash"
HISTFILE="$XDG_STATE_HOME/bash/history"
HISTSIZE=100000
HISTFILESIZE=100000

if [[ -r /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh ]]; then
  source /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh
  __powerline_prompt() {
    __git_ps1_branch=$(__git_ps1 '%s')
    if [[ -n "$__git_ps1_branch" ]]; then
      PS1='\[\e[48;5;0m\e[38;5;15m\] \w \[\e[0m\e[38;5;0m\e[48;5;46m\]  ${__git_ps1_branch} \[\e[0m\e[38;5;46m\]\[\e[0m\] '
    else
      PS1='\[\e[48;5;0m\e[38;5;15m\] \w \[\e[0m\e[38;5;0m\]\[\e[0m\] '
    fi
  }
  PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND; }__powerline_prompt"
fi

alias d='docker'
alias ll='lsd -lAh'
alias la='lsd -A'

[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"

# sdkman uses ${var^^}, which macOS's stock bash 3.2 cannot parse.
if ((BASH_VERSINFO[0] >= 4)) && [[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]]; then
  source "$SDKMAN_DIR/bin/sdkman-init.sh"
fi
