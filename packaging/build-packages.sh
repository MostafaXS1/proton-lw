#!/bin/bash
# Build the RPM and DEB packages for proton-script into dist/.
# Requires: rpmbuild (for the .rpm) and dpkg-deb (for the .deb).
# Run from anywhere; paths are resolved relative to this script.
set -euo pipefail

ROOT="$(cd "$(dirname -- "$0")/.." && pwd)"
cd "$ROOT"
VERSION="0.1.0"
mkdir -p dist bin

echo "==> Extracting standalone bin/proton from proton-install"
sed -n "/<<'__PROTON_SCRIPT_C9F3A7__'/,/^__PROTON_SCRIPT_C9F3A7__$/p" proton-install | sed '1d;$d' > bin/proton.tmp
mv bin/proton.tmp bin/proton
chmod +x bin/proton
bash -n bin/proton

echo "==> RPM (proton-script-${VERSION}-1)"
RPM_TOP="$ROOT/dist/rpmbuild"
mkdir -p "$RPM_TOP"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}
cp bin/proton README.md LICENSE CHANGELOG.md "$RPM_TOP/SOURCES/"
rpmbuild -bb --define "_topdir $RPM_TOP" packaging/proton-script.spec
cp "$RPM_TOP"/RPMS/noarch/*.rpm dist/

echo "==> DEB (proton-script_${VERSION}_all)"
DEB_ROOT="$ROOT/dist/debroot"
rm -rf "$DEB_ROOT"
mkdir -p "$DEB_ROOT/DEBIAN" "$DEB_ROOT/usr/bin" "$DEB_ROOT/usr/share/doc/proton-script"
install -m 0755 bin/proton "$DEB_ROOT/usr/bin/proton"
cp README.md LICENSE CHANGELOG.md "$DEB_ROOT/usr/share/doc/proton-script/"
cp packaging/debian/control "$DEB_ROOT/DEBIAN/control"
installed_kb="$(du -sk --exclude=DEBIAN "$DEB_ROOT" | cut -f1)"
echo "Installed-Size: $installed_kb" >> "$DEB_ROOT/DEBIAN/control"
dpkg-deb --build --root-owner-group "$DEB_ROOT" "dist/proton-script_${VERSION}_all.deb"

echo "Built:"
ls -l dist/*.rpm dist/*.deb
