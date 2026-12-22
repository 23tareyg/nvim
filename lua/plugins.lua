
-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ 
      "git", 
      "clone", 
      "--filter=blob:none", 
      "--branch=stable", 
      lazyrepo, 
      lazypath 
  })
 if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({
    { 
        "rebelot/kanagawa.nvim",
        config = function()
            vim.cmd.colorscheme("kanagawa-wave")
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local languages = { "lua", "vim", "vimdoc", "python", "javascript", "cpp", "c" }

            -- Install parsers and queries for the languages above
            require("nvim-treesitter").install(languages)

            -- Enable syntax highlighting when opening matching filetypes
            vim.api.nvim_create_autocmd("FileType", {
                pattern = languages,
                callback = function()
                    vim.treesitter.start()
                end,
            })
        end,
    },
    {
    "neovim/nvim-lspconfig",
    -- C and C++
    config = function()
        vim.lsp.config("clangd", {
            cmd = {
                "clangd",
                "--background-index",
                "--clang-tidy",
                "--header-insertion=iwyu",
                "--completion-style=detailed",
                "--function-arg-placeholders=1",
            },
            init_options = {
                clangdFileStatus = true,
                fallbackFlags = { "-std=c++2c" },
            },
        })
        vim.lsp.enable("clangd")

        -- LSP Keybinds
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local map = function(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
                end
                map("n", "K",                   vim.lsp.buf.hover,          "Hover")
                map("i", "<C-k>",               vim.lsp.buf.signature_help, "Signature help")
                map("n", "<leader>rn",          vim.lsp.buf.rename,         "Rename")
                map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action,    "Code action")
                map("n", "<leader>rn",          vim.lsp.buf.rename,         "Rename")
                map("n", "<leader>gd",          vim.lsp.buf.definition,     "LSP: Go to definition")
            end,
        })
    end,
},
{
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = { 'nvim-lua/plenary.nvim',
        'nvim-treesitter/nvim-treesitter',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>",  desc = "Live grep" },
        { "<leader>fh", "<cmd>Telescope help_tags<cr>",  desc = "Help tags" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>",  desc = "Buffers" },
    }
},
{
    'akinsho/toggleterm.nvim',
    version = "*",
    opts = {
        size = 15, -- Height in rows for the bottom terminal
        open_mapping = [[<c-\>]], -- Press Ctrl+\ to toggle the terminal
        direction = 'horizontal', -- Opens at the bottom
        shade_terminals = true, -- Slightly dims the terminal background to distinguish it from code
        start_in_insert = true, -- Automatically puts you in Insert/Terminal mode when opened
        persist_size = true,
    },
},
{
  'saghen/blink.cmp',
  version = "1.*",
  dependencies = {
    'saghen/blink.lib',
    -- optional: provides snippets for the snippet source
    'rafamadriz/friendly-snippets',
  },
  build = function()
    -- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
    -- you can use `gb` in `:Lazy` to rebuild the plugin as needed
    require('blink.cmp').build():pwait()
  end,

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
    -- 'super-tab' for mappings similar to vscode (tab to accept)
    -- 'enter' for enter to accept
    -- 'none' for no mappings
    --
    -- All presets have the following mappings:
    -- C-space: Open menu or open docs if already open
    -- C-n/C-p or Up/Down: Select next/previous item
    -- C-e: Hide menu
    -- C-k: Toggle signature help (if signature.enabled = true)
    --
    -- See :h blink-cmp-config-keymap for defining your own keymap
    keymap = { preset = "super-tab" },

    -- (Default) Only show the documentation popup when manually triggered
    completion = { documentation = { auto_show = false } },

    -- (Default) list of enabled providers defined so that you can extend it
    -- elsewhere in your config, without redefining it, due to `opts_extend`
    sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },

    -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
    -- You may use a lua implementation instead by using `implementation = "lua"`
    -- See the fuzzy documentation for more information
    fuzzy = { implementation = "rust" }
  },
},
})

























