-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

-- Personal formatter defaults, used only when the project doesn't configure the
-- formatter itself. `pattern` is a Lua pattern the config file must contain.
local function unless_configured(files, args, pattern)
  return function(_, ctx)
    for _, file in
      ipairs(vim.fs.find(files, {
        path = ctx.dirname,
        upward = true,
        limit = math.huge,
      }))
    do
      if
        not pattern
        or table.concat(vim.fn.readfile(file), "\n"):find(pattern)
      then
        return {}
      end
    end
    return args
  end
end

return {
  {
    "stevearc/conform.nvim",
    opts = {
      default_format_opts = { timeout_ms = 30000 },
      formatters_by_ft = { -- most associations are handled by LazyExtras
        -- Everything else: the language server if it can format, else this
        ["_"] = { "trim_whitespace", lsp_format = "prefer" },
        c = { "clang_format" },
        cpp = { "clang_format" },
        nix = { "alejandra" },
        r = { "air" },
      },
      formatters = {
        black = {
          prepend_args = unless_configured(
            { "pyproject.toml" },
            { "-l", "79" },
            "%[tool%.black%]"
          ),
        },
        shfmt = {
          append_args = unless_configured(
            { ".editorconfig" },
            { "-i", "2", "-ci", "-sr" }
          ),
        },
        stylua = {
          prepend_args = unless_configured(
            { "stylua.toml", ".stylua.toml", ".editorconfig" },
            {
              "--indent-type",
              "spaces",
              "--indent-width",
              "2",
              "--column-width",
              "80",
            }
          ),
        },
        latexindent = {
          prepend_args = { "-g", "/dev/null" },
        },
      },
    },
  },
}
