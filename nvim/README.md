# Neovim

LazyVim with Catppuccin Mocha, a transparent background, Oil file browsing,
C/C++ and CMake support, Rust support, and tmux-style window controls. Blink
provides completion and loads the C++ snippets declared in `package.json`.

## Requirements

Run Neovim inside Ubuntu for WSL. Use the same configuration on native Linux
or macOS.

- **Neovim 0.12+** with LuaJIT. The pinned Treesitter plugin requires it.
  Ubuntu 22.04's packaged Neovim is too old; use an official
  [Neovim release](https://github.com/neovim/neovim/releases).
- **tree-sitter CLI 0.26.1+**, a C compiler, `curl`, and `tar` to build parsers.
- **fzf 0.37+**, Git, ripgrep, and fd for file and text search. Ubuntu 22.04's
  packaged fzf works for the shell but is too old for the editor picker. Use a
  current [fzf release](https://github.com/junegunn/fzf/releases).
- `clangd` and `clang-format` for C/C++; CMake for CMake projects.
- A Rust toolchain with `rust-analyzer` and `rustfmt` for Rust projects.
- JetBrainsMono Nerd Font in Alacritty for the UI icons.

Lazygit is optional for the `Space g g` Git interface. Install tools in the
same environment as Neovim: inside Ubuntu for WSL, rather than on Windows.

## Install or update

From the repository root, move any existing `~/.config/nvim` aside, then link
this directory:

```sh
mkdir -p ~/.config
ln -s "$PWD/nvim" ~/.config/nvim
nvim
```

The first launch downloads public plugins and builds syntax parsers. Mason
can also install editor tools under Neovim's data directory. These operations
need network access. Machine-local settings and authentication are not part
of this configuration.

For an existing installation, back up `~/.local/share/nvim` before changing
plugin versions. In Neovim, restore the checked-in versions, update parsers,
and check the installed tools:

```vim
:Lazy restore
:TSUpdate
:checkhealth
```

Wait for each operation to finish, then restart Neovim. A clean clone also
uses `lazy-lock.json` for its initial plugin installation. To deliberately
upgrade plugins, use `:Lazy update` and review the resulting lockfile change.

The fzf installed at `~/.fzf/bin/fzf` is used when present. Otherwise, fzf must
be available on `PATH`. Clipboard access uses Neovim's provider for the current
environment; the shared Alacritty configuration permits terminal clipboard
copy and paste.

## Controls

`Space` is the leader key.

| Keys | Action |
| --- | --- |
| `Space f f` | Find project files |
| `Space /` | Search project text |
| `Space r` | Rename a symbol |
| `-` | Open the parent directory in Oil |
| `Space o` | Open Oil in a floating window |
| `Ctrl+w`, then `\` | Split left/right |
| `Ctrl+w`, then `-` | Split top/bottom |
| `Ctrl+Shift+h/j/k/l` | Move a window border in that direction |
| `Ctrl+Space` in normal/visual mode | Expand syntax selection |
| `]f` / `[f` | Next/previous function |

The resize shortcuts require the matching bindings in `alacritty/common.toml`.
In a terminal buffer, use `Ctrl+\`, then `Ctrl+n` to leave terminal mode; Escape
remains available to terminal applications such as lazygit.

C++ completion includes both `snippets/cp-cpp.json` and
`snippets/cp-global.json`. Add snippet files to `package.json` to make them
available to the completion menu. The clangd configuration looks for
`compile_commands.json` in the project's `build/` directory.

To recover from an upgrade, restore the previous configuration and lockfile,
run `:Lazy restore` and `:TSUpdate`, and restart. Restore the saved data directory
if you also need to revert installed tools or parsers.
