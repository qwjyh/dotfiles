-----------------------------------------------------------
-- Installing plugin manager 'lazy.nvim'
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

local local_settings = require("local_settings")

-- Installing plugins
require('lazy').setup({
    { "catppuccin/nvim",       name = "catppuccin" }, -- Color scheme
    {
        'folke/which-key.nvim',
        config = function()
            vim.o.timeout = true
            vim.o.timeoutlen = 300
            require('which-key').setup {

            }
        end,
    },
    { 'RRethy/vim-illuminate', }, -- highlight keywords under cursor
    {                             -- comment
        'numToStr/Comment.nvim',
        config = function()
            require('Comment').setup()
        end,
    },
    { -- auto pair
        'windwp/nvim-autopairs',
        config = function()
            require('nvim-autopairs').setup {
                check_ts = true, -- use treesitter
            }
        end,
        event = "InsertEnter",
    },
    { -- lualine(statusline)
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons', lazy = true }
    },
    {
        'shellRaining/hlchunk.nvim',
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require('hlchunk').setup {
                chunk = {
                    enable = true,
                },
                line_num = {
                    enable = true,
                },
            }
        end
    },
    {
        'lervag/vimtex',
        ft = { 'tex', 'latex' },
    },
    {
        'hkupty/iron.nvim',
        ft = { 'julia', 'python', 'ruby', 'lua', },
    },
    { 'lewis6991/gitsigns.nvim', },
    'neovim/nvim-lspconfig',
    {
        'hrsh7th/nvim-cmp',
        event = "InsertEnter",
        dependencies = {
            'hrsh7th/cmp-nvim-lsp',     -- LSP
            'L3MON4D3/LuaSnip',         -- snippets
            'saadparwaiz1/cmp_luasnip', -- nvim-cmp source for LuaSnip
            'hrsh7th/cmp-buffer',       -- nvim-cmp source for buffer words
            'hrsh7th/cmp-path',         -- nvim-cmp source for filesystem paths
            'hrsh7th/cmp-cmdline',      -- command line
            'hrsh7th/cmp-omni',         -- source for omnifunc
            'hrsh7th/cmp-nvim-lua',     -- nvim lua
            'hrsh7th/cmp-nvim-lsp-signature-help',
            'nvim-orgmode/orgmode',
            {
                "mtoohey31/cmp-fish",
                ft = 'fish',
                cond = function()
                    return vim.fn.has('win32') == 0
                end
            },
        },
    },
    {
        'kdheepak/cmp-latex-symbols', -- latex math
        ft = { 'julia', 'typst', 'org', 'markdown' },
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        dependencies = {
            {
                "nvim-treesitter/nvim-treesitter-textobjects",
                branch = "main",
                init = function()
                    -- Disable entire built-in ftplugin mappings to avoid conflicts.
                    -- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
                    -- vim.g.no_plugin_maps = true

                    -- vim.g.no_lua_maps = true
                end,
                config = function()
                    -- select
                    require("nvim-treesitter-textobjects").setup {
                        select = {
                            lookahead = true,
                        },
                    }
                    local textobjects_select = require("nvim-treesitter-textobjects.select")
                    vim.keymap.set({ "x", "o" }, "aa", function()
                        textobjects_select.select_textobject("@parameter.outer", "textobjects")
                    end, { desc = "[ts textobjects] parameter outer" })
                    vim.keymap.set({ "x", "o" }, "ia", function()
                        textobjects_select.select_textobject("@parameter.inner", "textobjects")
                    end, { desc = "[ts textobjects] parameter inner" })
                    vim.keymap.set({ "x", "o" }, "af", function()
                        textobjects_select.select_textobject("@function.outer", "textobjects")
                    end, { desc = "[ts textobjects] function outer" })
                    vim.keymap.set({ "x", "o" }, "if", function()
                        textobjects_select.select_textobject("@function.inner", "textobjects")
                    end, { desc = "[ts textobjects] function inner" })
                    vim.keymap.set({ "x", "o" }, "ac", function()
                        textobjects_select.select_textobject("@class.outer", "textobjects")
                    end, { desc = "[ts textobjects] class outer" })
                    vim.keymap.set({ "x", "o" }, "ic", function()
                        textobjects_select.select_textobject("@class.inner", "textobjects")
                    end, { desc = "[ts textobjects] class inner" })

                    -- swap
                    vim.keymap.set("n", "<space>a", function()
                        require("nvim-treesitter-textobjects.swap").swap_next "@parameter.inner"
                    end, { desc = "[ts textobjects] swap next" })
                    vim.keymap.set("n", "<space>A", function()
                        require("nvim-treesitter-textobjects.swap").swap_previous "@parameter.outer"
                    end, { desc = "[ts textobjects] swap previous" })

                    -- move
                    require("nvim-treesitter-textobjects").setup {
                        move = { set_jumps = true }
                    }
                    vim.keymap.set({ "n", "x", "o" }, "]m", function()
                        require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
                    end, { desc = "[ts textobjects] move to next function start" })
                    vim.keymap.set({ "n", "x", "o" }, "]]", function()
                        require("nvim-treesitter-textobjects.move").goto_next_start("@class.outer", "textobjects")
                    end, { desc = "[ts textobjects] move to next class start" })
                    -- You can also pass a list to group multiple queries.
                    vim.keymap.set({ "n", "x", "o" }, "]o", function()
                        require("nvim-treesitter-textobjects.move").goto_next_start({ "@loop.inner", "@loop.outer" },
                            "textobjects")
                    end, { desc = "[ts textobjects] move to next loop" })
                    -- You can also use captures from other query groups like `locals.scm` or `folds.scm`
                    vim.keymap.set({ "n", "x", "o" }, "]s", function()
                        require("nvim-treesitter-textobjects.move").goto_next_start("@local.scope", "locals")
                    end, { desc = "[ts textobjects] move to next local scope" })
                    vim.keymap.set({ "n", "x", "o" }, "]z", function()
                        require("nvim-treesitter-textobjects.move").goto_next_start("@fold", "folds")
                    end, { desc = "[ts textobjects] move to next fold" })

                    vim.keymap.set({ "n", "x", "o" }, "]M", function()
                        require("nvim-treesitter-textobjects.move").goto_next_end("@function.outer", "textobjects")
                    end, { desc = "[ts textobjects] move to next function end" })
                    vim.keymap.set({ "n", "x", "o" }, "][", function()
                        require("nvim-treesitter-textobjects.move").goto_next_end("@class.outer", "textobjects")
                    end, { desc = "[ts textobjects] move to next class end" })

                    vim.keymap.set({ "n", "x", "o" }, "[m", function()
                        require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects")
                    end, { desc = "[ts textobjects] move to prev function start" })
                    vim.keymap.set({ "n", "x", "o" }, "[[", function()
                        require("nvim-treesitter-textobjects.move").goto_previous_start("@class.outer", "textobjects")
                    end, { desc = "[ts textobjects] move to prev class start" })

                    vim.keymap.set({ "n", "x", "o" }, "[M", function()
                        require("nvim-treesitter-textobjects.move").goto_previous_end("@function.outer", "textobjects")
                    end, { desc = "[ts textobjects] move to prev function end" })
                    vim.keymap.set({ "n", "x", "o" }, "[]", function()
                        require("nvim-treesitter-textobjects.move").goto_previous_end("@class.outer", "textobjects")
                    end, { desc = "[ts textobjects] move to prev class end" })

                    vim.keymap.set({ "n", "x", "o" }, "[o", function()
                        require("nvim-treesitter-textobjects.move").goto_previous_start({ "@loop.inner", "@loop.outer" },
                            "textobjects")
                    end, { desc = "[ts textobjects] move to prev loop" })
                    -- You can also use captures from other query groups like `locals.scm` or `folds.scm`
                    vim.keymap.set({ "n", "x", "o" }, "[s", function()
                        require("nvim-treesitter-textobjects.move").goto_previous_start("@local.scope", "locals")
                    end, { desc = "[ts textobjects] move to prev local scope" })

                    -- Go to either the start or the end, whichever is closer.
                    -- Use if you want more granular movements
                    vim.keymap.set({ "n", "x", "o" }, "]d", function()
                        require("nvim-treesitter-textobjects.move").goto_next("@conditional.outer", "textobjects")
                    end)
                    vim.keymap.set({ "n", "x", "o" }, "[d", function()
                        require("nvim-treesitter-textobjects.move").goto_previous("@conditional.outer", "textobjects")
                    end)

                    -- Repeat movement with ; and ,
                    local ts_repeat_move = require "nvim-treesitter-textobjects.repeatable_move"
                    -- vim way: ; goes to the direction you were moving.
                    vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move)
                    vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_opposite)
                    -- Optionally, make builtin f, F, t, T also repeatable with ; and ,
                    vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat_move.builtin_f_expr, { expr = true })
                    vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat_move.builtin_F_expr, { expr = true })
                    vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat_move.builtin_t_expr, { expr = true })
                    vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat_move.builtin_T_expr, { expr = true })
                end,
            },
            {

                "nvim-treesitter/nvim-treesitter-context",
                opts = {
                    enable = true,
                },
            },
        },
    },
    {
        "andymass/vim-matchup",
    },
    {
        'nvim-telescope/telescope.nvim',
        opts = function()
            local actions = require("telescope.actions")
            local open_with_trouble = require("trouble.sources.telescope").open
            return {
                defaults = {
                    mappings = {
                        i = {
                            ["<C-h>"] = "which_key",
                            ["<c-t>"] = open_with_trouble,
                        },
                        n = {
                            ["<c-t>"] = open_with_trouble,
                        },
                    },
                    extension = {
                        fzf = {
                            fuzzy = true,
                            override_generic_sorter = true,
                            override_file_sorter = true,
                            case_mode = "smart_case",
                        }
                    },
                },
            }
        end,
        dependencies = {
            'nvim-lua/plenary.nvim',
            'folke/trouble.nvim',
            'nvim-telescope/telescope-fzf-native.nvim',
        },
    },
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    {
        'nvimtools/none-ls.nvim',
        dependencies = {
            'nvim-lua/plenary.nvim',
        },
    },
    {
        'folke/trouble.nvim',
        opts = {},
        cmd = "Trouble",
        keys = {
            {
                "<space>xx",
                "<cmd>Trouble diagnostics toggle<cr>",
                desc = "Diagnostics (Trouble)",
            },
            {
                "<space>xX",
                "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
                desc = "Buffer Diagnostics (Trouble)",
            },
            {
                "<space>cs",
                "<cmd>Trouble symbols toggle focus=false<cr>",
                desc = "Symbols (Trouble)",
            },
            {
                "<space>cf",
                "<cmd>Trouble symbols toggle focus=true win.type=float<cr>",
                desc = "Symbols (Trouble) float",
            },
            {
                "<space>cd",
                "<cmd>Trouble symbols toggle focus=true preview.type=float<cr>",
                desc = "Symbols (Trouble) float",
            },
            {
                "<space>cl",
                "<cmd>Trouble lsp toggle focus=false win.position=bottom<cr>",
                desc = "LSP Definitions / references / ... (Trouble)",
            },
            {
                "<space>xL",
                "<cmd>Trouble loclist toggle<cr>",
                desc = "Location List (Trouble)",
            },
            {
                "<space>xQ",
                "<cmd>Trouble qflist toggle<cr>",
                desc = "Quickfix List (Trouble)",
            },
        },
    },
    {
        'nvimdev/lspsaga.nvim',
        config = function()
            require('lspsaga').setup {}
        end,
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
            'nvim-tree/nvim-web-devicons',
        },
    },
    {
        'Julian/lean.nvim',
        event = { 'BufReadPre *.lean', 'BufNewFile *.lean' },

        dependencies = {
            'neovim/nvim-lspconfig',
            'nvim-lua/plenary.nvim',
            'hrsh7th/nvim-cmp',
        },

        -- see Julian/lean.nvim readme
        opts = {
            mappings = true,
        },
        ---@param plugin LazyPlugin
        ---@param opts table
        config = function(plugin, opts)
            vim.g.lean_config = opts
        end

        -- this currently disables all default settings in lean.nvim
        -- default lean.nvim config overwrites lspconfig
        -- TODO: migrate default settings from lean.nvim
    },
    {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
            library = {
                -- See the configuration section for more details
                -- Load luvit types when the `vim.uv` word is found
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },
    {
        'nvim-orgmode/orgmode',
        dependencies = {
            { 'nvim-treesitter/nvim-treesitter', lazy = true },
        },
        -- event = 'VeryLazy', -- doesn't work with existing comp and treesitter
        config = function()
            -- Setup orgmode
            require('orgmode').setup({
                org_agenda_files = local_settings and local_settings.org_agenda_files or {},
                org_default_notes_file = '~/orgfiles/refile.org',
                org_todo_keywords = {
                    "TODO(t)",
                    "PLAN(p)",
                    "NEXT(n)",
                    "|",
                    "DONE(d)",
                    "CANCELED(c)",
                },
                org_todo_keyword_faces = {
                    -- TODO = ":foreground red",
                    PLAN = ":foreground #F0BB61",
                    NEXT = ":background #663333 :foreground #E0A0A0",
                    CANCELED = ":foreground #99AA99",
                },
                org_archive_location = '~/orgfiles/archives/%s_archive::',
                org_adapt_indentation = false,
                org_id_link_to_org_use_id = true,
                org_capture_templates = {
                    t = {
                        description = "Task",
                        template = '* TODO %?\n%u'
                    },
                    l = {
                        description = "Log",
                        template = '* %?\n%U'
                    },
                    j = {
                        description = "Journal",
                        template = '* %?\n%U',
                        target = '~/orgfiles/journal.org',
                    },
                },
            })
        end,
    },
    {
        'chomosuke/typst-preview.nvim',
        ft = 'typst',
        version = 'v1.*',
        build = function()
            require 'typst-preview'.update()
        end,
        config = function()
            require 'typst-preview'.setup {
                -- Setting this true will enable logging debug information to
                -- `vim.fn.stdpath 'data' .. '/typst-preview/log.txt'`
                debug = true,

                -- Custom format string to open the output link provided with %s
                -- Example: open_cmd = 'firefox %s -P typst-preview --class typst-preview'
                open_cmd = nil,

                -- Setting this to 'always' will invert black and white in the preview
                -- Setting this to 'auto' will invert depending if the browser has enable
                -- dark mode
                -- Setting this to '{"rest": "<option>","image": "<option>"}' will apply
                -- your choice of color inversion to images and everything else
                -- separately.
                invert_colors = 'never',

                -- Whether the preview will follow the cursor in the source file
                follow_cursor = true,

                -- Provide the path to binaries for dependencies.
                -- Setting this will skip the download of the binary by the plugin.
                -- Warning: Be aware that your version might be older than the one
                -- required.
                dependencies_bin = {
                    ['tinymist'] = 'tinymist',
                    ['websocat'] = nil,
                },

                -- A list of extra arguments (or nil) to be passed to previewer.
                -- For example, extra_args = { "--input=ver=draft", "--ignore-system-fonts" }
                extra_args = nil,

                -- This function will be called to determine the root of the typst project
                get_root = function(path_of_main_file)
                    -- Use root of git repository as a --root for typst
                    local rootpath = vim.fs.root(path_of_main_file, '.git')
                    if rootpath then
                        return rootpath
                    else
                        return vim.fn.fnamemodify(path_of_main_file, ':p:h')
                    end
                end,

                -- This function will be called to determine the main file of the typst
                -- project.
                get_main_file = function(path_of_buffer)
                    return path_of_buffer
                end,
            }
        end
    },
    {
        "qwjyh/tinymist-clientfeatures.nvim",
        -- dir = "~/work/tinymist-clientfeatures.nvim",
        filetype = "typst",
        dependencies = {
            "nvim-telescope/telescope.nvim",
        },
    },
})

