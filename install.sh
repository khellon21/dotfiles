#!/bin/bash

echo "Setting up Vim configuration..."

cp vim-config/.vimrc ~/.vimrc
echo "Copied .vimrc to ~/"


if [ ! -d "$HOME/.vim/bundle/Vundle.vim" ]; then
    echo "Installing Vundle..."
    git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim
else
    echo "Vundle is already installed."
fi

echo "Installing plugins..."
vim +PluginInstall +qall

echo "Done!"
