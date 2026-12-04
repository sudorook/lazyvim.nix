-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

-- Set by the wrapper in nix/default.nix. When present, plugins, parsers and
-- tools come from the Nix store and nothing is downloaded. When absent,
-- lazy.nvim and mason install everything from upstream.
local nix = vim.g.nix_lazyvim

local lazypath = nix and (nix.plugins .. "/lazy.nvim")
  or (vim.fn.stdpath("data") .. "/lazy/lazy.nvim")

if not nix and not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

local opts = {
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    { import = "plugins" },
  },
  defaults = { lazy = false, version = false },
  install = { colorscheme = { "nightfox" } },
  checker = { enabled = false },
  performance = {
    rtp = {
      disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
    },
  },
}

if nix then
  table.insert(opts.spec, { import = "nix" })
  -- The empty pattern matches every plugin, so all of them resolve to the store.
  opts.dev = { path = nix.plugins, patterns = { "" }, fallback = false }
  opts.install.missing = false
  opts.lockfile = vim.fn.stdpath("state") .. "/lazy-lock.json"
end

require("lazy").setup(opts)
