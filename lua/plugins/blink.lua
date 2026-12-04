-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

return {
  {
    "Saghen/blink.cmp",
    optional = true, -- let LazyVim choose the version on first install
    opts = {
      completion = {
        list = {
          selection = {
            preselect = false,
            auto_insert = true,
          },
        },
      },
      keymap = {
        preset = "enter",
        ["<Up>"] = {},
        ["<Down>"] = {},
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
      },
    },
  },
}
