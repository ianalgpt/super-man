Name:           super-man
Version:        1.0.0
Release:        1%{?dist}
Summary:        Manual práctico de Linux (Fedora / ASO) para terminal

License:        MIT
URL:            https://github.com/TU-USUARIO/super-man
Source0:        %{url}/archive/refs/tags/v%{version}.tar.gz

BuildArch:      noarch
Requires:       bash
Requires:       gawk
Requires:       less
Recommends:     glow

%description
super-man es una alternativa práctica al comando man clásico: abre un manual
propio en Markdown con ejemplos copiables, índice rápido, filtrado por comando
o palabra clave en español y búsqueda interactiva con '/'.

%prep
%autosetup -n %{name}-%{version}

%build
# No requiere compilación (script Bash + documento Markdown)

%install
install -Dm755 bin/super-man %{buildroot}%{_bindir}/super-man
install -Dm644 docs/super-man.md %{buildroot}%{_datadir}/super-man/super-man.md

%files
%doc README.md
%{_bindir}/super-man
%{_datadir}/super-man/super-man.md

%changelog
* Sun Dec 13 2026 Autor <autor@example.com> - 1.0.0-1
- Primera versión empaquetada de super-man para Fedora
