-- Overrides for Nix mode only; imported by lua/config/lazy.lua.
return {
  { "mason-org/mason.nvim", enabled = false },
  { "mason-org/mason-lspconfig.nvim", enabled = false },
  { "jay-babu/mason-nvim-dap.nvim", enabled = false },

  -- Marked unfree in nixpkgs.
  { "mfussenegger/nvim-ansible", enabled = false },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- Every parser is already in the store, so never install any.
      opts.install_dir = vim.g.nix_lazyvim.parsers
      opts.ensure_installed = {}
    end,
  },

  -- Elsewhere, mason sets this up once bash-debug-adapter is installed.
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")
      local bashdb = vim.fn.exepath("bashdb")
      dap.adapters.bashdb = {
        type = "executable",
        command = "bash-debug-adapter",
      }
      dap.configurations.sh = {
        {
          type = "bashdb",
          request = "launch",
          name = "Launch file",
          program = "${file}",
          cwd = "${workspaceFolder}",
          pathBash = "bash",
          pathBashdb = bashdb,
          pathBashdbLib = vim.fs.normalize(bashdb .. "/../../share/bashdb"),
          pathCat = "cat",
          pathMkfifo = "mkfifo",
          pathPkill = "pkill",
          terminalKind = "integrated",
          args = {},
          argsString = "",
          env = vim.empty_dict(),
        },
      }
    end,
  },
}
