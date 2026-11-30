# Dotfiles Configuration Management

This repository contains configuration files for various tools and applications, managed via [GNU Stow](https://www.gnu.org/software/stow/) to create symlinks in `~/.config/`.

## Install

```sh
cd ~/dotfiles
stow .
git config --global core.excludesFile ~/.config/git/ignore
```

`.stowrc` sets the Stow target to `~/.config`. Each top-level directory is one package, so `nvim/init.lua` links to `~/.config/nvim/init.lua` and `zed/settings.json` links to `~/.config/zed/settings.json`. Stow will not replace a real directory that already exists at the target; move that directory aside before installing the package.

`git/ignore` is the global Git exclude file. It takes effect only after `core.excludesFile` points at `~/.config/git/ignore`.

## Dependencies

### System (Homebrew)

| Tool | Install | Used by |
|------|---------|---------|
| [Neovim](https://neovim.io/) ≥ 0.12 | `brew install neovim` | nvim config |
| [GNU Stow](https://www.gnu.org/software/stow/) | `brew install stow` | symlink management |
| [tree-sitter CLI](https://tree-sitter.github.io/) ≥ 0.26 | `brew install tree-sitter-cli` | nvim treesitter parser compilation |
| [git](https://git-scm.com/) | usually pre-installed on macOS/Linux | git exclude file |
| [Coursier](https://get-coursier.io/) | `brew install coursier` | nvim Metals (Scala LSP). The `cs` binary must be on `PATH` |

Mason, started by the Neovim config, installs `lua_ls`, `stylua`, `markdownlint`, `codelldb`, and `delve` on first launch.

### Rust (rustup)

| Tool | Install | Used by |
|------|---------|---------|
| [rustup](https://rustup.rs/) | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` | Rust toolchain management |
| rust-analyzer | `rustup component add rust-analyzer` | nvim LSP (via rustaceanvim) |

> Add `rust-analyzer` to every toolchain you use (stable, nightly, etc.).

## Repository Structure

```
dotfiles/
├── README.md              # This file
├── .gitignore             # Local ignore patterns for git
├── .stowrc                # Stow target (~/.config)
├── git/                   # Global git exclude file
│   └── ignore             # Patterns to exclude from every repo
├── nvim/                  # Neovim Lua configuration
│   ├── init.lua           # Primary configuration file
│   ├── lazy-lock.json     # Pinned plugin commits
│   └── lua/custom/plugins/*.lua
├── zed/                   # Zed editor settings
│   └── settings.json
└── yazi/                  # File manager configuration
    └── yazi.toml
```

## Best Practices

### Security

This repository follows security best practices:

- ✅ **No secrets**: No passwords, API keys, tokens, or credentials are committed
- ✅ **Sanitized configs**: User-specific data (like GitHub usernames) is excluded from public repos
- ⚠️ **Local-only configs**: Some configurations in `~/.config/` may contain private data not tracked here

### Git Workflow

This repository uses GNU Stow for symlink management:

1. **Clone**: `git clone <repo-url> ~/dotfiles`
2. **Install**: `cd ~/dotfiles && stow .`
3. **Git excludes**: `git config --global core.excludesFile ~/.config/git/ignore`
4. **Update**: Edit files in the repo. Run `stow .` again after adding a package
5. **Rollback**: Use git to restore a previous commit if needed

### Project-Specific Configs

Project-specific configurations (like `.claude/settings.local.json`) are excluded from the repository via `.gitignore` and from other repositories via `git/ignore`. These should be managed locally.

## Maintenance

- Keep this repository clean by removing unused directories
- Regularly update dependencies in the README.md table
- Document any changes to help future maintainers understand your setup

---

*Last updated: 2026-11-18*
