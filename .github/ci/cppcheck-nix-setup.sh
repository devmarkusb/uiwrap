#!/usr/bin/env bash

set -euo pipefail

# The shared workflow uses nixpkgs#<package>; NIX_PATH does not pin that flake.
# Keep Conan 2.32.0 with dateutil 2.9.0.post0, before the incompatible 4.0.0 update.
registry="${RUNNER_TEMP}/cppcheck-flake-registry.json"
tee "${registry}" >/dev/null <<'JSON'
{
  "version": 2,
  "flakes": [
    {
      "from": {"type": "indirect", "id": "nixpkgs"},
      "to": {
        "type": "github",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "972cdfdf893453abe0c90ab6c0bca54a5a5d4b0b"
      }
    }
  ]
}
JSON

{
  printf 'NIX_CONFIG<<CPPCHECK_NIX_CONFIG\n'
  if [[ -n "${NIX_CONFIG:-}" ]]; then
    printf '%s\n' "${NIX_CONFIG}"
  fi
  printf 'flake-registry = %s\n' "${registry}"
  printf 'CPPCHECK_NIX_CONFIG\n'
} >> "${GITHUB_ENV}"