if [[ -r /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh ]]; then
  source /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh
  __powerline_prompt() {
    __git_ps1_branch=$(__git_ps1 '%s')
    if [[ -n "$__git_ps1_branch" ]]; then
      PS1='\[\e[48;5;0m\e[38;5;15m\] \w \[\e[0m\e[38;5;0m\e[48;5;46m\]  ${__git_ps1_branch} \[\e[0m\e[38;5;46m\]\[\e[0m\] '
    else
      PS1='\[\e[48;5;0m\e[38;5;15m\] \w \[\e[0m\e[38;5;0m\]\[\e[0m\] '
    fi
  }
  PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND; }__powerline_prompt"
fi

alias d='docker'
alias ll='lsd -lAh'
alias la='lsd -A'
