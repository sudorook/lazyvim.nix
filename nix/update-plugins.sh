#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 sudorook
# SPDX-License-Identifier: Apache-2.0

# Regenerate plugins.txt. Run after changing plugins or extras, or when a rebuild
# says the list is out of date.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"
list=$(nix-build --no-out-link -A pluginList)
cat "$list" > plugins.txt
