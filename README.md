# Dotfiles

This directory is the source of truth for human-authored configuration.
GNU Stow creates links from each package into `$HOME`.

## Install

Install GNU Stow using your preferred non-Homebrew package manager, or from
GNU's official source distribution. This repository does not invoke a package
manager.

Preview changes from this directory:

```sh
stow --simulate --verbose --target="$HOME" \
  shell bash git ghostty nvim tcsh vim zed zsh
```

Apply them:

```sh
stow --verbose --target="$HOME" \
  shell bash git ghostty nvim tcsh vim zed zsh
```

Remove the links without deleting the files in this repository:

```sh
stow --delete --verbose --target="$HOME" \
  shell bash git ghostty nvim tcsh vim zed zsh
```

## Layout

Each top-level package mirrors paths relative to `$HOME`:

```text
zsh/.zshrc                         -> ~/.zshrc
zsh/.zshenv                        -> ~/.zshenv
git/.gitconfig                     -> ~/.gitconfig
ghostty/.config/ghostty/           -> ~/.config/ghostty/
nvim/.config/nvim/                 -> ~/.config/nvim/
zed/.config/zed/settings.json      -> ~/.config/zed/settings.json
zed/.config/zed/themes/            -> ~/.config/zed/themes/
shell/.profile                     -> ~/.profile
bash/.bash_profile                 -> ~/.bash_profile
tcsh/.tcshrc                       -> ~/.tcshrc
vim/.vimrc                         -> ~/.vimrc
vim/.vim/                          -> ~/.vim/
```

Keep secrets, histories, caches, package-manager installations, and generated
state out of this repository. In particular, do not add `.zsh_history`,
`.zsh_sessions`, `.cargo`, `.nvm`, `.sdkman`, `.rustup`, Zed's prompt database,
or the generated contents of `.local`. Shell histories live under
`$XDG_STATE_HOME`.
