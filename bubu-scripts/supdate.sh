#!/usr/bin/env bash

sudo pacman -Syu
yay
uv tool upgrade --all
npm install -g @anthropic-ai/sandbox-runtime@latest
echo "Updating locate database..."
sudo updatedb
echo "Updating nvim packages..."
nvim --headless -c ":TSUpdate all" -c qall
nvim --headless -c ":MasonToolsClean" -c qall
nvim --headless -c ":MasonToolsUpdateSync" -c qall
nvim --headless -c ":Lazy update" -c qall
nvim --headless -c ":Lazy sync" -c qall

echo ""
cat "$HOME/Desktop/.gitignore"
echo "DESKTOP"
echo "Update all the git stuff here"
echo "Update the ublock saves"
