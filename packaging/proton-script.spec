Name:           proton-script
Version:        0.0.1.1
Release:        1%{?dist}
Summary:        Run Windows games and programs through GE-Proton, launcher-free
License:        MIT
BuildArch:      noarch
Source0:        proton
Source1:        README.md
Source2:        LICENSE
Source3:        CHANGELOG.md
Source4:        icon.svg

# Runtime dependencies. yad is required for the graphical dialogs
# (the runner itself falls back to a terminal UI without it, but the
# packaged experience includes dialogs). curl/tar/gzip/file are used
# for GE-Proton downloads and MIME detection; python3, MangoHud,
# vkBasalt and GameMode remain optional enhancements, not requirements.
Requires:       yad
Requires:       bash
Requires:       coreutils
Requires:       curl
Requires:       tar
Requires:       gzip
Requires:       file

%description
proton-script makes running Windows games and programs feel like running
a native executable: one small Bash runner around GE-Proton, one shared
persistent Windows prefix under your home folder, no launcher, no library,
no account and no background service. Installed Windows apps appear in
your desktop menu like native apps.

%prep
%build

%install
install -D -m 0755 %{SOURCE0} %{buildroot}%{_bindir}/proton
install -D -m 0644 %{SOURCE1} %{buildroot}%{_datadir}/doc/%{name}/README.md
install -D -m 0644 %{SOURCE2} %{buildroot}%{_datadir}/doc/%{name}/LICENSE
install -D -m 0644 %{SOURCE3} %{buildroot}%{_datadir}/doc/%{name}/CHANGELOG.md
install -D -m 0644 %{SOURCE4} %{buildroot}%{_datadir}/icons/hicolor/scalable/apps/proton-script.svg

%files
%{_bindir}/proton
%{_datadir}/doc/%{name}/README.md
%{_datadir}/doc/%{name}/LICENSE
%{_datadir}/doc/%{name}/CHANGELOG.md
%{_datadir}/icons/hicolor/scalable/apps/proton-script.svg

%changelog
* Fri Dec 11 2026 proton-script contributors <noreply@localhost> - 0.0.1.1-1
- Initial pre-release package: standalone proton runner with yad dialogs
  and terminal fallback.
