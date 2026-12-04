# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0
#
# Try this checkout without installing it: run `nix-shell`, then `nvim`.
{pkgs ? import <nixpkgs> {}}: let
  lazyvim = import ./nix {inherit pkgs;};
in
  pkgs.mkShellNoCC {
    packages = [lazyvim.neovim];
    inherit (lazyvim) checkPlugins;

    # Mirror ~/.config with links, replacing only nvim with this checkout.
    shellHook = ''
      config=$(mktemp -d)
      trap 'rm -r "$config"' EXIT
      ln -s "''${XDG_CONFIG_HOME:-$HOME/.config}"/* "$config"
      ln -sfn ${toString ./.} "$config/nvim"
      export XDG_CONFIG_HOME=$config
    '';
  }
