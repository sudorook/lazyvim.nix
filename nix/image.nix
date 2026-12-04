# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0
#
# Container image with Neovim, this config and all its tools. Build and load it:
#   $(nix-build --no-out-link nix/image.nix) | podman load
{pkgs ? import <nixpkgs> {}}: let
  inherit (pkgs) lib;

  module = import ./module.nix {inherit pkgs lib;};

  config = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [../init.lua ../lua ../lazyvim.json];
  };

  # Copy to the host's clipboard through the terminal. Many terminals refuse to
  # let programs read the clipboard, so paste returns Neovim's own last copy.
  clipboard = pkgs.writeText "clipboard.lua" ''
    local osc52 = require("vim.ui.clipboard.osc52")
    local last = { { "" }, "v" }
    local function copy(reg)
      local send = osc52.copy(reg)
      return function(lines, regtype)
        last = { lines, regtype }
        send(lines)
      end
    end
    local function paste()
      return last
    end
    vim.g.clipboard = {
      name = "OSC 52",
      copy = { ["+"] = copy("+"), ["*"] = copy("*") },
      paste = { ["+"] = paste, ["*"] = paste },
    }
  '';
in
  pkgs.dockerTools.streamLayeredImage {
    name = "lazyvim";
    tag = "latest";

    contents =
      module.environment.systemPackages
      ++ (with pkgs; [
        bashInteractive
        coreutils
        diffutils
        dockerTools.binSh
        dockerTools.caCertificates
        dockerTools.fakeNss
        dockerTools.usrBinEnv
        findutils
        gawk
        git
        gnugrep
        gnused
        less
        procps
      ]);

    # The config is copied rather than linked because LazyVim writes to it.
    extraCommands = ''
      mkdir -p root/.config work
      mkdir -m 1777 tmp
      cp -r --no-preserve=mode ${config} root/.config/nvim
      mkdir root/.config/nvim/plugin
      cp ${clipboard} root/.config/nvim/plugin/clipboard.lua
      printf '[safe]\n\tdirectory = *\n' > root/.gitconfig
    '';

    config = {
      Entrypoint = ["/bin/nvim"];
      WorkingDir = "/work";
      Env = [
        "HOME=/root"
        "PATH=/bin"
        "SHELL=/bin/bash"
        "LANG=C.UTF-8"
        "TERM=xterm-256color"
        "COLORTERM=truecolor"
      ];
    };
  }
