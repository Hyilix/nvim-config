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
            
            -- Setup Java
            -- require('java').setup()
            
            local lspconfig = require("lspconfig")
            
            lspconfig.pyright.setup {
                filetypes = { "python" },
            }
            
            lspconfig.clangd.setup {
                filetypes = { 'c', 'cpp' },
            }
            
            lspconfig.jdtls.setup({})
        end,
    }
}
