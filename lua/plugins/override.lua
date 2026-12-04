return {
  -- from tex extra
  {
    "lervag/vimtex",
    keys = {
      { "<localLeader>l", false },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {},
        -- from r extra
        r_language_server = { enabled = vim.fn.executable("R") == 1 },
      },
    },
  },
  -- from clangd extra
  {
    "mfussenegger/nvim-dap",
    opts = function()
      -- codelldb only listens on IPv4, but "localhost" can resolve to ::1.
      require("dap").adapters.codelldb.host = "127.0.0.1"
    end,
  },
}
