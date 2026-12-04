# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0
#
# Plugins that are not in nixpkgs, or that replace the nixpkgs version. Keys are
# lazy.nvim plugin names. Pinned by commit; change `rev` to update.
{pkgs}: {
  "nightfox.nvim" = pkgs.vimPlugins.nightfox-nvim.overrideAttrs {
    version = "tweak";
    src = builtins.fetchGit {
      url = "https://github.com/sudorook/nightfox.nvim.git";
      ref = "tweak";
      rev = "3393dd8b44bdf48b65ab08f77e6347b26a099742";
    };
  };

  # The one package whose name doesn't match its repository's.
  "Comment.nvim" = pkgs.vimPlugins.comment-nvim;

  # R.nvim expects its own folder to be writable, which the store isn't.
  "R.nvim" = pkgs.vimPlugins.R-nvim.overrideAttrs {
    # It packs nvimcom with the store's read-only modes, so R can't unpack it.
    postPatch = ''
      substituteInPlace lua/r/server.lua \
        --replace-fail '"--no-xattrs",' '"--no-xattrs", "--mode=u+w",'
    '';
    # It runs `make` here at startup; building now leaves that nothing to do.
    buildPhase = "make -C rnvimserver";
  };

  # For a plugin with no nixpkgs package:
  # "example.nvim" = pkgs.vimUtils.buildVimPlugin {
  #   pname = "example.nvim";
  #   version = "unstable";
  #   src = builtins.fetchGit { url = "..."; rev = "..."; };
  # };
}
