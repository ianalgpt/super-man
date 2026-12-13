#!/usr/bin/env bash
# Instalador de super-man (funciona OFFLINE desde pendrive/carpeta local y ONLINE desde GitHub)

set -euo pipefail

DEFAULT_REPO="TU-USUARIO/super-man"
DEFAULT_BRANCH="main"

REPO="${SUPERMAN_REPO:-$DEFAULT_REPO}"
BRANCH="${SUPERMAN_BRANCH:-$DEFAULT_BRANCH}"
INSTALL_MODE="auto"

for arg in "$@"; do
    case "$arg" in
        --user)
            INSTALL_MODE="user"
            ;;
        --system)
            INSTALL_MODE="system"
            ;;
        --repo=*)
            REPO="${arg#*=}"
            ;;
        --branch=*)
            BRANCH="${arg#*=}"
            ;;
        -h|--help)
            cat <<EOF
Uso:
  sudo bash install.sh             Instala super-man para todos los usuarios (/usr/local)
  bash install.sh --user           Instala super-man solo para tu usuario (~/.local, sin sudo)
  bash install.sh --repo=USR/REPO  Configura el repositorio de GitHub para futuras actualizaciones
EOF
            exit 0
            ;;
        *)
            echo "Opción no reconocida: $arg (usa --help para ver las opciones)" >&2
            exit 1
            ;;
    esac
done

if [ "$INSTALL_MODE" = "auto" ]; then
    if [ "${EUID:-$(id -u)}" -eq 0 ]; then
        INSTALL_MODE="system"
    else
        INSTALL_MODE="user"
    fi
fi

if [ "$INSTALL_MODE" = "system" ]; then
    if [ "${EUID:-$(id -u)}" -ne 0 ]; then
        echo "Error: la instalación en sistema (/usr/local) requiere root." >&2
        echo "Ejecuta: sudo bash install.sh   (o usa: bash install.sh --user)" >&2
        exit 1
    fi
    BIN_DIR="/usr/local/bin"
    DATA_DIR="/usr/local/share/super-man"
    CFG_FILE="/etc/super-man.conf"
else
    BIN_DIR="${HOME}/.local/bin"
    DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/super-man"
    CFG_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/super-man/config"
fi

SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

TMP_DIR="$(mktemp -d)"
cleanup() {
    rm -rf "$TMP_DIR"
}
trap cleanup EXIT

download_file() {
    local url="$1"
    local dest="$2"
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$url" -o "$dest"
    elif command -v wget >/dev/null 2>&1; then
        wget -qO "$dest" "$url"
    else
        echo "Error: necesitas 'curl' o 'wget' para instalar desde internet." >&2
        exit 1
    fi
}

if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/bin/super-man" ] && [ -f "$SCRIPT_DIR/docs/super-man.md" ]; then
    echo "[1/3] Instalando super-man en modo LOCAL / OFFLINE desde: $SCRIPT_DIR"
    cp "$SCRIPT_DIR/bin/super-man" "$TMP_DIR/super-man"
    cp "$SCRIPT_DIR/docs/super-man.md" "$TMP_DIR/super-man.md"
else
    if [ "$REPO" = "TU-USUARIO/super-man" ]; then
        echo "Error: edita DEFAULT_REPO en install.sh con tu usuario de GitHub (o pasa --repo=usuario/super-man)." >&2
        exit 1
    fi
    BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}"
    echo "[1/3] Descargando super-man desde https://github.com/${REPO} (${BRANCH})..."
    download_file "${BASE_URL}/bin/super-man" "$TMP_DIR/super-man"
    download_file "${BASE_URL}/docs/super-man.md" "$TMP_DIR/super-man.md"
fi

# Asegurar saltos de línea UNIX (LF) por si los archivos pasaron por Windows
sed -i 's/\r$//' "$TMP_DIR/super-man" "$TMP_DIR/super-man.md"

echo "[2/3] Copiando archivos a ${BIN_DIR} y ${DATA_DIR}..."
mkdir -p "$BIN_DIR" "$DATA_DIR"
install -m 755 "$TMP_DIR/super-man" "$BIN_DIR/super-man"
install -m 644 "$TMP_DIR/super-man.md" "$DATA_DIR/super-man.md"

# Si el repositorio ya fue configurado, guardarlo para que 'super-man --update' funcione directamente
if [ "$REPO" != "TU-USUARIO/super-man" ]; then
    mkdir -p "$(dirname "$CFG_FILE")"
    cat > "$CFG_FILE" <<EOF
SUPERMAN_REPO="${REPO}"
SUPERMAN_BRANCH="${BRANCH}"
EOF
fi

echo "[3/3] ¡Instalación completada!"
echo ""
echo "  Ejecutable : ${BIN_DIR}/super-man"
echo "  Manual     : ${DATA_DIR}/super-man.md"
echo ""

# Comprobar si BIN_DIR está en el PATH (solo relevante en --user)
if [ "$INSTALL_MODE" = "user" ]; then
    case ":${PATH}:" in
        *":${BIN_DIR}:"*) ;;
        *)
            echo "AVISO: '${BIN_DIR}' no está en tu PATH actual."
            echo "Ejecuta esto una sola vez y abre una nueva terminal:"
            echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc && source ~/.bashrc"
            echo ""
            ;;
    esac
fi

echo "Prueba ahora:"
echo "  super-man              # Abre el manual completo (busca con '/')"
echo "  super-man cuotas       # Filtra directamente por tema o comando"
echo "  super-man -l           # Lista todos los temas disponibles"
echo "  super-man --help       # Ver todas las opciones"
