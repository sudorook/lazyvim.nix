return {
  -- from tex extra
  {
    "lervag/vimtex",
    keys = {
      { "<localLeader>l", false },
    },
  },
  -- from r extra
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        r_language_server = { enabled = vim.fn.executable("R") == 1 },
      },
    },
  },
}
