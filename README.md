# Dotfiles

Alacritty, tmux, Zsh, and Neovim configuration for macOS, Ubuntu, and Ubuntu in WSL:

- Catppuccin Mocha terminal colours and JetBrainsMono Nerd Font.
- Tokyo Night Storm tmux status bar at the bottom, with a transparent background.
- Powerlevel10k prompt, syntax highlighting, autosuggestions, and fzf shortcuts.
- Alt-based tmux controls, also available with Command on macOS.
- Catppuccin Neovim with C/C++ and Rust support and matching window controls.

Follow the separate [Neovim setup guide](nvim/README.md) for the editor and its
newer tool requirements. Zsh also retains personal C++ and KLEE helpers that
need their own tools and directories.

## Prerequisites

Use Alacritty **0.14 or newer**, tmux **3.2a or newer**, and Bash **4.2 or newer**
for the tmux theme. Ubuntu 22.04's tmux is sufficient. Its packaged Alacritty is
too old for these TOML files. Use a current [Alacritty release](https://github.com/alacritty/alacritty/releases)
on Windows or macOS, or follow the [Linux installation guide](https://github.com/alacritty/alacritty/blob/master/INSTALL.md).
On WSL, install Alacritty on Windows and the shell tools inside Ubuntu.

Install [JetBrainsMono Nerd Font v3](https://www.nerdfonts.com/font-downloads)
on the machine running Alacritty: Windows for WSL, or the local Linux/Mac desktop.

On Ubuntu, including WSL:

```sh
sudo apt update
sudo apt install zsh tmux git fzf bc gawk jq
```

On macOS with Homebrew:

```sh
brew install zsh tmux git fzf bash bc coreutils gawk gnu-sed jq
brew install --cask alacritty font-jetbrains-mono-nerd-font
```

Keep Homebrew's `bin` directory on `PATH` so the theme finds the newer Bash.
Check with `bash --version`.

## Install the configuration

Clone this repository to a stable location, such as `~/dotfiles`, and run the
following commands from that checkout. In WSL, keep the checkout in Ubuntu's
home directory.

Move any existing destination files or directories to backups before creating
links. On an existing setup, reuse installed dependencies and skip their clone
commands.

Install the shell theme and plugins:

```sh
git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.oh-my-zsh/custom/themes/powerlevel10k
git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
git clone --depth=1 https://github.com/Pilaton/OhMyZsh-full-autoupdate.git ~/.oh-my-zsh/custom/plugins/ohmyzsh-full-autoupdate
git clone https://github.com/tmux-plugins/tpm.git ~/.tmux/plugins/tpm
```

The existing `ohmyzsh-full-autoupdate` plugin updates custom shell plugins and
themes when Oh My Zsh updates.

Link the shell and tmux configuration:

```sh
ln -s "$PWD/zsh/zshrc" ~/.zshrc
ln -s "$PWD/.p10k.zsh" ~/.p10k.zsh
ln -s "$PWD/tmux/tmux.conf" ~/.tmux.conf
```

Run `zsh` to try the shell. To make it your login shell, run
`chsh -s "$(command -v zsh)"` and start a new login session. On macOS, the chosen
shell must be listed in `/etc/shells`.

The shell reads `~/.zprofile` when present. Keep personal PATH settings and
machine-specific additions in `~/.zshrc.local`, which Zsh loads last. fzf uses
`~/.fzf.zsh` when present, otherwise the scripts
from `~/.fzf/shell` or the distro package. For Homebrew fzf without `~/.fzf.zsh`,
add this to `~/.zshrc.local`:

```zsh
source "$(brew --prefix fzf)/shell/completion.zsh"
source "$(brew --prefix fzf)/shell/key-bindings.zsh"
```

Start `tmux`, then press **Alt+A**, release both keys, and press **Shift+I** to
install the theme. Without TPM or the theme, tmux still starts with its default
status bar. Mac users can use **Cmd+A** after configuring Alacritty below.

### Alacritty on Windows with WSL

Open `%APPDATA%\alacritty` in Windows and create it if absent. Back up any existing
`alacritty.toml` and `common.toml`. From this repository's `alacritty/` directory:

1. Copy `common.toml` into that Windows directory.
2. Copy `alacritty.toml` there alongside it.
3. Start Alacritty. It opens the default WSL distribution in its home directory.

Use `wsl --list --verbose` in PowerShell to check the default distribution. Select
Ubuntu with `wsl --set-default <distribution-name>` if needed. The configuration
uses no Windows username or fixed distribution name.

### Alacritty on macOS

Use the macOS entry point and link its shared appearance file beside it:

```sh
mkdir -p ~/.config/alacritty
ln -s "$PWD/alacritty/common.toml" ~/.config/alacritty/common.toml
ln -s "$PWD/alacritty/macos.toml" ~/.config/alacritty/alacritty.toml
```

### Alacritty on native Ubuntu

Use the common configuration directly; Alt already sends the tmux key sequences.

```sh
mkdir -p ~/.config/alacritty
ln -s "$PWD/alacritty/common.toml" ~/.config/alacritty/alacritty.toml
```

## Everyday controls

**Prefix** means **Alt+A**, or **Cmd+A** on macOS, followed by the next key.
On macOS, Command also works in place of Alt for the pane and window shortcuts.

| Keys | Action |
| --- | --- |
| Prefix, `c` | New window in the current directory |
| Prefix, `\` or `\|` | Split left/right in the current directory |
| Prefix, `-` | Split top/bottom in the current directory |
| Alt+`h/j/k/l` | Select a pane |
| Alt+Shift+`h/j/k/l` | Resize a pane |
| Alt+`1`–`5` | Select a window |
| Alt+`n/p` | Next/previous window |
| Prefix, Shift+`n` | Create a named session |
| Prefix, Escape | Enter copy mode |
| `v`, then `y` in copy mode | Select and copy, keeping the scroll position |
| `q` in copy mode | Leave copy mode |
| F12 | Pass keys to an inner tmux; press again to restore the outer tmux |
| Prefix, `r` | Reload tmux configuration |

Mouse selection and copy-mode yanks use Alacritty's clipboard support on all
three platforms. In WSL this writes the Windows clipboard. Use Ctrl+Shift+V to
paste. The shell uses vi editing; fzf supplies Ctrl+R history search and Ctrl+T
file selection.

## Update and recover

Edit the repository files directly. The Unix links read those files, so there is
no copy-back step. After pulling an update, start a new Zsh session, reload tmux
with `tmux source-file ~/.tmux.conf`, and restart Alacritty. On Windows, repeat
the two Alacritty copies after changing those files. Keep the linked checkout
at the same path.

Check the result in Alacritty: the prompt and tmux status bar have readable icons,
Alt+A then `c` creates a window, Alt+`h/j/k/l` selects panes, and copying from tmux
can be pasted into another desktop application. Missing icons usually mean the
Nerd Font is not installed on the Alacritty host. If the status bar is plain,
install the theme with Prefix, Shift+I.

To undo the setup, remove only the links created above and restore your backups.
For Windows Alacritty, restore the saved configuration files. Existing tmux
sessions retain loaded settings; use a new server to verify a clean configuration.

For the separate Vim configuration, link `vim/vimrc` to `~/.vimrc`. Its C++
completion expects `vim/cpp-words` under `~/dotfiles`; adjust that setting if
the checkout lives elsewhere.
