#!/bin/bash

# Don't symlink these so don't save work stuff etc on here
echo "Copying .*rc files, not symlinking"
cp "$PWD/.bashrc" "$HOME/.bashrc"
cp "$PWD/.zshrc" "$HOME/.zshrc"

mkdir -p "$HOME/.config"
ln -s "$PWD"/.config/* "$HOME/.config/"

ln -s "$PWD/nvim" "$HOME/.config/"

ln -s "$PWD/.ideavimrc" "$HOME/.ideavimrc"

ln -s "$PWD/.tmux.conf" "$HOME/.tmux.conf"

ln -s "$PWD/.gitconfig" "$HOME/.gitconfig"

# Install the Pi theme, preferences, and instructions.
bash "$PWD/setup-pi.sh" || exit 1

# Add Lilac Crab as a separate iTerm2 profile on macOS.
if [ "$(uname -s)" = "Darwin" ]; then
	iterm_profiles_dir="Library/Application Support/iTerm2/DynamicProfiles"
	iterm_profile="$iterm_profiles_dir/Tidepool - Lilac Crab.json"
	mkdir -p "$HOME/$iterm_profiles_dir" && cp "$PWD/$iterm_profile" "$HOME/$iterm_profile" || exit 1
fi
