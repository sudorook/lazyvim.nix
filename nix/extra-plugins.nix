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

  # For a plugin with no nixpkgs package:
  # "example.nvim" = pkgs.vimUtils.buildVimPlugin {
  #   pname = "example.nvim";
  #   version = "unstable";
  #   src = builtins.fetchGit { url = "..."; rev = "..."; };
  # };
}
