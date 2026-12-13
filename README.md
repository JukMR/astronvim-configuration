# AstroNvim Template

> **ARCHIVED (Dec 2026):** This config moved to the
> [dotfiles repo](https://github.com/JuKMR/dotfiles) at
> `stow/profiles/desktop/nvim/.config/nvim` (with `.config/nvim-vscode`
> alongside it), deployed via GNU Stow. It now tracks AstroNvim v7 on
> Neovim 0.13. This repository is a frozen snapshot — do not edit here;
> make changes in dotfiles.

**NOTE:** This is for AstroNvim v6+

A template for getting started with [AstroNvim](https://github.com/AstroNvim/AstroNvim)

## 🛠️ Installation

#### Make a backup of your current nvim and shared folder

```shell
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

#### Clone the repository

```shell
git clone git@github.com:JukMR/astrovim_configuration.git ~/.config/nvim
```

#### Start Neovim

```shell
nvim
```

## Keybindings Reference

Custom keybindings are organized across two files:

| File | Style | When to use |
|---|---|---|
| `lua/mapping.lua` | `astrocore opts.mappings` | **Best place** — AstroNvim-native, supports which-key descriptions, grouped keys |
| `lua/shared/mappings.lua` | Raw `vim.keymap.set` | For mappings that should work regardless of AstroNvim (e.g., VSCode) |

See `:help astrocore-mappings` for details on the AstroNvim mapping format.

## Package Managers

| Manager | What it installs | Example |
|---|---|---|
| `:Lazy` | Neovim plugins (`.lua` files) | `nvim-treesitter`, `blink.cmp`, `neo-tree.nvim` |
| `:Mason` | External binaries (executables) | `lua-language-server`, `ty`, `stylua` |

- **`:Lazy`** — for Neovim features (UI, keybindings, file explorer, completion engine)
- **`:Mason`** — for language servers, formatters, linters, debuggers (anything that runs as a separate process)

## Where config lives (pointer note)

The old inactive AstroNvim template files (`lua/plugins/{astrocore,astroui,user,treesitter,none-ls}.lua` and `lua/polish.lua`, each starting with `if true then return {} end`) were removed — editing them did nothing. Their defaults come from the upstream AstroNvim/AstroCore specs and astrocommunity packs. Customize via the active files instead: `lua/options.lua` (AstroCore options/autocmds), `lua/mapping.lua`, `lua/plugins/astrolsp.lua`, `lua/plugins/mason.lua`, `lua/community.lua`, `lua/shared/mappings.lua`, `lua/user_plugins/`.

VSCode-Nvim does **not** use this config: VSCode's settings point `vscode-neovim` at `~/.config/nvim-vscode/init.lua` (in the dotfiles repo), a minimal config sharing only `lua/shared/mappings.lua`. The old VSCode stub/theme-changer/plugin-whitelist in this repo was therefore dead code and was removed.

Custom behaviour worth knowing:

- **Line width 120 everywhere** (`textwidth`/`colorcolumn` in `lua/options.lua`, Ruff `lineLength = 120` in `lua/plugins/astrolsp.lua`, StyLua `column_width = 120` in `.stylua.toml`) — unless a project pins its own (a project `ruff.toml`/`pyproject.toml` wins over the Ruff LSP setting).
- **Python**: `ty` (types) + Ruff (lint/format via LSP), from the `python.base`/`python.ty`/`python.ruff` packs in `lua/community.lua`. No basedpyright/black/isort.
- **`<Leader>c` copies to the system clipboard** (normal + visual), replacing Astro's close-buffer key. `<Leader>w` saves, `<Leader>W` saves without formatting. Close buffers with `<Leader>bd`/`bc`/`bC` instead.
- **`<C-q>` safe-quits everything** (`confirm qall`, prompts on unsaved buffers) and **`<C-S-q>` force-quits everything** (`qall!`, discards changes) — replacing Astro's `<C-Q>` = `q!`. Needs a terminal that distinguishes Ctrl+Shift+Q (kitty protocol); legacy terminals may send both chords as plain Ctrl+Q.
- Trailing whitespace is trimmed on save by an autocmd in `lua/options.lua` (skips Markdown and large buffers).
