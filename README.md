<h1 align="center">  
 >_ Neovim Dotfiles
</h1>
<p align="center">
  <img alt="Neovim" src="https://img.shields.io/badge/Neovim-config-57A143?logo=neovim&logoColor=white">
  <img alt="Lua" src="https://img.shields.io/badge/Lua-powered-2C2D72?logo=lua&logoColor=white">
  <img alt="Go" src="https://img.shields.io/badge/Go-friendly-00ADD8?logo=go&logoColor=white">
  <img alt="Rust" src="https://img.shields.io/badge/Rust-ready-000000?logo=rust&logoColor=white">
</p>

A personal Neovim setup built for a clean UI, fast navigation, and a comfortable workflow for **Go**, **Rust**, **Markdown**, and everyday editing.

This config keeps things simple: a single `init.lua`, a curated plugin list, sane defaults, and a built-in cheatsheet you can open directly inside Neovim.

<p align="center">
  <img src="docs/images/dashboard.png" alt="Neovim dashboard" width="900">
</p>

## Highlights

- 🎨 **Catppuccin** theme with Treesitter and LSP integrations
- 🏠 **Dashboard** start screen with quick actions
- 🌲 **Neo-tree** file explorer with file operations support
- 🔎 **Treesitter** syntax highlighting for modern language support
- ⚙️ **lazy.nvim** plugin management with automatic bootstrap
- 🧠 **Mason** for managing external editor tooling
- 🦀 **Rust** support via `rustaceanvim`
- 🐹 **Go-first workflow** with `go.nvim`, `gopls`, formatting, test helpers, and DAP integration
- 📝 **Markdown rendering** inside Neovim
- 📋 **Floating cheatsheet overlay** available with `<F5>`

## Included Tooling

### UI / Navigation
- `catppuccin/nvim`
- `dashboard-nvim`
- `lualine.nvim`
- `neo-tree.nvim`
- `nvim-web-devicons`
- `nvim-telescope`

### Language / Editing
- `nvim-treesitter`
- `nvim-cmp`
- `LuaSnip`
- `mason.nvim`
- `render-markdown.nvim`

### Language-specific
- `mrcjkb/rustaceanvim`
- `ray-x/go.nvim`
- `nvim-dap`
- `nvim-dap-ui`

## Go Workflow

This setup is especially friendly for Go development:

- Go codelens support is expected to work with Neovim `v0.12+`
- `gopls` is configured with extra analyses and inlay hints
- `gofumpt`-style formatting is enabled
- `goimports` runs automatically on save for `*.go`
- common test, debug, tag, and refactor helpers are mapped
- build tags are highlighted automatically
- Go buffers use tabs with width `4`

### Useful Go mappings

| Mapping | Action |
| --- | --- |
| `<leader>gtf` | test function under cursor |
| `<leader>gtp` | test current package |
| `<leader>gta` | run Go tests |
| `<leader>gdb` | toggle Go breakpoint |
| `<leader>gdd` | start Go debug session |
| `<leader>gsj` | add JSON struct tags |
| `<leader>gsy` | add YAML struct tags |

## Rust Workflow

Rust support is intentionally lightweight and modern through `rustaceanvim`, giving you quick access to hover actions, runnables, diagnostics, and docs without a lot of extra glue code.

## Cheatsheet

This repo includes `nvim_cheatsheet.md` for quick command reference.

Inside Neovim you can open it by pressing `F5`, or with:

```vim
:Cheatsheet
```

## Installation

Clone this repo into your Neovim config directory:

```bash
git clone <your-repo-url> ~/.config/nvim
```

Then start Neovim:

```bash
nvim
```

On first launch, `lazy.nvim` bootstraps itself automatically and installs the configured plugins.

## Recommended Requirements

This config targets **Neovim v0.12+**.

Neovim `v0.12` is recommended because the Go setup uses modern LSP/codelens APIs required by current `go.nvim` versions. Older Neovim versions may fail when Go codelens support is enabled.

- `git`
- `go` + `gopls` for Go development
- `rustup` / Rust toolchain for Rust development
- a Nerd Font for icons

> Note: plugin installation is handled by `lazy.nvim`, and external editor tools can be managed through Mason where applicable.
```

## Philosophy

- Keep the setup understandable
- Prefer practical plugins over plugin sprawl
- Make Go development feel first-class
- Keep a nice UI without turning Neovim into a maze
- Put useful commands close at hand

## Updating Plugins

Inside Neovim:

```vim
:Lazy update
```

## Notes

This is a personal config, so it reflects personal defaults and workflow choices. If you fork it, you’ll probably want to tweak keymaps, installed tools, and language support to match your own setup.
