# To-do

1. Use SPDX standard and set Apache 2.0 headers in all files.

2. Alternative REPL plugins:

   - `conjure.lua`
     - not actually a REPL, just executes selections in floating windows
   - `sniprun`
     - requires cargo build and installing `klepto` Python module
     - REPL in terminal with code mode is not interactive (cannot enter comments
       into split)
   - `neoterm`
     - uses Vimscript, not Lua

3. Bash Functions from sourced files do not turn up in tab-completion.

4. Get formatting working alongside `codespell` and `trim_whitespaces`.

5. Edit .ipynb (Jupyter) files. Options:

   - [ ] Look into Quarto and `quarto-nvim`
   - [ ] `vim-jukit`
   - [ ] `WhiteBlackGoose/magma-nvim-goose`
   - [ ] `kiyoon/jupynium.nvim`

6. Show Lua version specific (e.g. Lua 5.1) LSP hints.

7. nvim-lint uses `markdownlint` and not `mdl`.

8. Have separate Rmd syntax highlighting for YAML header, markdown body, LaTeX
   blocks, and R code.

9. Separate Rmd formatting for R (styler), LaTeX (texlab), Markdown (prettier),
   and YAML (prettier).

10. Get range formatting working in visual mode for Rmd files.

11. Try `codecompanion.nvim`.
