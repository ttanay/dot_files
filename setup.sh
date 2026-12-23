#!/usr/bin/env bash
set -x

sudo apt update
sudo apt install -y git software-properties-common \
    build-essential \
    vim \
    tmux \
    htop \
    rubygems \
    tree \
    python3 \
    wget \
    gnupg \
    lsb-release \
    python3-pip \
    gawk

# Setup dot files
# Source the repo's .bashrc from ~/.bashrc so edits here apply to new shells
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASHRC_SOURCE_LINE="[ -f \"$DOTFILES_DIR/.bashrc\" ] && . \"$DOTFILES_DIR/.bashrc\""
touch $HOME/.bashrc
grep -qxF "$BASHRC_SOURCE_LINE" $HOME/.bashrc || echo "$BASHRC_SOURCE_LINE" >> $HOME/.bashrc

# Symlink the repo's .tmux.conf so edits here apply directly
ln -sf "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"

# Symlink the repo's herdr config so edits here apply directly
mkdir -p "$HOME/.config/herdr"
ln -sf "$DOTFILES_DIR/herdr/config.toml" "$HOME/.config/herdr/config.toml"

# Symlink the repo's init.vim so nvim config edits land in the repo
mkdir -p "$HOME/.config/nvim"
ln -sf "$DOTFILES_DIR/init.vim" "$HOME/.config/nvim/init.vim"

# Symlink the repo's CLAUDE.md as Claude Code's user-level instructions
mkdir -p "$HOME/.claude"
ln -sf "$DOTFILES_DIR/claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"

# Install vscode
. ./vscode/install.sh
install_vscode

# Install zeal
. ./zeal/install.sh
install_zeal
