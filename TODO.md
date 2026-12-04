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

3. Don't hard-code Python path in `nvim-dap-python`.

4. Bash Functions from sourced files do not turn up in tab-completion.

5. Get formatting working alongside `codespell` and `trim_whitespaces`.

6. Edit .ipynb (Jupyter) files. Options:

   - [ ] Look into Quarto and `quarto-nvim`
   - [ ] `vim-jukit`
   - [ ] `WhiteBlackGoose/magma-nvim-goose`
   - [ ] `kiyoon/jupynium.nvim`

7. Show Lua version specific (e.g. Lua 5.1) LSP hints.

8. nvim-lint and none-ls are hard-coded to `markdownlint` and not `mdl` (see
   markdownlint.lua files in both repos).

9. conform.nvim is not finding locally-installed `rufo`, so using none-ls
   instead.

10. Have separate Rmd syntax highlighting for YAML header, markdown body, LaTeX
    blocks, and R code.

11. Separate Rmd formatting for R (styler), LaTeX (texlab), Markdown (prettier),
    and YAML (prettier).

12. Get range formatting working in visual mode for Rmd files.
