return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = { "shellcheck" }, -- used by bashls
      ui = {
        check_outdated_packages_on_open = false,
      },
    },
  },
}
