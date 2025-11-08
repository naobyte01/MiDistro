# ------------------------------------------
# ~/.zshrc personalizado
# ------------------------------------------

# Path to your Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM="${ZSH_CUSTOM:-$ZSH/custom}"

# ---- PATH ----
export PATH="$HOME/bin:$HOME/.local/bin:$PATH"

# ---- Colores disponibles ----
autoload -U colors && colors

# ---- Opciones de Zsh ----
setopt autocd              # Entrar a directorios sin usar cd
setopt correct             # Corrige errores tipográficos en comandos
setopt histignoredups      # No guarda comandos duplicados en el historial
setopt sharehistory        # Comparte historial entre sesiones
setopt inc_append_history  # Guarda comandos al ejecutarlos

# ---- Historial ----
HISTFILE="$HOME/.zsh_history"
HISTSIZE=5000
SAVEHIST=5000

# ---- Plugins ----
plugins=(
    git
    zsh-autosuggestions
    zsh-completions
    sudo
)

# ---- Oh My Zsh ----
ZSH_THEME="clean"
source $ZSH/oh-my-zsh.sh

# ---- Autocompletado ----
# Añadimos zsh-completions al fpath antes de compinit
fpath=($ZSH_CUSTOM/plugins/zsh-completions $fpath)
autoload -U compinit && compinit

# ---- Prompt personalizado (opcional) ----
autoload -Uz vcs_info
precmd() { vcs_info }

# ---- Alias útiles ----
alias cls="clear"
alias cl="clear"
alias python=python3
alias apagar="shutdown now"
alias reiniciar="shutdown -r now"
alias hoy="date \"+%d-%m-%Y\" | xclip -selection clipboard"
alias copiar="pwd | xclip -sel clip"
alias actualizar="sudo apt update && sudo apt upgrade -y"
alias server='python3 -m http.server 8000'
alias carpetas='ls --color=auto -d */'
alias megas='du -sh * | sort -hr'

# ---- zsh-autosuggestions configuración ----
# (Permite ver sugerencias con color tenue)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# ---- zsh-syntax-highlighting (debe ir al final) ----
if [ -f "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
    source "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi
