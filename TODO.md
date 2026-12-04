<!--
SPDX-FileCopyrightText: 2026 sudorook
SPDX-License-Identifier: Apache-2.0
-->

# To-do

1. Alternative REPL plugins:

   - `conjure.lua`
     - not actually a REPL, just executes selections in floating windows
   - `sniprun`
     - requires cargo build and installing `klepto` Python module
     - REPL in terminal with code mode is not interactive (cannot enter comments
       into split)
   - `neoterm`
     - uses Vimscript, not Lua

2. Bash Functions from sourced files do not turn up in tab-completion.

3. Get formatting working alongside `codespell` and `trim_whitespaces`.

4. Edit .ipynb (Jupyter) files. Options:

   - [ ] Look into Quarto and `quarto-nvim`
   - [ ] `vim-jukit`
   - [ ] `WhiteBlackGoose/magma-nvim-goose`
   - [ ] `kiyoon/jupynium.nvim`

5. Show Lua version specific (e.g. Lua 5.1) LSP hints.

6. nvim-lint uses `markdownlint` and not `mdl`.

7. Have separate Rmd syntax highlighting for YAML header, markdown body, LaTeX
   blocks, and R code.

8. Separate Rmd formatting for R (styler), LaTeX (texlab), Markdown (prettier),
   and YAML (prettier).

9. Get range formatting working in visual mode for Rmd files.

10. Try `codecompanion.nvim`.
