-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

return {
  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      -- codelldb only listens on IPv4, but "localhost" can resolve to ::1.
      local codelldb = require("dap").adapters.codelldb
      if codelldb then
        codelldb.host = "127.0.0.1"
      end
    end,
  },
}