-----------------------------------------------------------
-- Adding filetype 'satysfi'
vim.filetype.add {
    extension = {
        saty = 'satysfi',
        satyh = 'satysfi',
        satyg = 'satysfi',
        typ = 'typst',
    },
    pattern = {
        ['.*%.satyh%-%a+'] = 'satysfi',
    },
}

-----------------------------------------------------------
-- basic configurations
vim.o.number = true
vim.o.relativenumber = true
vim.cmd([[
highlight LineNr cterm=none ctermfg=243
highlight CursorLineNr cterm=none ctermfg=250
]])
vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.autoindent = true
vim.o.cursorcolumn = true
vim.o.cursorline = true
vim.cmd([[
highlight cursorline term=reverse cterm=none ctermbg=239
highlight cursorcolumn ctermbg=235
]])
vim.o.mouse = 'a'
vim.o.signcolumn = 'yes'
vim.o.ignorecase = true -- keep signcolumn on
vim.o.smartcase = true
vim.o.errorbells = true
-- vim.o.visualbell = false -- this is default
vim.opt.undofile = true                -- Save undo history
vim.o.completeopt = 'menuone,noselect' -- for better completion experience
vim.o.termguicolors = true
vim.o.exrc = true

vim.keymap.set('n', 'H', '<cmd>tabp<cr>', { desc = 'tab previous' })
vim.keymap.set('n', 'L', '<cmd>tabn<cr>', { desc = 'tab next' })

