# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0
#
# NixOS module: installs Neovim, and fails the rebuild if plugins.txt is stale.
{pkgs, ...}: let
  lazyvim = import ./. {inherit pkgs;};
in {
  environment.systemPackages = [lazyvim.neovim];
  system.checks = [lazyvim.checkPlugins];
}
