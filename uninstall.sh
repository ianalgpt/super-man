#!/usr/bin/env bash
# Desinstalador de super-man

set -euo pipefail

MODE="auto"
for arg in "$@"; do
    case "$arg" in
        --user)   MODE="user" ;;
        --system) MODE="system" ;;
        *)
            echo "Uso: sudo bash uninstall.sh   o   bash uninstall.sh --user" >&2
            exit 1
            ;;
    esac
done

if [ "$MODE" = "auto" ]; then
    if [ "${EUID:-$(id -u)}" -eq 0 ]; then
        MODE="system"
    else
        MODE="user"
    fi
fi

if [ "$MODE" = "system" ]; then
    rm -f /usr/local/bin/super-man /etc/super-man.conf
    rm -rf /usr/local/share/super-man
    echo "super-man eliminado de /usr/local."
else
    rm -f "${HOME}/.local/bin/super-man"
    rm -rf "${XDG_DATA_HOME:-$HOME/.local/share}/super-man"
    rm -rf "${XDG_CONFIG_HOME:-$HOME/.config}/super-man"
    echo "super-man eliminado de ${HOME}/.local."
fi