-- disabled: this currently causes CursorHold loop
-- will be fixed in https://github.com/neovim/neovim/pull/36221
-- vim.cmd[[packadd nohlsearch]]

-- color scheme
require('catppuccin').setup({
    transparent_background = true,
    custom_highlights = function(colors)
        return {
            ["@lsp.type.variable"] = { link = "@variable" },
        }
    end,
})
vim.cmd.colorscheme "catppuccin-mocha"
-- vim.cmd.colorscheme "catppuccin-latte"

-----------------------------------------------------------
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
local virt_lines_ns = vim.api.nvim_create_namespace 'on_diagnostic_jump'
--- @param diagnostic? vim.Diagnostic
--- @param bufnr integer
local function on_jump(diagnostic, bufnr)
    if not diagnostic then return end
    vim.diagnostic.show(
        virt_lines_ns,
        bufnr,
        { diagnostic },
        { virtual_lines = { current_line = true }, virtual_text = false }
    )
end
-- vim.diagnostic.config({
--     jump = { on_jump = on_jump },
-- })
vim.keymap.set('n', ']d', function()
    vim.diagnostic.jump({
        count = 1,
        float = true,
    })
end)
vim.keymap.set('n', '[d', function()
    vim.diagnostic.jump({
        count = -1,
        float = true,
    })
end)
-- some terminalmode settings
vim.keymap.set('t', '<C-w>h', '<C-\\><C-N><C-w>h',
    { noremap = true, desc = "Exit terminal-mode and move to left window." })
