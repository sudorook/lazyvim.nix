-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "nightfox",
    },
  },
  {
    "sudorook/nightfox.nvim",
    branch = "tweak",
    lazy = true, -- loaded by the colorscheme
    opts = {
      options = {
        transparent = true,
      },
    },
  },
}
