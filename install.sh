#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

FILES=(.bashrc .aliases .gitconfig .tmux.conf)

for f in "${FILES[@]}"; do
    if [ -f "$HOME/$f" ]; then
        cp "$HOME/$f" "$HOME/$f.bak"
        echo "Backed up $f"
    fi
    ln -sf "$DOTFILES_DIR/$f" "$HOME/$f"
    echo "Linked $f"
done

echo "Done!"
