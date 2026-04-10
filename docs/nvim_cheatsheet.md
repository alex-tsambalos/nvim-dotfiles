# 🚀 Neovim Plugin Ultimate Cheatsheet

## 🐹 Go (go.nvim) - Power User Commands
- `:GoRun` — Build and run current file.
- `:GoBuild` — Compile current package to check for errors.
- `:GoTest` — Run all tests in current package.
- `:GoTestFunc` — Run only the test under your cursor.
- `:GoTestPkg` — Run tests for the entire current package.
- `:GoAddTag` — Add tags (e.g., `json:"id"`) to struct fields.
- `:GoRmTag` — Remove tags from struct fields.
- `:GoClearTag` — Remove all tags from the struct.
- `:GoIfErr` — Smart-insert `if err != nil` boilerplate.
- `:GoFillStruct` — Automatically populate a struct with default values.
- `:GoFillSwitch` — Generate all cases for a switch statement.
- `:GoImpl` — Generate implementation stubs for an interface.
- `:GoFixPlurals` — Refactor variable names from singular to plural.
- `:GoCmt` — Generate doc comments for the function/type.
- `:GoAlt` — Toggle between the `.go` file and its `_test.go` file.
- `:GoModInit` — Initialize a new `go.mod` file.
- `:GoModTidy` — Run `go mod tidy` to clean up dependencies.
- `:GoGet` — Run `go get` for the package under cursor.
- `:GoFmt` — Format current file (uses `gofumpt` if available).
- `:GoImport` — Add a specific import package.
- `:GoPkgOutline` — Show symbols in the current package in a floating window.
- `:GoCoverage` — Show visual code coverage in the gutter.
- `<leader>gsj` — Add `json` struct tags.
- `<leader>gsy` — Add `yaml` struct tags.
- `<leader>gie` — Insert `if err != nil` boilerplate.
- `<leader>gfs` — Fill a struct literal.
- `<leader>gfv` — Generate switch cases.
- `<leader>gtf` — Run the test function under cursor.
- `<leader>gtp` — Run tests for the current package.
- `<leader>gta` — Run all tests in the current package context.
- `<leader>gdb` — Toggle/add a Go debug breakpoint.
- `<leader>gdd` — Start a Go debug session.
- `<leader>grn` — Rename the symbol under cursor.
- `<leader>gra` — Show code actions for the current cursor position.
- Auto-format on save — Runs `goimports` before writing `*.go` files.
- Go file defaults — Sets real tabs, width 4, and `//` comments for Go buffers.
- Build tag highlighting — Highlights `//go:build` and `// +build` lines per window without stacking duplicate matches.
- Auto LSP keymaps — On `gopls` attach, enables `K`, `gd`, `gD`, `gi`, `gr`, and `<leader>gk` for buffer-local navigation/help.

## 📂 Neo-tree (Neo-tree.nvim) - Advanced Navigation
- `:Neotree toggle` — Open/Close the explorer.
- `:Neotree focus` — Switch focus to the explorer without toggling.
- `:Neotree reveal` — Open explorer and highlight the current file.
- `a` — **Add**: Create file or folder (folders end in `/`).
- `d` — **Delete**: Delete the selected file with confirmation.
- `r` — **Rename**: Rename the selected file.
- `y` — **Copy Name**: Copy filename to clipboard.
- `Y` — **Copy Path**: Copy absolute path to clipboard.
- `x` — **Cut**: Mark file for moving.
- `c` — **Copy**: Mark file for copying.
- `p` — **Paste**: Paste the cut/copied file into current folder.
- `s` — **Split**: Open file in a vertical split.
- `S` — **HSplit**: Open file in a horizontal split.
- `t` — **Tab**: Open file in a new tab.
- `i` — **Info**: Show file permissions, size, and metadata.
- `H` — **Hidden**: Toggle display of dotfiles/ignored files.
- `f` — **Filter**: Live-filter files in the current view.
- `z` — **Close Node**: Collapse the current directory.
- `w` — **Close All**: Collapse all open directories.
- `R` — **Refresh**: Force refresh the file tree.
- `.` — **Set Root**: Change the explorer root to the selected folder.
- `?` — **Help**: Show the full internal keybinding list.

## 🦀 Rust (rustaceanvim) - Highlights
- `:RustLsp hover actions` — Show docs/actions.
- `:RustLsp runnables` — List executables.
- `:RustLsp renderDiagnostic` — Detailed error popup.
- `:RustLsp openDocs` — Open docs.rs
- `:RustLsp joinLines` — Smart-join Rust lines.

## ✍️ Completion & UI
- `<CR>` — Confirm suggestion.
- `<C-Space>` — Trigger menu.
- `:RenderMarkdown toggle` — Visual MD toggle.

