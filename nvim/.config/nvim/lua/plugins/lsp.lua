return {
  -- Configure Neovim LSP via LazyVim
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        qmlls = {
          cmd = { "qmlls6" },
          filetypes = { "qml", "qmljs" },
        },
      },
    },
  },

  -- Ensure Treesitter installs the QML parser
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "qmljs" },
    },
  },
}
