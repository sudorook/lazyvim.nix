-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

-- Print the name of every plugin this config enables in Nix mode, one per line.
-- Nothing is installed or loaded; the specs are only parsed.
--
-- Usage: nvim --clean -i NONE -l dump-plugins.lua <config> <lazy.nvim> <LazyVim>
local config, lazy, lazyvim = arg[1], arg[2], arg[3]

vim.g.nix_lazyvim = { plugins = "/nonexistent", parsers = "/nonexistent" }
vim.g.lazyvim_json = config .. "/lazyvim.json"
for _, dir in ipairs({ lazy, lazyvim, config }) do
  vim.opt.rtp:prepend(dir)
end

-- Capture the options lazy.lua passes to setup() instead of running it.
local opts
package.loaded["lazy"] = {
  setup = function(o)
    opts = o
  end,
}
dofile(config .. "/lua/config/lazy.lua")
package.loaded["lazy"] = nil

local Config = require("lazy.core.config")
Config.options = vim.tbl_deep_extend("force", Config.defaults, opts)
Config.plugins = {}
opts.spec[1].dir = lazyvim

local spec = require("lazy.core.plugin").Spec.new(nil, { optional = false })
Config.spec = spec
spec:parse(opts.spec)

for _, notif in ipairs(spec.notifs) do
  if notif.level >= vim.log.levels.ERROR then
    io.stderr:write(notif.msg .. "\n")
    os.exit(1)
  end
end

local names = vim.tbl_keys(spec.plugins)
table.sort(names)
io.stdout:write(table.concat(names, "\n") .. "\n")
