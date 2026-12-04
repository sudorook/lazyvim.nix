# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0
#
# Try this checkout without installing it: run `nix-shell`, then `nvim`.
{pkgs ? import <nixpkgs> {}}: let
  module = import ./nix/module.nix {
    inherit pkgs;
    inherit (pkgs) lib;
  };
in
  pkgs.mkShellNoCC {
    packages = module.environment.systemPackages;
    inherit (module.system) checks;

    # Mirror ~/.config with links, replacing only nvim with this checkout.
    shellHook = ''
      config=$(mktemp -d)
      trap 'rm -r "$config"' EXIT
      ln -s "''${XDG_CONFIG_HOME:-$HOME/.config}"/* "$config"
      ln -sfn ${toString ./.} "$config/nvim"
      export XDG_CONFIG_HOME=$config
    '';
  }
