-- Helper functions
local gh = function(repo) return "https://github.com/" .. repo end

-- INSTALL PACKAGES
vim.pack.add({
        -- Nvim LSP: Default configs for all LSPs
        gh("neovim/nvim-lspconfig"),

        -- Mason: LSP manager
        gh("mason-org/mason.nvim"),

        -- Mason LSP config: auto enable the newly installed LSPs via Mason
        gh("mason-org/mason-lspconfig.nvim"),

        -- Telescope: Fast file traversal and grep
        gh("nvim-telescope/telescope.nvim"),
        gh("nvim-lua/plenary.nvim"),

        -- Nvim Tree: File explorer side bar for nvim
        gh("nvim-tree/nvim-tree.lua"),

        -- Nvim Cmp: Auto complete for nvim
        gh("hrsh7th/nvim-cmp"),
        gh("hrsh7th/cmp-nvim-lsp"),
        gh("hrsh7th/cmp-buffer"),
        gh("hrsh7th/cmp-path"),
        gh("hrsh7th/cmp-cmdline"),

        -- Lualine: Pretty status bar for nvim
        gh("nvim-lualine/lualine.nvim"),
        gh("nvim-tree/nvim-web-devicons"),

        -- Treesitter: Better syntax highlighting 
        gh("nvim-treesitter/nvim-treesitter"),

        -- Rustacean vim: Rust helper packages to make dev easy
        gh("mrcjkb/rustaceanvim"),

})

-- SETUP & CONFIG

-- Mason
require("plugin.config.mason")

-- Mason LSP config
require("plugin.config.mason-lspconfig")

-- Nvim LSP 
require("plugin.config.lsp")

-- Nvim Tree
require("plugin.config.nvim-tree")

-- Cmp
require("plugin.config.cmp")

-- Lualine
require("plugin.config.lualine")

-- Treesitter
require("plugin.config.nvim-treesitter")


-- KEYBINDS

-- Mason
require("plugin.keybind.mason")

-- Telescope
require("plugin.keybind.telescope")