vim.keymap.set('t', '<C-w>j', '<C-\\><C-N><C-w>j',
    { noremap = true, desc = "Exit terminal-mode and move to down window." })
vim.keymap.set('t', '<C-w>k', '<C-\\><C-N><C-w>k', { noremap = true, desc = "Exit terminal-mode and move to up window." })
vim.keymap.set('t', '<C-w>l', '<C-\\><C-N><C-w>l',
    { noremap = true, desc = "Exit terminal-mode and move to right window." })

require("term_powershell").setup {}

-----------------------------------------------------------
-- comment setting for satysfi
local ft = require('Comment.ft')
ft.set('satysfi', '%%s')

-----------------------------------------------------------
-- vimtex
vim.g.vimtex_view_method = 'general' -- which is installed on both win and linux

-----------------------------------------------------------
-- iron (repl)
local iron = require('iron.core')
iron.setup {
    config = {
        scratch_repl = true, -- repl should be discarded
        repl_definition = {
            fish = {
                command = { 'fish' },
            },
            julia = {
                command = { 'julia', },
            },
            shell = {
                command = { 'sh', },
            },
        },
        repl_open_cmd = require('iron.view').split.botright('30%'), -- repl view config
    },
    keymaps = {
        send_motion = "<space>sc",
        visual_send = "<space>sc",
        send_file = "<space>sf",
        send_line = "<space>sl",
        send_mark = "<space>sm",
        mark_motion = "<space>mc",
        mark_visual = "<space>mc",
        remove_mark = "<space>md",
        cr = "<space>s<cr>",
        interrupt = "<space>s<space>",
        exit = "<space>sq",
        clear = "<space>cl",
    },
}
-- keymap for iron repl
vim.keymap.set('n', '<C-@>', '<cmd>IronRepl<cr>')

