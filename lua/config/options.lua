-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

-- Loaded by LazyVim before plugins, on top of its own defaults:
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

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
