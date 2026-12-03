# Dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level directory is a stow package. `.stowrc` sets `--target=~/.config` and `--no-folding`, so `stow` writes individual file symlinks under `~/.config` and leaves other files in those directories alone.

## Install

```sh
git clone <repo-url> ~/dotfiles
cd ~/dotfiles && ./setup.sh
```

`setup.sh` is idempotent — it installs Oh My Zsh, Powerlevel10k, and zsh-autosuggestions if missing, stows all packages, sets `core.excludesFile`, and bootstraps `ZDOTDIR` in `~/.zshenv`.

`git/git/ignore` links to `~/.config/git/ignore`. It takes effect only after `core.excludesFile` points there.

## Structure

Each package mirrors its `~/.config/<app>/` layout:

```
<package>/<app>/files  ->  ~/.config/<app>/files
```

| Package | Contents |
| ------- | -------- |
| `nvim`  | Neovim config (kickstart-based), plugins in `lua/custom/plugins/`, pinned in `lazy-lock.json` |
| `git`   | Global git ignore patterns |
| `zed`   | Zed editor preferences |
| `yazi`  | Yazi file manager config |
| `rex`   | Placeholder. `README.md` links to the Rex docs; no config is stored here |
| `zsh`   | Zsh config (oh-my-zsh, p10k), requires `ZDOTDIR` bootstrap (see Install) |

## Dependencies

### System

| Tool | Install |
| ---- | ------- |
| [GNU Stow](https://www.gnu.org/software/stow/) | `brew install stow` |
| [Neovim](https://neovim.io/) >= 0.12 | `brew install neovim` |
| [tree-sitter CLI](https://tree-sitter.github.io/) >= 0.26 | `brew install tree-sitter-cli` |

### Zsh

| Tool | Install |
| ---- | ------- |
| [Oh My Zsh](https://ohmyz.sh/) | `sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"` |
| [Powerlevel10k](https://github.com/romkatv/powerlevel10k) | `git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k` |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) | `git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions` |

### Rust

| Tool | Install |
| ---- | ------- |
| [rustup](https://rustup.rs/) | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` |
| rust-analyzer | `rustup component add rust-analyzer` |

Add `rust-analyzer` to every toolchain you use (stable, nightly, etc.).

### Scala

| Tool | Install |
| ---- | ------- |
| [Coursier](https://get-coursier.io/) | `brew install coursier` |

The `cs` binary must be on `PATH` for Neovim Metals.

### Auto-installed by Mason

lua_ls, stylua, codelldb, delve, markdownlint