-----------------------------------------------------------
-- gitsigns
require('gitsigns').setup {
    on_attach = function(bufnr)
        local gs = package.loaded.gitsigns

        ---custom mapping func
        ---@param mode string|string[]
        ---@param l string
        ---@param r any
        ---@param opts vim.keymap.set.Opts?
        local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
        end

        -- Navigation
        map('n', ']c', function()
            if vim.wo.diff then return ']c' end
            vim.schedule(function() gs.next_hunk() end)
            return '<Ignore>'
        end, { expr = true })
        map('n', '[c', function()
            if vim.wo.diff then return '[c' end
            vim.schedule(function() gs.prev_hunk() end)
            return '<Ignore>'
        end, { expr = true })
    end
}

-----------------------------------------------------------
-- lualine
require('lualine_setup')

-----------------------------------------------------------
-- telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', function() builtin.find_files { sort_lastused = true } end, { desc = "find files" })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "grep" })
vim.keymap.set('n', '<leader>frr', builtin.live_grep, { desc = "grep" })
vim.keymap.set('n', '<leader>frn', function()
    builtin.live_grep { additional_args = { '--no-ignore' } }
end, { desc = "live rg but not using ignore files" })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "buffers" })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = "help tags" })
vim.keymap.set('n', '<leader>fj', builtin.jumplist, { desc = "jumplist" })
vim.keymap.set('n', '<leader>fz', builtin.current_buffer_fuzzy_find, { desc = "current buffer fuzzy find" })
vim.keymap.set('n', '<leader>fa', builtin.resume, { desc = "resume previous telescope status" })
vim.keymap.set('n', '<leader>flr', builtin.lsp_references, { desc = "lsp references for word" })
vim.keymap.set('n', '<leader>fli', builtin.lsp_incoming_calls, { desc = "lsp incoming calls" })
vim.keymap.set('n', '<leader>flo', builtin.lsp_outgoing_calls, { desc = "lsp outgoing calls" })
vim.keymap.set('n', '<leader>fd', builtin.lsp_document_symbols, { desc = "lsp document symbols" })
vim.keymap.set('n', '<leader>fw', builtin.lsp_workspace_symbols, { desc = "lsp workspace symbols" })
vim.keymap.set('n', '<leader>fll', builtin.lsp_implementations, { desc = "lsp implementations" })
vim.keymap.set('n', '<leader>fc', builtin.git_commits, { desc = "git commit" })
vim.keymap.set('n', '<leader>fgc', builtin.git_commits, { desc = "git commit" })
vim.keymap.set('n', '<leader>fs', builtin.git_status, { desc = "git status" })
vim.keymap.set('n', '<leader>fgs', builtin.git_status, { desc = "git status" })
vim.keymap.set('n', '<leader>ft', builtin.treesitter, { desc = "list functions, variables, ... using treesitter" })

