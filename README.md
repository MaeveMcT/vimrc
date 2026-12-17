# vimrc

Run ```./setup.sh``` first

Run ```./install.sh``` second

## setup.sh
This script is the setting of symlinks, and moving files where they ought to be

It installs the Lilac Crab theme and ASCII startup mascot, then applies the preferences from `.pi/agent/settings.json`. Startup shows the mascot without listing loaded skills or extensions. Other Pi settings stay as they are. The global `AGENTS.md` is installed only if you don’t already have one.

You can run `bash setup-pi.sh` on its own. Merging into an existing Pi settings file requires Node.js; on a fresh setup it isn’t needed. Settings go in `~/.pi/agent` unless `PI_CODING_AGENT_DIR` is set.

On macOS it also installs the **Lilac Crab** dynamic profile, available in iTerm2’s **Profiles** menu. It inherits non-color settings from **Soft Lilac** if installed, or the default profile otherwise. It doesn’t change either profile.

## install.sh
This script is the installing of programs from either scripts (Like Brew, Rustup etc), or through package managers (Brew, npm etc)
