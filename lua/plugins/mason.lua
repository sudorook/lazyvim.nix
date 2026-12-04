return {
  {
    "mason-org/mason.nvim",
    opts = {
      -- Tools this config uses that no LazyVim extra installs
      ensure_installed = {
        "air",
        "alejandra",
        "bash-debug-adapter",
        "clang-format",
        "debugpy",
        "shellcheck",
        "statix",
      },
      ui = {
        check_outdated_packages_on_open = false,
      },
    },
  },
}
