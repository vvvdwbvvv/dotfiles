[[ -r ~/.profile ]] && . ~/.profile
. "$HOME/.config/bash/vermgr.bash"

if [[ $- == *i* && -r ~/.bashrc ]]; then
  . ~/.bashrc
fi


# Added by Antigravity CLI installer
export PATH="/Users/vvvdwbvvv/.local/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
. "/Users/vvvdwbvvv/.config/vite-plus/env"
