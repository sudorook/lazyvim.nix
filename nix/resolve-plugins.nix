# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0
#
# Map lazy.nvim plugin names to vimPlugins attributes, by package name. Plugins
# defined in extra-plugins.nix map to null.
{names}: let
  # Aliases would only add duplicates and rename warnings.
  pkgs = import <nixpkgs> {config.allowAliases = false;};
  inherit (pkgs) lib vimPlugins;

  extra = import ./extra-plugins.nix {inherit pkgs;};

  # Some attributes throw when evaluated, so skip those.
  nameOf = attr: let
    r = builtins.tryEval (
      if lib.isDerivation vimPlugins.${attr}
      then lib.toLower (lib.getName vimPlugins.${attr})
      else null
    );
  in
    if r.success
    then r.value
    else null;

  index = lib.listToAttrs (
    lib.filter (e: e.name != null) (
      map (attr: lib.nameValuePair (nameOf attr) attr) (lib.attrNames vimPlugins)
    )
  );

  wanted = lib.filter (n: n != "") (lib.splitString "\n" names);
  missing = lib.filter (n: !(extra ? ${n}) && !(index ? ${lib.toLower n})) wanted;
in
  if missing != []
  then throw "Not in nixpkgs; add to nix/extra-plugins.nix or disable in lua/nix/init.lua: ${toString missing}"
  else
    lib.genAttrs wanted (n:
      if extra ? ${n}
      then null
      else index.${lib.toLower n})
