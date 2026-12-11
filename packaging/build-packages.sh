#!/bin/bash
# Build both packages (RPM + DEB) into dist/ by delegating to the
# top-level build-rpm.sh / build-deb.sh scripts.
set -euo pipefail

ROOT="$(cd "$(dirname -- "$0")/.." && pwd)"
"$ROOT/build-rpm.sh"
"$ROOT/build-deb.sh"
