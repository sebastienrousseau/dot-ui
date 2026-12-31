#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 OR MIT
# Copyright (c) 2026 Sebastien Rousseau
#
# version.sh         prints the version
# version.sh check   fails unless CHANGELOG.md has a section for it
# version.sh notes   prints that section, without its heading
#
# The file VERSION is the one place that says it. The dot family releases
# together, all with the same version.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
version="$(<VERSION)"
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
  echo "version.sh: '$version' is no version" >&2
  exit 1
}
notes() { awk -v head="## [$version]" 'index($0, head) == 1 { on = 1; next } /^## / { on = 0 } on' CHANGELOG.md; }
case "${1:-}" in
  "") echo "$version" ;;
  notes) notes ;;
  check)
    [[ -n "$(notes | tr -d '[:space:]')" ]] || {
      echo "version.sh: CHANGELOG.md says nothing about $version" >&2
      exit 1
    }
    ;;
  *)
    echo "usage: version.sh [check|notes]" >&2
    exit 2
    ;;
esac
