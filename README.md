# vimrc

Run ```./setup.sh``` first

Run ```./install.sh``` second

## setup.sh
This script is the setting of symlinks, and moving files where they ought to be

It copies the Lilac Crab theme to `~/.pi/agent/themes/lilac-crab.json` without changing your Pi settings. On a fresh setup, select `lilac-crab` under `/settings` → **Theme** in Pi.

On macOS it also installs the **Lilac Crab** dynamic profile, available in iTerm2’s **Profiles** menu. It inherits non-color settings from **Soft Lilac** if installed, or the default profile otherwise. It doesn’t change either profile.

## install.sh
This script is the installing of programs from either scripts (Like Brew, Rustup etc), or through package managers (Brew, npm etc)
