#!/bin/bash

set -e
cd "$(dirname "$0")"

packages=(aerospace bat borders btop fastfetch kitty lazygit nvim sketchybar starship tmux zsh)

# homebrew
if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle

# backup
for package in "${packages[@]}"; do
  while read -r item; do
    target="$HOME/${item#"$package"/}"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      mv "$target" "$target.bak"
    fi
  done < <(find "$package" -mindepth 1 -maxdepth 2 ! -name .config ! -name .DS_Store)
done

# stow
stow --restow --target="$HOME" "${packages[@]}"
bat cache --build

# services
brew services start sketchybar
brew services start borders

# rust
rustup default stable
rustup component add rust-analyzer
