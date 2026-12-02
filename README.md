# Dotfiles

A snapshot of my WSL setup, useful as a starting point for recreating the look and workflow on another machine. Review the configs before installing: some shortcuts and tools are personal preferences.

## Look and feel

- **Terminal:** `alacritty/alacritty.toml` uses Catppuccin Mocha and JetBrainsMono Nerd Font, size 12. The checked-in config matches the Windows-side Alacritty config on this machine.
- **Shell:** `zsh/zshrc` uses Oh My Zsh and Powerlevel10k; `.p10k.zsh` contains the prompt layout. It also uses several Oh My Zsh plugins and optionally fzf.
- **Neovim:** `nvim/` is a LazyVim setup using Catppuccin Mocha with a transparent background, so it takes its background from the terminal. `lazy-lock.json` records plugin revisions.
- **Vim:** `vim/vimrc` has matching dark-terminal interface colors, Vim-style navigation, and C++ completion using `vim/cpp-words`.
- **tmux:** `tmux/tmux.conf` has a top status bar, an Alt+A prefix, and Alt-based pane and window navigation.

## Adapting to another machine

Install a Nerd Font and the relevant applications first. Put the Alacritty config in the location used by your platform, copy or link `nvim/` to `~/.config/nvim`, `vim/vimrc` to `~/.vimrc`, `tmux/tmux.conf` to `~/.tmux.conf`, `zsh/zshrc` to `~/.zshrc`, and `.p10k.zsh` to `~/.p10k.zsh`. Back up existing configs first. Install Oh My Zsh, Powerlevel10k and the listed shell plugins separately.

The Alacritty config starts `wsl.exe` with Ubuntu; replace the shell configuration on other platforms. The tmux clipboard bindings invoke `pbcopy`, which needs an appropriate clipboard command or wrapper on Linux/WSL. Some tmux terminal features require a sufficiently recent tmux. The Vim C++ completion file is currently expected at `~/dotfiles/vim/cpp-words`, so adjust that path if the repository lives elsewhere.

The shell config loads `~/.zprofile` if present and `~/.zshrc.local` for optional machine-specific settings. KLEE and competitive-programming helpers refer to local tools and directories; adapt or remove them as needed. The Neovim `snippets/` directory includes competitive-programming snippets and a corrected VS Code-style manifest; enable a compatible snippet loader if you want to use them.
