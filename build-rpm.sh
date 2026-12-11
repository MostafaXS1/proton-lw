#!/bin/bash
# Build the proton-script RPM into dist/.
# Requires: rpmbuild. Run from anywhere.
# Extracts the standalone bin/proton fresh from proton-install first,
# so the package always matches the installer (source of truth).
set -euo pipefail

ROOT="$(cd "$(dirname -- "$0")" && pwd)"
cd "$ROOT"
VERSION="0.0.1.1"   # keep in sync with packaging/proton-script.spec
mkdir -p dist bin

echo "==> Extracting standalone bin/proton from proton-install"
sed -n "/<<'__PROTON_SCRIPT_C9F3A7__'/,/^__PROTON_SCRIPT_C9F3A7__$/p" proton-install | sed '1d;$d' > bin/proton.tmp
mv bin/proton.tmp bin/proton
chmod +x bin/proton
bash -n bin/proton

echo "==> RPM (proton-script-${VERSION}-1)"
RPM_TOP="$ROOT/dist/rpmbuild"
mkdir -p "$RPM_TOP"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}
cp bin/proton README.md LICENSE CHANGELOG.md assets/icon.svg "$RPM_TOP/SOURCES/"
rpmbuild -bb --define "_topdir $RPM_TOP" packaging/proton-script.spec
cp "$RPM_TOP"/RPMS/noarch/*.rpm dist/
rm -rf "$RPM_TOP"

echo "Built:"
ls -l dist/*.rpm
