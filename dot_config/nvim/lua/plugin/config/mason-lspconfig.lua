local mason_lspconfig = require("mason-lspconfig")

mason_lspconfig.setup({
        automatic_enable = true,
        ensure_installed = { "lua_ls", "cssls", "ts_ls", "clangd" },
})

