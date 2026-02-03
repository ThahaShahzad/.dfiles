# Dotfiles Repository

This is a GNU Stow managed dotfiles repository located at `~/.dfiles`.

## Overview

This repository contains configuration files for various applications. The configs are stored here and symlinked into `~/.config` using GNU Stow.

## Repository Structure

Each top-level directory represents a "stow package" that maps to `~/.config`:

- **`alacritty/`** - Alacritty terminal emulator configuration
- **`niri/`** - Niri window manager configuration (Wayland tiling compositor)
- **`noctalia/`** - Noctalia theming tool configuration
- **`nvim/`** - Neovim configuration (LazyVim-based setup)

## How Stow Works

The `.stowrc` file configures stow defaults:
- Source directory: `~/.dfiles`
- Target directory: `~/.config`

Each package contains a nested directory structure that mirrors `~/.config`. For example:
```
~/.dfiles/nvim/nvim/       -> ~/.config/nvim/
~/.dfiles/alacritty/alacritty/ -> ~/.config/alacritty/
```

## Important Workflow Rule

**Always edit files in this repository (`~/.dfiles`), NOT in `~/.config`.**

Since `~/.config` contains symlinks pointing to this repo, editing files there would:
1. Actually modify files in this repo (due to symlinks)
2. Make it confusing which is the "source of truth"

### Correct workflow:
1. Edit configuration files directly in `~/.dfiles/<package>/`
2. Run `stow <package>` from the `~/.dfiles` directory to ensure symlinks are correct
3. Or run `stow -R <package>` to restow (remove and recreate symlinks)

### Example:
```bash
# Edit a config file in the repo
nvim ~/.dfiles/nvim/nvim/init.lua

# Ensure symlinks are up to date
cd ~/.dfiles && stow nvim
```

## Setting Up on a New Machine

```bash
git clone <repo-url> ~/.dfiles
cd ~/.dfiles
stow alacritty niri noctalia nvim
```

This will create symlinks in `~/.config` pointing to the files in this repository.
