#!/usr/bin/env bash
set -euo pipefail

ZSH_DIR="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_CUSTOM_DIR="${ZSH_CUSTOM:-$ZSH_DIR/custom}"

# Oh My Zsh
if [[ ! -d "$ZSH_DIR" ]]; then
  echo "Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
  echo "Oh My Zsh already installed."
fi

# Powerlevel10k
if [[ ! -d "$ZSH_CUSTOM_DIR/themes/powerlevel10k" ]]; then
  echo "Installing Powerlevel10k..."
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM_DIR/themes/powerlevel10k"
else
  echo "Powerlevel10k already installed."
fi

# zsh-autosuggestions
if [[ ! -d "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions" ]]; then
  echo "Installing zsh-autosuggestions..."
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions"
else
  echo "zsh-autosuggestions already installed."
fi

# Stow packages
echo "Stowing packages..."
cd "$(dirname "$0")"
stow nvim git zed yazi rex zsh

# Git global ignore
git config --global core.excludesFile ~/.config/git/ignore

# Bootstrap ZDOTDIR
if ! grep -q ZDOTDIR ~/.zshenv 2>/dev/null; then
  echo "Writing ZDOTDIR bootstrap to ~/.zshenv..."
  cat > ~/.zshenv <<'EOF'
export ZDOTDIR="$HOME/.config/zsh"
[[ -f "$ZDOTDIR/.zshenv" ]] && . "$ZDOTDIR/.zshenv"
EOF
else
  echo "~/.zshenv already bootstraps ZDOTDIR."
fi

echo "Done. Open a new terminal to pick up the changes."
