#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0

# Regenerate plugins.json from the LazyVim in <nixpkgs> and this config. Run
# after changing plugins or extras, or when a rebuild says the list is stale.
set -euo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# Print a vimPlugins store path, fetching it if needed.
plugin() {
  local path
  path=$(nix-instantiate --eval --json --readonly-mode \
    -E "(import <nixpkgs> {}).vimPlugins.$1.outPath" | tr -d '"')
  [[ -e $path ]] || path=$(nix-build --no-out-link '<nixpkgs>' -A "vimPlugins.$1")
  echo "$path"
}

lazy=$(plugin lazy-nvim)
lazyvim=$(plugin LazyVim)
names=$(nvim --clean -i NONE -l "$here/dump-plugins.lua" \
  "$(dirname "$here")" "$lazy" "$lazyvim")

json=$(nix-instantiate --eval --strict --json --readonly-mode \
  "$here/resolve-plugins.nix" --argstr names "$names")
sed -e 's/^{/{\n  /' -e 's/,/,\n  /g' -e 's/":/": /g' -e 's/}$/\n}/' \
  <<< "$json" > "$here/plugins.json"
echo "Wrote $(wc -l <<< "$names") plugins to $here/plugins.json"
