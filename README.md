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

This is a personal configuration. To make it your own, start with
`lua/plugins/theme.lua`, which uses my fork of nightfox.nvim, then see
[Making changes](#making-changes).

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
  url = "github:sudorook/lazyvim.nix";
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

### Add a plugin

Create a file in `lua/plugins/` with a [lazy.nvim](https://lazy.folke.io) spec:

```lua
return {
  { "author/plugin.nvim", opts = {} },
}
```

Elsewhere, restart `nvim` and lazy.nvim installs it. On NixOS:

1. Run `nix/update-plugins.sh`.
2. Rebuild. If it stops with `plugin.nvim is not in nixpkgs`, add the plugin to
   `nix/extra-plugins.nix`, following the example at the end of that file, and
   rebuild again.

To turn off one of LazyVim's plugins, add it with `enabled = false`, as in
`lua/plugins/disable.lua`.

### Use your own fork

Point the spec at the fork. Elsewhere, that is all:

```lua
{ "you/plugin.nvim", branch = "my-branch" }
```

On NixOS, the spec's repository and branch are ignored, because plugins come
from Nix. Also add the fork to `nix/extra-plugins.nix`:

```nix
"plugin.nvim" = pkgs.vimPlugins.plugin-nvim.overrideAttrs {
  src = builtins.fetchGit {
    url = "https://github.com/you/plugin.nvim.git";
    ref = "my-branch";
    rev = "<full commit hash>";
  };
};
```

- The key is the plugin's lazy.nvim name: the last part of the repository path.
  If the fork's repository has a different name, use that name and run
  `nix/update-plugins.sh`.
- `rev` pins the version and `ref` names the branch it is on. Nix does not
  follow the branch, so change `rev` to update.
- If the plugin isn't in nixpkgs, use `pkgs.vimUtils.buildVimPlugin` instead, as
  in the example at the end of the file.

The `nightfox.nvim` entry is a working example.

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
about 11 GiB once loaded. Building needs Nix on Linux; on macOS, Nix also needs
a Linux builder.

```sh
$(nix-build --no-out-link nix/image.nix) | gzip > lazyvim.tar.gz
```

Keep the `$( )`: `nix-build` prints the path of a script that writes the image.

On the other system, load it once, then run it in the folder you want to edit:

```sh
podman load -i lazyvim.tar.gz
podman run -it --rm -v "${PWD}:/work" lazyvim
```

Docker works the same way with `docker load` and `docker run`.

- Only files in that folder are kept.
- The config is copied in when the image is built. Rebuild the image after
  changing it.
- Neovim runs as root in the container. With rootless Podman, files it creates
  belong to you on the host; with Docker, they belong to root.
- Yanking copies to the host's clipboard if the terminal supports OSC 52. To
  paste from the host, use the terminal's paste shortcut.

## License

[Apache 2.0](LICENSES/Apache-2.0.txt)
