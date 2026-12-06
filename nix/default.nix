# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0
#
# Neovim with LazyVim's plugins, parsers and tools from nixpkgs. The Lua config
# itself is read from ~/.config/nvim.
{pkgs ? import <nixpkgs> {}}: let
  inherit (pkgs) lib vimPlugins;

  config = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [../init.lua ../lua ../lazyvim.json];
  };

  extraPlugins = import ./extra-plugins.nix {inherit pkgs;};

  # nixpkgs names plugins after their repository, with dashes for dots.
  getPlugin = name:
    extraPlugins.${name}
    or vimPlugins.${lib.replaceStrings ["."] ["-"] name}
    or (throw "${name} is not in nixpkgs. Add it to nix/extra-plugins.nix or disable it in lua/nix/init.lua.");

  plugins = pkgs.linkFarm "lazy-plugins" (
    lib.genAttrs (lib.splitString "\n" (lib.fileContents ./plugins.txt)) getPlugin
  );

  parsers = pkgs.symlinkJoin {
    name = "treesitter-parsers";
    paths = vimPlugins.nvim-treesitter.withAllGrammars.dependencies;
  };

  # R.nvim's companion R package. Otherwise it asks to install this at startup.
  # Built from the same source as the plugin, or R.nvim rejects it.
  nvimcom = let
    inherit (getPlugin "R.nvim") src;
  in
    pkgs.rPackages.buildRPackage {
      name = "nvimcom";
      inherit src;
      sourceRoot = "${src.name}/nvimcom";
    };

  neovim = pkgs.wrapNeovim pkgs.neovim-unwrapped {
    viAlias = true;
    vimAlias = true;
    withPython3 = true;
    withNodeJs = true;
    withRuby = false;
    wrapperArgs = [
      "--suffix" # after PATH, so a project's own tools win
      "PATH"
      ":"
      (lib.makeBinPath (import ./tools.nix {inherit pkgs;}))
      "--suffix"
      "R_LIBS_SITE"
      ":"
      "${nvimcom}/library"
      "--add-flags"
      ''--cmd "lua vim.g.nix_lazyvim = { plugins = '${plugins}', parsers = '${parsers}' }"''
    ];
  };

  # The plugins the config enables, which plugins.txt must match.
  pluginList =
    pkgs.runCommand "plugins.txt" {nativeBuildInputs = [pkgs.neovim-unwrapped];}
    ''
      export HOME=$TMPDIR
      nvim --clean -i NONE -l ${./dump-plugins.lua} \
        ${config} ${vimPlugins.lazy-nvim} ${vimPlugins.LazyVim} > $out
    '';

  checkPlugins = pkgs.runCommand "lazyvim-check-plugins" {} ''
    if ! diff ${./plugins.txt} ${pluginList}; then
      echo "nix/plugins.txt is out of date. Run nix/update-plugins.sh." >&2
      exit 1
    fi
    touch $out
  '';
in {
  inherit config neovim pluginList checkPlugins;
}
