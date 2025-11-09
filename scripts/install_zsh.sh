#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

echo -e "\n🐚 Instalando Zsh..."

# ==============================
# 1️⃣ Instalar Zsh si no está
# ==============================
if ! command -v zsh &>/dev/null; then
    sudo apt install -y -qq zsh
    echo "✅ Zsh instalado correctamente."
else
    echo "ℹ️ Zsh ya está instalado."
fi

# ==============================
# 2️⃣ Establecer Zsh como shell predeterminado
# ==============================
if [ "$SHELL" != "$(which zsh)" ]; then
    echo -e "\n⚙️  Cambiando shell predeterminado a Zsh..."
    chsh -s "$(which zsh)" "$USER" || echo "⚠️ No se pudo cambiar el shell (puede necesitar reinicio manual)"
fi

# ==============================
# 3️⃣ Instalar oh-my-zsh
# ==============================
OMZ_DIR="$HOME/.oh-my-zsh"
if [ ! -d "$OMZ_DIR" ]; then
    echo -e "\n⬇️ Instalando oh-my-zsh..."
    git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$OMZ_DIR"
    echo "✅ oh-my-zsh instalado en $OMZ_DIR"
else
    echo "ℹ️ oh-my-zsh ya está instalado. Actualizando..."
    git -C "$OMZ_DIR" pull --quiet || echo "⚠️ No se pudo actualizar oh-my-zsh."
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# ==============================
# 4️⃣ Instalar plugins populares
# ==============================
echo -e "\n🔌 Instalando plugins de Zsh..."

declare -A PLUGINS=(
    ["zsh-autosuggestions"]="https://github.com/zsh-users/zsh-autosuggestions"
    ["zsh-syntax-highlighting"]="https://github.com/zsh-users/zsh-syntax-highlighting.git"
    ["zsh-completions"]="https://github.com/zsh-users/zsh-completions"
)

for plugin in "${!PLUGINS[@]}"; do
    TARGET="$ZSH_CUSTOM/plugins/$plugin"
    if [ ! -d "$TARGET" ]; then
        echo "⬇️ Clonando $plugin..."
        git clone --depth=1 "${PLUGINS[$plugin]}" "$TARGET"
        echo "✅ $plugin instalado en $TARGET"
    else
        echo "ℹ️ $plugin ya está instalado."
        git -C "$TARGET" pull --quiet || echo "⚠️ No se pudo actualizar $plugin."
    fi
done
# ==============================
# 6️⃣ Copiar archivo .zshrc personalizado
# ==============================
ZSHRC_SOURCE="$(dirname "$(realpath "$0")")/../configs/.zshrc"
ZSHRC_TARGET="$HOME/.zshrc"

if [ -f "$ZSHRC_SOURCE" ]; then
    echo -e "\n🧩 Restaurando configuración de Zsh personalizada..."
    cp -f "$ZSHRC_SOURCE" "$ZSHRC_TARGET"
    chown "$USER:$USER" "$ZSHRC_TARGET"
    echo "✅ ~/.zshrc restaurado desde $ZSHRC_SOURCE"
else
    echo -e "\n⚠️ No se encontró el archivo de configuración en $ZSHRC_SOURCE"
    echo "➡️ Se usará la plantilla predeterminada de oh-my-zsh."

    TEMPLATE="$HOME/.oh-my-zsh/templates/zshrc.zsh-template"
    if [ -f "$TEMPLATE" ]; then
        cp "$TEMPLATE" "$ZSHRC_TARGET"
        chown "$USER:$USER" "$ZSHRC_TARGET"
        echo "✅ ~/.zshrc creado desde plantilla por defecto."
    else
        echo "❌ No se pudo encontrar ninguna plantilla de configuración."
    fi
fi
