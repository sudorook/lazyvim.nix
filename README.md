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

## Container image

To use this on a system without Nix, such as Windows, build an image and copy it
over:

```sh
$(nix-build --no-out-link nix/image.nix) | gzip > lazyvim.tar.gz
```

On the other system, load it once, then run it in the folder you want to edit:

```sh
podman load -i lazyvim.tar.gz
podman run -it --rm -v "${PWD}:/work" lazyvim
```
