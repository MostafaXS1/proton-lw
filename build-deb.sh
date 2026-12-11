#!/bin/bash
# Build the proton-script DEB into dist/.
# Requires: dpkg-deb. Run from anywhere.
# Extracts the standalone bin/proton fresh from proton-install first,
# so the package always matches the installer (source of truth).
set -euo pipefail

ROOT="$(cd "$(dirname -- "$0")" && pwd)"
cd "$ROOT"
VERSION="0.0.1.1"   # keep in sync with packaging/debian/control
mkdir -p dist bin

echo "==> Extracting standalone bin/proton from proton-install"
sed -n "/<<'__PROTON_SCRIPT_C9F3A7__'/,/^__PROTON_SCRIPT_C9F3A7__$/p" proton-install | sed '1d;$d' > bin/proton.tmp
mv bin/proton.tmp bin/proton
chmod +x bin/proton
bash -n bin/proton

echo "==> DEB (proton-script_${VERSION}_all)"
DEB_ROOT="$ROOT/dist/debroot"
rm -rf "$DEB_ROOT"
mkdir -p "$DEB_ROOT/DEBIAN" "$DEB_ROOT/usr/bin" "$DEB_ROOT/usr/share/doc/proton-script"
install -m 0755 bin/proton "$DEB_ROOT/usr/bin/proton"
cp README.md LICENSE CHANGELOG.md "$DEB_ROOT/usr/share/doc/proton-script/"
install -D -m 0644 assets/icon.svg "$DEB_ROOT/usr/share/icons/hicolor/scalable/apps/proton-script.svg"
cp packaging/debian/control "$DEB_ROOT/DEBIAN/control"
installed_kb="$(du -sk --exclude=DEBIAN "$DEB_ROOT" | cut -f1)"
echo "Installed-Size: $installed_kb" >> "$DEB_ROOT/DEBIAN/control"
dpkg-deb --build --root-owner-group "$DEB_ROOT" "dist/proton-script_${VERSION}_all.deb"
rm -rf "$DEB_ROOT"

echo "Built:"
ls -l dist/*.deb
