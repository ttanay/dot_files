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

# TODO: Script is not idempotent because this is
#   added to the file multiple times
touch $HOME/.tmux.conf
cat .tmux.conf >> $HOME/.tmux.conf

# Install vscode
. ./vscode/install.sh
install_vscode

# Install zeal
. ./zeal/install.sh
install_zeal
