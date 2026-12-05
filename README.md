<!--
SPDX-FileCopyrightText: 2026 sudorook
SPDX-License-Identifier: Apache-2.0
-->

# LazyVim Config

One [LazyVim](https://www.lazyvim.org) configuration for NixOS and everything
else.

- **NixOS:** plugins, parsers and tools come from nixpkgs. Mason is disabled.
- **Elsewhere:** lazy.nvim and Mason install everything from upstream.

The Neovim wrapper in `nix/default.nix` sets `vim.g.nix_lazyvim`, which selects
the mode.

## Install

Back up any existing `~/.config/nvim`, then clone this repository there. Use a
[Nerd Font](https://www.nerdfonts.com) in your terminal.

### NixOS

Import the module and rebuild. It installs its own `nvim`, so remove any other
Neovim package from your configuration.

```nix
imports = [ /home/<user>/.config/nvim/nix/module.nix ];
```

To try it first, run `nix-shell` in the clone, then `nvim`. Your existing Neovim
configuration is not changed.

### Flakes and Home Manager

Neither is required. With flakes, add this repository as an input with
`flake = false` and import the module from it:

```nix
inputs.lazyvim = {
  url = "github:<owner>/<repo>";
  flake = false;
};

# In the NixOS configuration's modules:
"${inputs.lazyvim}/nix/module.nix"
```

Keep the clone in `~/.config/nvim` on the same commit as the input. Set
`NIX_PATH` to the flake's nixpkgs when running `nix/update-plugins.sh`.

Home Manager can't import the module, but it can install the same Neovim:

```nix
home.packages = [(import /path/to/clone/nix {inherit pkgs;}).neovim];
```

### Other systems

Install Neovim 0.11.4 or later, Git, a C compiler, `curl` and `unzip`. Mason
also needs Node.js, Python, Go, Rust, Ruby and Java to install the tools for
those languages.

Start `nvim` and wait for the plugins and tools to install.

Tested on Arch Linux. Other Linux distributions should work the same way.

- **macOS:** should work. Get the C compiler from the Xcode command line tools
  (`xcode-select --install`). Not tested.
- **Windows:** use the [container image](#container-image). A native install may
  work, but building treesitter parsers needs a C compiler on `PATH`, and some
  tools have no Windows version, including the Bash debugger. Not tested.
- **Nix outside NixOS:** `nix/module.nix` works only on NixOS, and some tools in
  `nix/tools.nix` don't build on macOS. Install as on other systems.

## Making changes

| To                             | Edit                                          |
| ------------------------------ | --------------------------------------------- |
| Add or configure a plugin      | `lua/plugins/`                                |
| Turn on a LazyVim extra        | `lazyvim.json`, or run `:LazyExtras`          |
| Change something on NixOS only | `lua/nix/init.lua`                            |
| Add a tool on NixOS            | `nix/tools.nix`                               |
| Add a tool elsewhere           | `ensure_installed` in `lua/plugins/mason.lua` |

On NixOS, run `nix/update-plugins.sh` after adding a plugin or extra, then
rebuild. The rebuild fails if the plugin list is out of date, which can also
happen after a nixpkgs upgrade.

If a plugin isn't in nixpkgs, add it to `nix/extra-plugins.nix`. Plugins there
are pinned, so change `rev` to update them.

## Good to know

- **Formatting** follows the project's own settings. The defaults in
  `lua/plugins/conform.lua` apply only when there are none.
- **Tools** from a project's `nix-shell` take priority over the bundled ones. If
  it provides R, include the `languageserver` package.
- **Debugging** is set up for Bash, C, C++, Go, JavaScript, Lua, Python, Ruby,
  Rust and TypeScript. For R, use `browser()` with R.nvim. Kotlin's debugger is
  not in nixpkgs.

## Container image

To use this on a system without Nix, build an image and copy it over. It is
about 11 GiB once loaded.

```sh
$(nix-build --no-out-link nix/image.nix) | gzip > lazyvim.tar.gz
```

Keep the `$( )`: `nix-build` prints the path of a script that writes the image.

On the other system, load it once, then run it in the folder you want to edit:

```sh
podman load -i lazyvim.tar.gz
podman run -it --rm -v "${PWD}:/work" lazyvim
```

Only files in that folder are kept. Yanking copies to the host's clipboard if
the terminal supports OSC 52. To paste from the host, use the terminal's paste
shortcut.

## License

[Apache 2.0](LICENSES/Apache-2.0.txt)