require("telescope").load_extension("fzf")

-----------------------------------------------------------
-- Treesitter

-- highlight
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("vim-treesitter-start", {}),
    callback = function(ctx)
        pcall(vim.treesitter.start)
    end
})
vim.api.nvim_create_autocmd('User', {
    pattern = 'TSUpdate',
    callback = function()
        require('nvim-treesitter.parsers').satysfi = {
            install_info = {
                url = "https://github.com/monaqa/tree-sitter-satysfi",
                files = { "src/parser.c", "src/scanner.c" }
            },
            filetype = 'satysfi',
        }
    end
})

-- -- manually install parsers with `:TSInstall <language>`
--
-- -- satysfi (https://github.com/monaqa/tree-sitter-satysfi)
-- local parser_config = require "nvim-treesitter.parsers".get_parser_configs()
-- parser_config.satysfi = {
--     install_info = {
--         url = "https://github.com/monaqa/tree-sitter-satysfi",
--         files = { "src/parser.c", "src/scanner.c" }
--     },
--     filetype = 'satysfi',
-- }
--
-- -- setup
-- require 'nvim-treesitter.configs'.setup {
--     incremental_selection = {
--         enable = true,
--         keymaps = {
--             init_selection = "gnn",
--             node_incremental = "grn",
--             scope_incremental = "grc",
--             node_decremental = "grm",
--         },
--     },
-- }


-----------------------------------------------------------
-- LSP config

-- Mapping for language server
-- See `:help vim.diagnostic.* for documentation on any of the below functions
local opts = { noremap = true, silent = true }
vim.keymap.set('n', '<space>e', vim.diagnostic.open_float, opts)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist, opts)

vim.lsp.config('*', {
    -- cmp_nvim_lsp supports additional LSP completion capabilities
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
})
vim.lsp.config('satysfi_ls', {})
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client ~= nil then
            -- Use an on_attach function to only map the following keys
            -- after the language server attaches to the current buffer
            require("lsp_config").on_attach_keymap(client, ev.buf)
            require("lsp_config").on_attach_codelens(client, ev.buf)
        end
    end
})
vim.lsp.enable({
    "lua_ls",
    "julials",
    "bashls",
    "tinymist",
    "rust_analyzer",
    "jetls",
    "satysfi_ls",
    "pyright",
    "texlab",
    "clangd",
    "ts_ls",
    "hls",
    "cmake",
    "csharp_ls",
    "html",
    "r_language_server",
    "cssls",
    "jsonls",
    "sqls",
    "vhdl_ls",
    "ruff",
    "lemminx",
    "nixd",
    "nil_ls",
    "verible",
    "svls",
    "yamlls",
    "fish_lsp",
    "powershell_es",
    "taplo",
    "ty",
})

-- none-ls
local null_ls = require('null-ls')
null_ls.setup {
    sources = {
        null_ls.builtins.diagnostics.fish,
    }
}

-- nvim-cmp setup
local cmp = require 'cmp'
local luasnip = require 'luasnip'
luasnip.config.setup {
    enable_autosnippets = true,
    store_selection_key = "<Tab>",
}
require 'luasnip.loaders.from_lua'.load({ paths = './luasnippets' })

cmp.setup {
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ['<C-u>'] = cmp.mapping.scroll_docs(-4), -- Up
        ['<C-d>'] = cmp.mapping.scroll_docs(4),  -- Down
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<CR>'] = cmp.mapping.confirm {
            behavior = cmp.ConfirmBehavior.Insert,
            select = false,
        },
        ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
            else
                fallback()
            end
        end, { 'i', 's' }),
        ['<S-Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)
            else
                fallback()
            end
        end, { 'i', 's' }),
    }),
    sorting = {
        priority_weight = 10,
    },
    sources = {
        { name = 'luasnip',                max_item_count = 10 },
        { name = 'nvim_lsp' },
        { name = 'nvim_lsp_signature_help' },
        { name = 'buffer' },
        {
            name = 'latex_symbols',
            option = {
                strategy = 0, -- mixed (show the comand and insert the symbol)
            },
        },
        { name = 'path' },
        { name = 'nvim_lua' },
        { name = 'luasnip' },
        { name = 'orgmode' },
    },
}
-- cmdline completions
-- `/` cmdline setup.
cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = 'buffer' }
    }
})
-- ':'
cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
        { name = 'path' }
    }, {
        {
            name = 'cmdline',
            option = {
                ignore_cmds = { 'Man', '!' }
            }
        }
    })
})
