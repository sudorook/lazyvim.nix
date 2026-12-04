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
}
