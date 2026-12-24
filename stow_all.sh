#!/bin/bash

if ! command -v stow >/dev/null 2>&1
then
    echo "GNU stow not found, try installing it." 
    exit
fi

stow --target=${HOME} bash
stow --target=${HOME} scripts
stow --target=${HOME} tmux
stow --target=${HOME} vim
stow --target=${HOME} nvim
