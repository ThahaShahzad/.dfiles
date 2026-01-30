# Dotfiles (GNU Stow)

This repo uses GNU Stow to manage configs in `~/.config` from `~/.dfiles`.

## Quick setup on a new machine
```sh
git clone <your-repo-url> ~/.dfiles
cd ~/.dfiles
stow nvim niri fish noctalia
```

## Notes
- Stow defaults are defined in `.stowrc`:
  - `--dir=~/.dfiles`
  - `--target=~/.config`
- Each package mirrors the target tree. Example:
  - `~/.dfiles/nvim/nvim` -> `~/.config/nvim`

