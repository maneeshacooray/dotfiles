# dotfiles

Personal config files for macOS (Apple M4) and Arch Linux (Lenovo LOQ, niri on Wayland).

| Tool | Config | Platform |
|------|--------|----------|
| zsh | `.zshrc`, `.zprofile`, `.zshenv` | macOS, Linux |
| bash | `.bashrc`, `.profile` | macOS, Linux |
| fzf | `.fzf.zsh`, `.fzf.bash` | macOS, Linux |
| Neovim | `nvim/` (LazyVim) | macOS, Linux |
| tmux | `tmux/tmux.conf`, `tmux/tmux.conf.local` | macOS, Linux |
| Kitty | `kitty/kitty.conf`, `kitty/themes/` | macOS, Linux |
| btop | `btop/` | macOS, Linux |
| mpv | `mpv/` (Anime4K shaders) | macOS, Linux |
| fastfetch | `fastfetch/` | macOS, Linux |
| neofetch | `neofetch/` | macOS, Linux |
| niri | `niri/` | Linux |
| Noctalia shell | `noctalia/` | Linux |

## Install: macOS

```sh
git clone git@github.com:maneeshacooray/dotfiles.git ~/dotfiles
DOT=~/dotfiles

# zsh / bash / fzf
ln -sf $DOT/.zshrc    ~/.zshrc
ln -sf $DOT/.zprofile ~/.zprofile
ln -sf $DOT/.zshenv   ~/.zshenv
ln -sf $DOT/.bashrc   ~/.bashrc
ln -sf $DOT/.profile  ~/.profile
ln -sf $DOT/.fzf.zsh  ~/.fzf.zsh
ln -sf $DOT/.fzf.bash ~/.fzf.bash

# configs
ln -sf $DOT/nvim     ~/.config/nvim
ln -sf $DOT/tmux     ~/.config/tmux
ln -sf $DOT/kitty    ~/.config/kitty
ln -sf $DOT/btop     ~/.config/btop
ln -sf $DOT/mpv      ~/.config/mpv
ln -sf $DOT/neofetch ~/.config/neofetch
```

Then follow steps 2, 3 and 6 below to install Oh My Zsh, its plugins and TPM.

## Install: Arch Linux

The laptop runs the Ryoku desktop, which writes its own files into `~/.config/kitty`,
`~/.config/tmux` and `~/.config/zsh` (theme colours that follow the wallpaper).
Keep those folders as real directories and link **individual files** into them;
linking the whole folder would make Ryoku write into this repo.

### 1. Packages

```sh
sudo pacman -S --needed zsh tmux kitty neovim fzf fd eza bat zoxide fastfetch \
  wl-clipboard acpi direnv python-poetry imagemagick otf-hermit-nerd
```

`acpi` feeds the tmux battery widget, `wl-clipboard` gives tmux/nvim the
clipboard on Wayland, and `imagemagick` is used by image.nvim.

### 2. Oh My Zsh

Clone it; don't use the install script, it overwrites `~/.zshrc`.

```sh
git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
```

### 3. Theme and plugins

```sh
ZC=~/.oh-my-zsh/custom

git clone --depth=1 https://github.com/spaceship-prompt/spaceship-prompt.git $ZC/themes/spaceship-prompt
ln -s $ZC/themes/spaceship-prompt/spaceship.zsh-theme $ZC/themes/spaceship.zsh-theme

git clone https://github.com/zsh-users/zsh-autosuggestions              $ZC/plugins/zsh-autosuggestions
git clone https://github.com/MichaelAquilina/zsh-you-should-use         $ZC/plugins/you-should-use
git clone https://github.com/fdellwing/zsh-bat                          $ZC/plugins/zsh-bat
git clone https://github.com/Aloxaf/fzf-tab                             $ZC/plugins/fzf-tab
git clone https://github.com/zdharma-continuum/fast-syntax-highlighting $ZC/plugins/fast-syntax-highlighting
```

### 4. Link the configs

```sh
DOT=~/WorkDir/dotfiles

# zsh (back up Ryoku's .zshrc first)
mv ~/.zshrc ~/.zshrc.ryoku.bak
ln -s $DOT/.zshrc    ~/.zshrc
ln -s $DOT/.zshenv   ~/.zshenv
ln -s $DOT/.zprofile ~/.zprofile
ln -s $DOT/.fzf.zsh  ~/.fzf.zsh

# tmux: link files, keep ~/.config/tmux (Ryoku colours live there)
ln -s $DOT/tmux/tmux.conf       ~/.config/tmux/tmux.conf
ln -s $DOT/tmux/tmux.conf.local ~/.config/tmux/tmux.conf.local

# kitty: link files, keep ~/.config/kitty (Ryoku writes current-theme.conf there)
mv ~/.config/kitty/kitty.conf ~/.config/kitty/kitty.conf.ryoku.bak
ln -s $DOT/kitty/kitty.conf ~/.config/kitty/kitty.conf
ln -s $DOT/kitty/themes     ~/.config/kitty/themes

# nvim: Ryoku's starter is replaced entirely
mv ~/.config/nvim ~/.config/nvim.ryoku.bak
ln -s $DOT/nvim ~/.config/nvim
```

### 5. tmux plugins

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

### 6. First run

- **zsh:** open a new terminal (or `exec zsh`). You should see the spaceship 🚀 prompt.
- **tmux:** start `tmux`, then press `Ctrl-a` `Shift-i` to install plugins.
- **kitty:** reload with `Ctrl-Shift-F5`.
- **nvim:** start `nvim` and let lazy.nvim install plugins, then restart it.

### Ryoku integration

On Linux, `.zshrc` also loads these when present:

- `~/.config/ryoku-terminal/env.sh`: `~/.local/bin` first in PATH, `GOBIN`,
  `CARGO_INSTALL_ROOT`, `VISUAL`, fzf using `fd`
- `~/.config/ryoku-terminal/desktop-display.sh`: restores the Wayland display
  in tmux panes so the clipboard keeps working
- `zsh-history-substring-search`: type part of a command, then press Up/Down

`kitty.conf` includes Ryoku's `current-theme.conf` after the repo theme, so terminal colours follow the wallpaper.

### kitty transparency

`kitty.conf` loads `kitty/themes/os-linux.conf` last. Set the Linux opacity and blur there;
macOS uses the theme's values unless you add `os-macos.conf`.

niri can draw its window border as a solid rectangle behind kitty, which hides the wallpaper.
To draw only the outline, add this to `~/.config/niri/user.kdl` (Ryoku never overwrites that file):

```kdl
window-rule {
    match app-id="^kitty$"
    draw-border-with-background false
}
```

### Troubleshooting

- **`[oh-my-zsh] plugin '...' not found`** after `exec zsh` from a Ryoku shell:
  an inherited `ZSH_CUSTOM` pointed elsewhere. `.zshrc` now pins it; open a fresh terminal.
- **nvim: "Too many rounds of missing plugins"**: image.nvim's luarocks build
  failing. `nvim/lua/plugins/magick.lua` sets `build = false` and uses `magick_cli`.

### Rollback

```sh
rm ~/.zshrc && mv ~/.zshrc.ryoku.bak ~/.zshrc
rm ~/.config/kitty/kitty.conf ~/.config/kitty/themes && mv ~/.config/kitty/kitty.conf.ryoku.bak ~/.config/kitty/kitty.conf
rm ~/.config/nvim && mv ~/.config/nvim.ryoku.bak ~/.config/nvim
rm ~/.config/tmux/tmux.conf ~/.config/tmux/tmux.conf.local
```
