-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

return {
  -- Otherwise this replaces the comment mapping below.
  {
    "folke/trouble.nvim",
    optional = true,
    keys = { { "<leader>cs", false } },
  },
  {
    "numToStr/Comment.nvim",
    opts = {
      toggler = {
        line = "<leader>cs",
        block = "<leader>cb",
      },
      opleader = {
        line = "<leader>cs",
        block = "<leader>cb",
      },
      extra = {
        above = "<leader>c0",
        below = "<leader>co",
        eol = "<leader>cA",
      },
    },
    config = function(_, opts)
      require("Comment").setup(opts)
      vim.keymap.set(
        "n",
        "<leader>cy",
        "yy<Plug>(comment_toggle_linewise_current)", -- add `p` at end to print, too
        { desc = "Yank and toggle current line" }
      )
      vim.keymap.set(
        "x",
        "<leader>cy",
        "ygv<Plug>(comment_toggle_linewise_visual)`>", -- add `p` at end to print, too
        { desc = "Yank and toggle current selection" }
      )
    end,
  },
}
