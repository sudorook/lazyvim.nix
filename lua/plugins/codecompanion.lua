-- SPDX-FileCopyrightText: 2026 sudorook
-- SPDX-License-Identifier: Apache-2.0

return {
  {
    "olimorris/codecompanion.nvim",
    enabled = false,
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = {
      "CodeCompanion",
      "CodeCompanionActions",
      "CodeCompanionChat",
      "CodeCompanionCmd",
    },
    opts = {},
  },
}
