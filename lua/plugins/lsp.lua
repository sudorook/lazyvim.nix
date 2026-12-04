-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {},
        -- The default is empty outside a project, which crashes the server.
        kotlin_language_server = {
          init_options = { storagePath = vim.fn.stdpath("cache") },
        },
        -- from r extra
        r_language_server = {
          enabled = vim.fn.executable("R") == 1,
          -- R.nvim's own server covers these; keep this one for diagnostics.
          on_init = function(client)
            for _, name in ipairs({
              "completion",
              "definition",
              "documentHighlight",
              "documentSymbol",
              "hover",
              "implementation",
              "references",
              "rename",
              "signatureHelp",
              "workspaceSymbol",
            }) do
              client.server_capabilities[name .. "Provider"] = nil
            end
          end,
        },
      },
    },
  },
}
