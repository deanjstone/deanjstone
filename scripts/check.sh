#!/usr/bin/env bash
# The local check and the CI check: no private value in the tree.
# Needs git, tar and gitleaks on PATH. A matched value is never printed.
set -euo pipefail
root="$(git rev-parse --show-toplevel)"
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
git -C "$root" ls-files -z --cached --others --exclude-standard \
  | tar -C "$root" --null -T - -cf - \
  | tar -x -C "$workdir"
gitleaks dir "$workdir" --config "$root/.gitleaks.toml" --redact=100 --no-banner --exit-code 1
