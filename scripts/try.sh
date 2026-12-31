#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0 OR MIT
# Copyright (c) 2026 Sebastien Rousseau
#
# try.sh DIR SYSTEM: on the system an archive is for, unpack it, look for the
# licence texts and the manual page, and start the program, which must print the version.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
version="$("$here/version.sh")"
archive="$1/dot-ui-$version-$2.tar.gz"
work="$(mktemp -d)"
trap 'rm -rf "${work:?}"' EXIT
# From standard input: the tar of Windows reads C:\ in a name as a computer.
tar -xzf - -C "$work" <"$archive"
for file in LICENSE-APACHE LICENSE-MIT THIRD-PARTY-LICENSES.txt dot-ui.1; do
  [[ -s "$work/$file" ]] || {
    echo "try.sh: no $file in $archive" >&2
    exit 1
  }
done
suffix=""
[[ "$2" != windows-* ]] || suffix=.exe
said="$("$work/dot-ui$suffix" --version | tr -d '\r')"
[[ "$said" == "dot-ui $version" ]] || {
  echo "try.sh: it says '$said', not 'dot-ui $version'" >&2
  exit 1
}
echo "try.sh: OK (${archive##*/})"
