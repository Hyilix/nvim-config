return {
    {
        "neovim/nvim-lspconfig",
        config = function()
            local lspconfig = require("lspconfig")

            lspconfig.pyright.setup {
                filetypes = { "python" },
            }

            lspconfig.clangd.setup {
                filetypes = { 'c', 'cpp' },
            }

            lspconfig.gdscript.setup {
                filetypes = { 'gd', 'godot', 'gdscript' }
            }
        end,
    }
}
