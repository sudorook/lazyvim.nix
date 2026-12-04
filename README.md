# LazyVim Config

One LazyVim configuration for NixOS and everything else.

- **NixOS:** plugins, parsers and tools come from nixpkgs. Mason is disabled and
  nothing is downloaded at runtime.
- **Elsewhere:** lazy.nvim and mason install everything from upstream.

The wrapper in `nix/module.nix` sets `vim.g.nix_lazyvim`, which selects the mode.

## Install

Clone this repository to `~/.config/nvim`. On NixOS, also import the module and
rebuild:

```nix
imports = [ /home/<user>/.config/nvim/nix/module.nix ];
```

To try it first without installing anything, run `nix-shell` in the checkout, then
`nvim`.

## Changing plugins on NixOS

After adding a plugin or extra, run `nix/update-plugins.sh` and rebuild. The
rebuild fails if the list is out of date, including after a nixpkgs upgrade.

- Not in nixpkgs: add it to `nix/extra-plugins.nix`.
- Not wanted on NixOS: disable it in `lua/nix/init.lua`.
- New language: add its tools to `nix/module.nix`.
