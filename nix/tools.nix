# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0
#
# Language servers, formatters, linters and debuggers, available inside Neovim.
{pkgs}: let
  inherit (pkgs) lib;

  # LazyVim calls the JavaScript debugger by its mason name.
  js-debug-adapter = pkgs.writeShellScriptBin "js-debug-adapter" ''
    exec ${lib.getExe pkgs.vscode-js-debug} "$@"
  '';

  # Connects nvim-dap to bashdb. Not in nixpkgs, so it comes from Open VSX.
  bash-debug-adapter =
    pkgs.runCommand "bash-debug-adapter-0.3.9" {
      src = pkgs.fetchurl {
        url = "https://open-vsx.org/api/rogalmic/bash-debug/0.3.9/file/rogalmic.bash-debug-0.3.9.vsix";
        sha256 = "7fc154642bf3fcfa27a903fd44235bc902d93e737939c7b411ece6fe10f5f458";
      };
      nativeBuildInputs = [pkgs.makeWrapper pkgs.unzip];
    } ''
      mkdir -p $out/share
      unzip -q $src 'extension/*' -d $out/share
      makeWrapper ${lib.getExe pkgs.nodejs} $out/bin/bash-debug-adapter \
        --add-flags $out/share/extension/out/bashDebug.js \
        --suffix PATH : ${lib.makeBinPath [pkgs.coreutils pkgs.procps]}
    '';
in
  with pkgs; [
    # General
    curl
    fd
    gcc
    git
    gnumake
    lazygit
    nodejs
    ripgrep
    tree-sitter
    unzip
    wget

    # Ansible
    ansible
    ansible-language-server
    ansible-lint

    # C, C++, CMake
    clang-tools
    cmake
    cmake-format
    cmake-lint
    neocmakelsp
    vscode-extensions.vadimcn.vscode-lldb.adapter # codelldb

    # Docker
    docker-compose-language-service
    dockerfile-language-server
    hadolint

    # Go
    delve
    go
    gofumpt
    golangci-lint
    gomodifytags
    gopls
    gotools
    impl

    # Kotlin (kotlin-debug-adapter is not in nixpkgs)
    kotlin-language-server
    ktlint

    # Lua
    lua-language-server
    stylua

    # Markdown
    markdown-toc
    markdownlint-cli2
    marksman

    # Nix
    alejandra
    nil
    statix

    # Python
    black
    pyright
    python3Packages.debugpy
    ruff

    # R
    air-formatter
    (rWrapper.override {packages = [rPackages.languageserver];})

    # Ruby
    (ruby.withPackages (ps: [ps.debug ps.erb-formatter ps.rubocop ps.ruby-lsp]))

    # Rust
    cargo
    rust-analyzer
    rustc
    rustfmt

    # Shell
    bash-debug-adapter
    bash-language-server
    bashdb
    fish
    shellcheck
    shfmt

    # SQL, TeX, TOML
    sqlfluff
    taplo
    texlab
    texliveMedium

    # Web, JSON, YAML
    js-debug-adapter
    prettier
    tailwindcss-language-server
    vscode-langservers-extracted
    vtsls
    yaml-language-server

    # Zig
    zig
    zls
  ]
