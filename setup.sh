#!/bin/bash

# Don't symlink these so don't save work stuff etc on here
echo "Copying .*rc files, not symlinking"
cp $PWD/.bashrc $HOME/.bashrc
cp $PWD/.zshrc $HOME/.zshrc

ln -s $PWD/.config/* $HOME/.config/

ln -s $PWD/nvim $HOME/.config/

ln -s $PWD/.ideavimrc $HOME/.ideavimrc

ln -s $PWD/.tmux.conf $HOME/.tmux.conf

ln -s $PWD/.gitconfig $HOME/.gitconfig

# Install only the theme; leave Pi's local settings and other files alone.
pi_themes_dir="$HOME/.pi/agent/themes"
mkdir -p "$pi_themes_dir" && cp "$PWD/.pi/agent/themes/lilac-crab.json" "$pi_themes_dir/lilac-crab.json" || exit 1

# Add Lilac Crab as a separate iTerm2 profile on macOS.
if [ "$(uname -s)" = "Darwin" ]; then
	iterm_profiles_dir="Library/Application Support/iTerm2/DynamicProfiles"
	iterm_profile="$iterm_profiles_dir/Tidepool - Lilac Crab.json"
	mkdir -p "$HOME/$iterm_profiles_dir" && cp "$PWD/$iterm_profile" "$HOME/$iterm_profile" || exit 1
fi
