return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
        },
        config = function()
            require("mason").setup()
            require("mason-lspconfig").setup({
                -- ensure_installed = { "jdtls" },
            })

            require('java').setup()

            local lspconfig = require("lspconfig")
            -- local lspconfig = vim.lsp.config

            -- vim.lsp.config.pyright = {
            lspconfig.pyright.setup {
                filetypes = { "python" },
            }

            -- vim.lsp.config.clangd = {
            lspconfig.clangd.setup {
                filetypes = { 'c', 'cpp' },
            }

            lspconfig.jdtls.setup {
                filetypes = { "java" },
            }
        end,
    }
}
