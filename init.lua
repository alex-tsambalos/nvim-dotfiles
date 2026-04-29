local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    print("Bootstrapping lazy.nvim...")
    -- Use an explicit table for the command to avoid shell escaping issues
            local out =
            vim.fn.system(
            {
                "git",
                "clone",
                "--filter=blob:none",
                "--branch=stable",
                "https://github.com/folke/lazy.nvim.git",
                lazypath
            }
        )

        -- If the command failed, print the error so you can see why
        if vim.v.shell_error ~= 0 then
            vim.api.nvim_echo(
                {
                    {"Failed to clone lazy.nvim:\n", "ErrorMsg"},
                    {out, "WarningMsg"},
                    {"\nPress any key to exit..."}
                },
                true,
                {}
            )
            vim.fn.getchar()
            os.exit(1)
        end
    end

    vim.opt.rtp:prepend(lazypath)

    require("lazy").setup(
        {
            -- Theme
            {
                "catppuccin/nvim",
                name = "catppuccin",
                priority = 1000,
                config = function()
                    require("catppuccin").setup(
                        {
                            integrations = {
                                treesitter = true,
                                native_lsp = {
                                    enabled = true,
                                    underlines = {
                                        errors = {"undercurl"},
                                        hints = {"undercurl"},
                                        warnings = {"undercurl"},
                                        information = {"undercurl"}
                                    }
                                },
                                cmp = true,
                                gitsigns = true,
                                nvimtree = true
                            }
                        }
                    )
                    vim.cmd.colorscheme("catppuccin-mocha") -- Or latte, frappe, macchiato
                end
            },
	            {
	                "nvimdev/dashboard-nvim",
	                event = "VimEnter",
	                dependencies = {{"nvim-tree/nvim-web-devicons"}},
	                config = function()
	                    local config_dir = vim.fn.stdpath("config")

	                    require("dashboard").setup(
	                        {
	                            theme = "hyper",
	                            config = {
	                                project = {
	                                    enable = true
	                                },
	                                mru = {
	                                    enable = true
	                                },
	                                header = {
	                                    "",
	                                    " █████   █████          ████  ████                  █████   ███   █████                    ████      █████ ███",
	                                    "░░███   ░░███          ░░███ ░░███                 ░░███   ░███  ░░███                    ░░███     ░░███ ░███",
	                                    " ░███    ░███   ██████  ░███  ░███   ██████         ░███   ░███   ░███   ██████  ████████  ░███   ███████ ░███",
	                                    " ░███████████  ███░░███ ░███  ░███  ███░░███        ░███   ░███   ░███  ███░░███░░███░░███ ░███  ███░░███ ░███",
	                                    " ░███░░░░░███ ░███████  ░███  ░███ ░███ ░███        ░░███  █████  ███  ░███ ░███ ░███ ░░░  ░███ ░███ ░███ ░███",
	                                    " ░███    ░███ ░███░░░   ░███  ░███ ░███ ░███         ░░░█████░█████░   ░███ ░███ ░███      ░███ ░███ ░███ ░░░ ",
	                                    " █████   █████░░██████  █████ █████░░██████   ██       ░░███ ░░███     ░░██████  █████     █████░░████████ ███",
	                                    "░░░░░   ░░░░░  ░░░░░░  ░░░░░ ░░░░░  ░░░░░░   ██         ░░░   ░░░       ░░░░░░  ░░░░░     ░░░░░  ░░░░░░░░ ░░░ ",
	                                    "                                            ░░                                                                ",
	                                    "                                                                                                              ",
	                                    "",
	                                },
	                                shortcut = {
	                                    { desc = "󰊳 Update", group = "@property", action = "Lazy update", key = "u" },
	                                    {
	                                        icon = " ",
	                                        icon_hl = "@variable",
	                                        desc = "Files",
	                                        group = "Label",
	                                        action = "Telescope find_files",
	                                        key = "f",
	                                    },
	                                    {
	                                        desc = "󰈙 Commands",
	                                        group = "DiagnosticHint",
	                                        action = "Telescope commands",
	                                        key = "a",
	                                    },
	                                    {
	                                        desc = " dotfiles",
	                                        group = "Number",
	                                        action = "Telescope find_files cwd=" .. vim.fn.fnameescape(config_dir),
	                                        key = "d",
	                                    },
	                                },
	                            },
	                        }
	                    )
	                end,
	            },
	            {
	                "nvim-telescope/telescope.nvim",
	                cmd = "Telescope",
	                dependencies = {"nvim-lua/plenary.nvim"},
	                config = function()
	                    require("telescope").setup({})
	                end
	            },
        -- Swiss Army Knife for Rust
        {
            "mrcjkb/rustaceanvim",            version = "^8",
            lazy = false
        },
        -- The App Store for LSPs i.e rust-analyzer etc
        {
            "williamboman/mason.nvim",
            opts = {}
        },
        -- Lua line
        {
            "nvim-lualine/lualine.nvim",
            dependencies = {"nvim-tree/nvim-web-devicons"}
        },
        -- Better Syntax Highlighting
        {
            "nvim-treesitter/nvim-treesitter",
            build = ":TSUpdate",
            config = function()
                -- We use pcall (protected call) to prevent the "module not found" error from crashing Neovim
                local ok, configs = pcall(require, "nvim-treesitter.configs")
                if not ok then
                    return
                end

                configs.setup(
                    {
                        ensure_installed = {"rust", "lua", "vim", "vimdoc", "query", "go"},
                        highlight = {enable = true}
                    }
                )
            end
        },
        {
            "nvim-neo-tree/neo-tree.nvim",
            branch = "v3.x",
            dependencies = {
                "nvim-lua/plenary.nvim",
                "MunifTanjim/nui.nvim",
                "nvim-tree/nvim-web-devicons"
            },
            config = function()
                local ok, configs = pcall(require, "neo-tree.configs")
                if not ok then
                    return
                end
                configs.setup(
                    {
                        filesystem = {
                            follow_current_file = {
                                enabled = true, -- This will find and focus the file in the active buffer
                                leave_dirs_open = false -- `false` closes auto-opened dirs when you move to a new file
                            },
                            filtered_items = {
                                visible = true, -- Shows filtered items by default
                                hide_dotfiles = false,
                                hide_gitignored = false,
                                hide_hidden = false
                            },
                            use_libuv_file_watcher = true, -- This enables OS-level file watching
                            bind_to_cwd = true,
                            group_empty_dirs = false
                        },
                        source_selector = {
                            winbar = true,
                            sources = {
                                {source = "filesystem", display_name = "    Files "},
                                {source = "buffers", display_name = "    Open "},
                                {source = "git_status", display_name = "    Git "}
                            }
                        }
                    }
                )
            end,
            lazy = false -- neo-tree will lazily load itself
        },
        {
            "antosha417/nvim-lsp-file-operations",
            dependencies = {
                "nvim-lua/plenary.nvim",
                "nvim-neo-tree/neo-tree.nvim" -- makes sure that this loads after Neo-tree.
            },
            config = function()
                require("lsp-file-operations").setup()
            end
        },
        -- Go Support
        {
            "ray-x/go.nvim",
            dependencies = {
                -- optional packages
                "ray-x/guihua.lua",
                "neovim/nvim-lspconfig",
                "nvim-treesitter/nvim-treesitter",
                "mfussenegger/nvim-dap",
                "rcarriga/nvim-dap-ui"
            },
            config = function()
                local capabilities = vim.lsp.protocol.make_client_capabilities()

                pcall(function()
                    capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)
                end)

                require("go").setup(
                    {
                        -- Let go.nvim create and register the gopls client.
                        lsp_cfg = {
                            capabilities = capabilities
                        },
                        -- Prefer gofumpt-compatible formatting rules.
                        lsp_gofumpt = true,
                        -- Enable formatting through the LSP integration.
                        lsp_document_formatting = true,
                        -- Show inline type/parameter hints in Go buffers.
                        lsp_inlay_hints = {
                            enable = true
                        },
                        -- Enable Delve debugging support.
                        dap_debug = true,
                        -- Use custom mappings instead of go.nvim defaults.
                        dap_debug_keymap = false,
                        -- Open the DAP UI automatically during debug sessions.
                        dap_debug_gui = true,
                        -- Use the standard Go test runner.
                        test_runner = "go",
                        -- Run commands and tests in a floating terminal window.
                        run_in_floaterm = true,
                        -- Forward diagnostics nicely to trouble.nvim when present.
                        trouble = true,
                        -- Enable snippet integration when LuaSnip is installed.
                        luasnip = true,
                        -- Tune how diagnostics appear in the editor.
                        diagnostic = {
                            hdlr = true,
                            underline = true,
                            virtual_text = {spacing = 2, prefix = "●"},
                            signs = true,
                            update_in_insert = false
                        },
                        lsp_gopls = {
                            settings = {
                                gopls = {
                                    -- Format with gofumpt's stricter style rules.
                                    gofumpt = true,
                                    -- Run staticcheck analyzers for deeper correctness checks.
                                    staticcheck = true,
                                    -- Enable semantic highlighting from gopls tokens.
                                    semanticTokens = true,
                                    -- Offer completion items for packages not imported yet.
                                    completeUnimported = true,
                                    -- Insert function argument placeholders during completion.
                                    usePlaceholders = true,
                                    analyses = {
                                        -- Catch shadowed variable declarations.
                                        shadow = true,
                                        -- Warn about parameters that are never used.
                                        unusedparams = true,
                                        -- Warn when writes never affect program behavior.
                                        unusedwrite = true,
                                        -- Suggest modern any usage where appropriate.
                                        useany = true,
                                        -- Detect impossible or risky nil comparisons/flows.
                                        nilness = true,
                                        -- Report variables that are declared but unused.
                                        unusedvariable = true,
                                        -- Enforce Go naming conventions from staticcheck.
                                        ST1003 = true,
                                        -- Suggest De Morgan simplifications.
                                        QF1001 = true,
                                        -- Suggest simplifying untagged switch statements.
                                        QF1002 = true,
                                        -- Usually too noisy for daily work, so leave it off.
                                        fieldalignment = false
                                    },
                                    hints = {
                                        -- Show inferred types on variable assignments.
                                        assignVariableTypes = true,
                                        -- Show field names in composite literals.
                                        compositeLiteralFields = true,
                                        -- Show inferred composite literal types.
                                        compositeLiteralTypes = true,
                                        -- Show resolved constant values inline.
                                        constantValues = true,
                                        -- Show type parameters in generic function calls.
                                        functionTypeParameters = true,
                                        -- Show parameter names at call sites.
                                        parameterNames = true,
                                        -- Show inferred types for range loop variables.
                                        rangeVariableTypes = true
                                    },
                                    codelenses = {
                                        -- Expose GC detail actions from gopls.
                                        gc_details = true,
                                        -- Show generate actions for //go:generate directives.
                                        generate = true,
                                        -- Show cgo regeneration actions when relevant.
                                        regenerate_cgo = true,
                                        -- Surface govulncheck directly from the editor.
                                        run_govulncheck = true,
                                        -- Add runnable test codelenses above tests/packages.
                                        test = true,
                                        -- Add a go mod tidy codelens.
                                        tidy = true,
                                        -- Add dependency upgrade actions.
                                        upgrade_dependency = true,
                                        -- Add vendoring actions for modules using vendor/.
                                        vendor = true
                                    }
                                }
                            }
                        }
                    }
                )

                local keymap = vim.keymap.set
                local opts = {silent = true, noremap = true}
                local function map(lhs, rhs)
                    keymap("n", lhs, rhs, opts)
                end

                -- Struct tags.
                map("<leader>gsj", "<cmd>GoTagAdd json<cr>")
                map("<leader>gsy", "<cmd>GoTagAdd yaml<cr>")
                -- Boilerplate/code generation helpers.
                map("<leader>gie", "<cmd>GoIfErr<cr>")
                map("<leader>gfs", "<cmd>GoFillStruct<cr>")
                map("<leader>gfv", "<cmd>GoFillSwitch<cr>")
                -- Test helpers.
                map("<leader>gtf", "<cmd>GoTestFunc<cr>")
                map("<leader>gtp", "<cmd>GoTestPkg<cr>")
                map("<leader>gta", "<cmd>GoTest<cr>")
                -- Debug helpers.
                map("<leader>gdb", "<cmd>GoDebugBreakpoint<cr>")
                map("<leader>gdd", "<cmd>GoDebug<cr>")
                -- Standard LSP actions.
                map("<leader>grn", vim.lsp.buf.rename)
                map("<leader>gra", vim.lsp.buf.code_action)

                -- Recommended Go autocmds.
                local go_augroup = vim.api.nvim_create_augroup("UltimateGoNvim", {clear = true})

                vim.api.nvim_create_autocmd("BufWritePre", {
                    group = go_augroup,
                    pattern = "*.go",
                    desc = "Format Go files before saving",
                    callback = function()
                        require("go.format").goimports()
                    end
                })

                vim.api.nvim_create_autocmd("FileType", {
                    group = go_augroup,
                    pattern = "go",
                    desc = "Go-specific editor defaults",
                    callback = function(args)
                        vim.bo[args.buf].expandtab = false
                        vim.bo[args.buf].shiftwidth = 4
                        vim.bo[args.buf].tabstop = 4
                        vim.bo[args.buf].softtabstop = 4
                        vim.bo[args.buf].commentstring = "// %s"
                    end
                })

                vim.api.nvim_create_autocmd({"BufWinEnter", "BufReadPost", "BufNewFile"}, {
                    group = go_augroup,
                    pattern = "*.go",
                    desc = "Highlight Go build tags",
                    callback = function()
                        local win = vim.api.nvim_get_current_win()
                        local match_ids = vim.w.go_build_tag_match_ids or {}

                        if match_ids[win] then
                            pcall(vim.fn.matchdelete, match_ids[win], win)
                        end

                        match_ids[win] = vim.fn.matchadd(
                            "PreProc",
                            "^//\\%(go:build\\| +build\\)\\>.*$",
                            10,
                            -1,
                            {window = win}
                        )
                        vim.w.go_build_tag_match_ids = match_ids
                    end
                })

                vim.api.nvim_create_autocmd("LspAttach", {
                    group = go_augroup,
                    desc = "Go-specific LSP keymaps when gopls attaches",
                    callback = function(args)
                        local client = vim.lsp.get_client_by_id(args.data.client_id)
                        if not client or client.name ~= "gopls" then
                            return
                        end

                        local bufopts = {buffer = args.buf, silent = true, noremap = true}
                        local function bufmap(lhs, rhs)
                            vim.keymap.set("n", lhs, rhs, bufopts)
                        end

                        bufmap("K", vim.lsp.buf.hover)
                        bufmap("gd", vim.lsp.buf.definition)
                        bufmap("gD", vim.lsp.buf.declaration)
                        bufmap("gi", vim.lsp.buf.implementation)
                        bufmap("gr", vim.lsp.buf.references)
                        bufmap("<leader>gk", vim.lsp.buf.signature_help)
                    end
                })
            end,
            event = {"CmdlineEnter"},
            ft = {"go", "gomod", "gosum", "gotmpl", "gohtmltmpl"},
            build = ':lua require("go.install").update_all_sync()' -- if you need to install/update all binaries
        },
        -- Autocompletion
        {
            "hrsh7th/nvim-cmp",
            dependencies = {
                "hrsh7th/cmp-nvim-lsp",
                "L3MON4D3/LuaSnip",
                "saadparwaiz1/cmp_luasnip"
            },
            config = function()
                local cmp = require("cmp")
                cmp.setup(
                    {
                        snippet = {expand = function(args)
                                require("luasnip").lsp_expand(args.body)
                            end},
                        mapping = cmp.mapping.preset.insert(
                            {
                                ["<CR>"] = cmp.mapping.confirm({select = true})
                            }
                        ),
                        sources = cmp.config.sources(
                            {
                                {name = "nvim_lsp"}
                            }
                        )
                    }
                )
            end
        },
        {
            "MeanderingProgrammer/render-markdown.nvim",
            dependencies = {"nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim"}, -- if you use the mini.nvim suite
            -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
            -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
            ---@module 'render-markdown'
            ---@type render.md.UserConfig
            opts = {}
        }
    }
)
require("lualine").setup {
    options = {
        icons_enabled = true,
        theme = "auto",
        component_separators = {left = "", right = ""},
        section_separators = {left = "", right = ""},
        disabled_filetypes = {
            statusline = {},
            winbar = {}
        },
        ignore_focus = {},
        always_divide_middle = true,
        always_show_tabline = true,
        globalstatus = false,
        refresh = {
            statusline = 1000,
            tabline = 1000,
            winbar = 1000,
            refresh_time = 16, -- ~60fps
            events = {
                "WinEnter",
                "BufEnter",
                "BufWritePost",
                "SessionLoadPost",
                "FileChangedShellPost",
                "VimResized",
                "Filetype",
                "CursorMoved",
                "CursorMovedI",
                "ModeChanged"
            }
        }
    },
    sections = {
        lualine_a = {"mode"},
        lualine_b = {"branch", "diff", "diagnostics"},
        lualine_c = {"filename"},
        lualine_x = {"encoding", "fileformat", "filetype"},
        lualine_y = {"progress"},
        lualine_z = {"location"}
    },
    inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {"filename"},
        lualine_x = {"location"},
        lualine_y = {},
        lualine_z = {}
    },
    tabline = {},
    winbar = {},
    inactive_winbar = {},
    extensions = {}
}

