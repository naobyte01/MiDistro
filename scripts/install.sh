#!/bin/bash
set -euo pipefail
IFS=$'\n\t'
# Ejecutar instalación de Zsh
SCRIPT_DIR="$(dirname "$(realpath "$0")")"
ZSH_INSTALL_SCRIPT="$SCRIPT_DIR/install_zsh.sh"

if [ -f "$ZSH_INSTALL_SCRIPT" ]; then
    echo -e "\n🚀 Ejecutando instalación de Zsh..."
    bash "$ZSH_INSTALL_SCRIPT"
else
    echo "⚠️ No se encontró $ZSH_INSTALL_SCRIPT"
fi
