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
  bash btop claude fzf ghostty git hyper karabiner lazydocker lazygit nvim \
  shell tcsh tmux vim wezterm zed zsh
```

Apply them:

```sh
stow --verbose --target="$HOME" \
  bash btop claude fzf ghostty git hyper karabiner lazydocker lazygit nvim \
  shell tcsh tmux vim wezterm zed zsh
```

Remove the links without deleting the files in this repository:

```sh
stow --delete --verbose --target="$HOME" \
  bash btop claude fzf ghostty git hyper karabiner lazydocker lazygit nvim \
  shell tcsh tmux vim wezterm zed zsh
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
bash/.bashrc                       -> ~/.bashrc
fzf/.fzf.bash                      -> ~/.fzf.bash
fzf/.fzf.zsh                       -> ~/.fzf.zsh
tcsh/.tcshrc                       -> ~/.tcshrc
tmux/.tmux.conf                    -> ~/.tmux.conf
vim/.vimrc                         -> ~/.vimrc
vim/.vim/                          -> ~/.vim/
btop/.config/btop/                 -> ~/.config/btop/
wezterm/.config/wezterm/wezterm.lua -> ~/.config/wezterm/wezterm.lua
lazygit/.config/lazygit/config.yml -> ~/.config/lazygit/config.yml
lazydocker/.config/lazydocker/config.yml -> ~/.config/lazydocker/config.yml
karabiner/.config/karabiner/*      -> ~/.config/karabiner/
claude/.claude/settings.json       -> ~/.claude/settings.json
hyper/.hyper.js                    -> ~/.hyper.js
```

`karabiner`, `claude`, `lazygit`, `lazydocker`, and `wezterm` link individual
entries rather than whole directories, so the generated siblings alongside
them (`automatic_backups`, sessions, caches, state files) stay outside this
repository. `vim/.vim/pack/themes/start/base16-vim`
is a submodule; clone with `--recurse-submodules`.

Applications that rewrite their own configuration can replace a symlink with a
regular file. If `~/.config/btop/btop.conf` or `~/.claude/settings.json` stops
being a link, move the file back into its package and re-stow.

## Keeping `$HOME` clean

Tools that would otherwise litter `$HOME` are redirected to XDG paths from
`zsh/.zshenv` and `shell/.profile`: `CARGO_HOME`, `RUSTUP_HOME`, `NVM_DIR`,
`SDKMAN_DIR`, `GVM_ROOT`, `NPM_CONFIG_CACHE`, `DOCKER_CONFIG`, `LESSHISTFILE`,
`SQLITE_HISTORY`. Shell histories go to `$XDG_STATE_HOME`, and `compinit -d`
keeps the completion dump out of `~/.zcompdump`. Adding a tool that writes to
`$HOME` means adding its redirect here, not tolerating the file.

Still unredirected, because no supported environment variable moves them:
`.m2` (Maven artifacts), `.nuget`, `.vscode`, `.claude.json`, `.codex`,
`.oysterun`, `.duckdb`, `.lima`.

Keep secrets, histories, caches, package-manager installations, and generated
state out of this repository. In particular, do not add `.zsh_history`,
`.zsh_sessions`, `.cargo`, `.nvm`, `.sdkman`, `.rustup`, Zed's prompt database,
or the generated contents of `.local`. Shell histories live under
`$XDG_STATE_HOME`. Deliberately unmanaged: `.config/gh` and
`.config/github-copilot` (credentials), `.config/uv`, `.config/jgit`,
`.config/fish/conf.d/uv.env.fish` (installer-generated), `.codex` (secrets and
multi-gigabyte SQLite state), `.fzf` (upstream git clone installed by fzf's
own installer; only the `.fzf.bash`/`.fzf.zsh` rc snippets it writes are
tracked, as the `fzf` package).