vim.api.nvim_create_autocmd(
    "FocusGained",
    {
        desc = "Refresh Neo-tree on focus",
        callback = function()
            -- Only refresh if neo-tree is actually loaded to avoid errors
            local manager_avail, manager = pcall(require, "neo-tree.sources.manager")
            if manager_avail then
                manager.refresh("filesystem")
            end
        end
    }
)

local function toggle_cheatsheet()
    local buf_name = "nvim_cheatsheet.md"
    local buf = nil

    -- Check if the buffer already exists
    for _, b in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_get_name(b):match(buf_name) then
            buf = b
            break
        end
    end

    -- If buffer doesn't exist, create it and load the file
    if not buf then
        buf = vim.api.nvim_create_buf(false, true)
        local filepath = vim.fn.stdpath("config") .. "/docs/" .. buf_name
        if vim.fn.filereadable(filepath) == 1 then
            vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.fn.readfile(filepath))
            vim.api.nvim_set_option_value("filetype", "markdown", { buf = buf })
        else
            vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "# Cheatsheet not found", "Run the generation script first." })
        end
    end

    -- Define window dimensions (80% of screen)
    local width = math.ceil(vim.o.columns * 0.8)
    local height = math.ceil(vim.o.lines * 0.8)
    local row = math.ceil((vim.o.lines - height) / 2 - 1)
    local col = math.ceil((vim.o.columns - width) / 2)

    -- Open the floating window
    vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
        title = " 🚀 Ultimate Cheatsheet ",
        title_pos = "center",
    })

    -- Map 'q' or 'Esc' to close the popup
    vim.keymap.set("n", "q", ":close<CR>", { buffer = buf, silent = true })
    vim.keymap.set("n", "<Esc>", ":close<CR>", { buffer = buf, silent = true })
end

-- Create a command to trigger it
vim.api.nvim_create_user_command("Cheatsheet", toggle_cheatsheet, {})
vim.keymap.set("n", "<F5>", ":Cheatsheet<CR>", { desc = "Toggle Cheatsheet Overlay" })

-- VIM configurations
vim.g.mapleader = " " -- use space as main shortcut key
vim.opt.number = true
vim.opt.relativenumber = false -- jumping e.g. 5j
vim.opt.shiftwidth = 4 -- rust standard identation
vim.opt.expandtab = true
