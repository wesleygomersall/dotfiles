#!/bin/bash

sudo apt update && sudo apt upgrade -y

sudo apt install -y \
    git \
    stow \
    vim \
    fzf \
    ripgrep \
    bat

sudo apt autoremove && sudo apt autoclean

# neovim
sudo apt install -y neovim npm
sudo npm i -g bash-language-server pyright
