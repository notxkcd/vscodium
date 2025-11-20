#!/usr/bin/env bash

set -e

REPO_DIR="$HOME/dotfiles/vscodium"
VSCODIUM_DIR="/home/shahid/.local/share/dotfiles/.config/VSCodium/User"

echo "[+] Syncing VSCodium dotfiles to GitHub..."

# Create repo folder if missing
mkdir -p "$REPO_DIR"

# Copy config files
cp -v "$VSCODIUM_DIR/settings.json" "$REPO_DIR/"
cp -v "$VSCODIUM_DIR/keybindings.json" "$REPO_DIR/" || true

# Copy snippets if present
if [ -d "$VSCODIUM_DIR/snippets" ]; then
    rm -rf "$REPO_DIR/snippets"
    cp -rv "$VSCODIUM_DIR/snippets" "$REPO_DIR/"
fi

# Export extensions
codium --list-extensions > "$REPO_DIR/extensions-list.txt"

cd "$REPO_DIR"

# Initialize git if needed
if [ ! -d .git ]; then
    echo "[+] Initializing git for the first time..."
    git init
    git remote add origin git@github.com:notxkcd/vscodium.git
    # git remote add https://github.com/notxkcd/vscodium.git
fi

git add .
git commit -m "Sync: $(date '+%Y-%m-%d %H:%M:%S')" || true
git push origin main

echo "[✔] Pushed successfully!"
