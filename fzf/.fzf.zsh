# Setup fzf
# ---------
if [[ ! "$PATH" == */Users/vvvdwbvvv/.fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}/Users/vvvdwbvvv/.fzf/bin"
fi

source <(fzf --zsh)
