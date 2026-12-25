# dotfiles

![screenshot](assets/screenshot00.png)

## What's inside

| Config | Path | Notes |
| --- | --- | --- |
| bash | `.profile`, `.bash_profile`, `.bashrc` | `TERMINAL=kitty`, PATH, aliases, starship prompt |
| X resources | `.Xresources` | DPI 108, cursor theme and size, slight hinting, RGB subpixel antialiasing |
| Neovim | `.config/nvim` | lazy.nvim, LSP + Mason, blink.cmp, treesitter, DAP, Rust tooling |
| i3 | `.config/i3` | gaps, rofi launcher, us/ru layout on Caps Lock |
| i3status-rust | `.config/i3status-rust` | gruvbox-dark bar: CPU, memory, sound, temperature, power menu |
| picom | `.config/picom` | GLX backend, rounded corners, shadows, fading |
| kitty | `.config/kitty` | gruvbox-dark-hard theme, FiraCode Nerd Font |
| fontconfig | `.config/fontconfig` | Ubuntu as sans-serif, FiraCode as monospace, Yagpo Tibetan Uni for Tibetan, slight hinting, RGB subpixel antialiasing |
| GTK 3 | `.config/gtk-3.0/settings.ini` | Orchis-Dark theme, Papirus-Dark icons, Ubuntu 12, slight hinting, RGB subpixel antialiasing |
| tmux | `.config/tmux` | `C-a` prefix, mouse, gruvbox, tpm plugins (resurrect + continuum auto-restore, which-key, vim-tmux-navigator) |

## Dependencies

Core:

- `neovim`, `git`
- `i3`, `i3status-rust`, `picom`, `rofi`, `feh`, `kitty`, `tmux`

Started or bound from the i3 config:

- `pipewire`, `pactl` (volume keys), `pavucontrol` (bar sound block)
- `xfce4-power-manager`, `xfce-polkit`, `xfce4-screenshooter`
- `connman-gtk`, `redshift-gtk`, `libinput-gestures`, `jgmenu`
- `xinput`, `setxkbmap`

Fonts:

- FiraCode Nerd Font
- Font Awesome 6
- Ubuntu
- Inconsolata LGC Nerd Font
- `fonts-croscore-ttf` (Arimo/Tinos/Cousine, metric-compatible with Arial/Times/Courier)
- Noto (`noto-fonts-ttf`)
- Yagpo Tibetan Uni

## Install

```bash
git clone https://github.com/emgyrz/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

`install.sh` symlinks each config into `$HOME`. If something already exists
at the target path, it is renamed to `<name>.bak.<timestamp>` first. Running
the script again is safe: links that are already correct are left alone.

tmux plugins are managed by [tpm](https://github.com/tmux-plugins/tpm) and are
not stored in the repo. On first start tmux clones tpm and installs the
plugins by itself; the theme shows up after restarting tmux.

## Adding a new config

1. Move it into the repo, keeping the path relative to `$HOME`:
   ```bash
   mv ~/.config/foo ~/dotfiles/.config/foo
   ```
2. Add the path to the `LINKS` array in `install.sh`:
   ```bash
   LINKS=(
     ...
     .config/foo
   )
   ```
3. Run `./install.sh` to create the symlink.
