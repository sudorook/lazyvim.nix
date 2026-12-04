-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.mapleader = "\\"
vim.g.maplocalleader = "\\"
vim.g.autoformat = false
vim.opt.mouse = ""
vim.opt.conceallevel = 0
vim.opt.confirm = false
vim.opt.formatexpr = ""

vim.g.snacks_animate = false

-- Shell history is slow to highlight and not worth parsing.
vim.filetype.add({
  filename = {
    [".zsh_history"] = "text",
    [".bash_history"] = "text",
  },
})
