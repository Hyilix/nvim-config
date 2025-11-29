return {
  'nvim-java/nvim-java',
  dependencies = {
    'neovim/nvim-lspconfig',
  },
  opts = {
    -- Disable spring boot and other features that might trigger DAP
    spring_boot_tools = {
      enable = false,
    },
    jdk = {
      auto_install = false,
    },
    notifications = {
      dap = false,
    },
  },
}
