#!/bin/bash

sudo apt update && sudo apt upgrade -y

sudo apt install \
    git \
    stow \
    vim \
    fzf \
    ripgrep \
    bat

sudo apt autoremove && sudo apt autoclean
