# XDG DIRECTORIES
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

# ZINIT
ZINIT_HOME="${XDG_DATA_HOME}/zinit/zinit.git"

if [[ ! -d "$ZINIT_HOME" ]]; then
    mkdir -p "${ZINIT_HOME:h}"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "${ZINIT_HOME}/zinit.zsh"

# ZSH VI MODE
ZVM_CURSOR_STYLE_ENABLED=true
ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BLINKING_BEAM
ZVM_NORMAL_MODE_CURSOR=$ZVM_CURSOR_BLINKING_BLOCK
ZVM_OPPEND_MODE_CURSOR=$ZVM_CURSOR_BLINKING_UNDERLINE

zinit light jeffreytse/zsh-vi-mode

# COMPLETIONS
zinit light zsh-users/zsh-completions

autoload -Uz compinit

ZSH_CACHE_DIR="${XDG_CACHE_HOME}/zsh"
mkdir -p "$ZSH_CACHE_DIR"

zcompdump="${ZSH_CACHE_DIR}/zcompdump-${ZSH_VERSION}"

# Regenerar caché cada 24 horas
if [[ ! -f "$zcompdump" || "$zcompdump" -ot "$HOME/.zshrc" ]]; then
    compinit -d "$zcompdump"
else
    compinit -C -d "$zcompdump"
fi

# FZF TAB
zinit light Aloxaf/fzf-tab

# Configuración de fzf-tab
zstyle ':fzf-tab:complete:cd:*' fzf-preview \
    'ls --color "$realpath"'

# AUTOSUGGESTIONS
# Priorizar sugerencias del historial
ZSH_AUTOSUGGEST_STRATEGY=(history)

# Evitar sugerencias excesivamente largas
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=50

zinit light zsh-users/zsh-autosuggestions

# SYNTAX HIGHLIGHTING
zinit light zsh-users/zsh-syntax-highlighting

# Tema personalizado opcional
if [[ -f "$XDG_CONFIG_HOME/zsh/zsh-syntax-highlighting-tokyonight.zsh" ]]; then
    source "$XDG_CONFIG_HOME/zsh/zsh-syntax-highlighting-tokyonight.zsh"
fi

# HISTORY
HISTFILE="${XDG_STATE_HOME}/zsh/history"

mkdir -p "${HISTFILE:h}"

HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS

# COMPLETION STYLING
# Ignorar mayúsculas y minúsculas
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Colores de LS_COLORS
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# No utilizar el menú tradicional de Zsh
zstyle ':completion:*' menu no

# ZSH OPTIONS
setopt AUTOCD
setopt INTERACTIVE_COMMENTS
setopt MAGIC_EQUAL_SUBST
setopt NOMATCH
setopt NOTIFY
setopt NUMERIC_GLOB_SORT
setopt PROMPT_SUBST

# ENVIRONMENT VARIABLES
export EDITOR=nvim
export VISUAL=nvim
export MANPAGER='nvim +Man!'

# TeX Live
export TEXMFHOME="$XDG_CONFIG_HOME/texlive/texmf"
export TEXMFVAR="$XDG_CACHE_HOME/texlive/texmf-var"
export TEXMFCONFIG="$XDG_CONFIG_HOME/texlive/texmf-config"

# NPM
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"

# Bases de datos
export MARIADB_HISTFILE="$XDG_STATE_HOME/mariadb/history"
export PSQL_HISTFILE="$XDG_STATE_HOME/postgresql/history"

# Rust
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"

# PATH
typeset -U path PATH

path=(
    "$XDG_CONFIG_HOME/composer/vendor/bin"
    "$CARGO_HOME/bin"
    $path
)

# ALIASES
alias ls='lsd --group-directories-first --icon always'
alias ll='lsd -l'
alias la='lsd -A'
alias lla='lsd -lA'
alias tree='lsd --tree'
alias cat='bat --style=plain --theme=TwoDark'
alias wget='wget --hsts-file="$XDG_CACHE_HOME/wget-hsts"'
alias npm='pnpm'
alias open='xdg-open'
alias diff='diff --color'
alias lg='lazygit'
alias rm='trash-put'

# Global aliases
alias -g C='| wl-copy'

# FUNCTIONS
# Yazi: cambiar al directorio seleccionado
function y() {
    local tmp cwd
    tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    if [[ -n "$cwd" && "$cwd" != "$PWD" && -d "$cwd" ]]; then
        builtin cd -- "$cwd"
    fi
    command rm -f -- "$tmp"
}

# Copiar y entrar al directorio destino
function cpg() {
    if [[ -d "$2" ]]; then
        command cp "$1" "$2" && builtin cd -- "$2"
    else
        command cp "$1" "$2"
    fi
}

# Mover y entrar al directorio destino
function mvg() {
    if [[ -d "$2" ]]; then
        command mv "$1" "$2" && builtin cd -- "$2"
    else
        command mv "$1" "$2"
    fi
}

# Crear un directorio y entrar en él
function mkdirg() {
    [[ -z "$1" ]] && return 1
    command mkdir -p -- "$1" && builtin cd -- "$1"
}

# DIRECTORY HOOKS
autoload -Uz add-zsh-hook

# Python virtual environments
function auto_venv() {
    local dir="$PWD"
    # Comprobar si debemos abandonar el entorno actual
    if [[ -n "$VIRTUAL_ENV" ]]; then
        local venv_root="${VIRTUAL_ENV:h}"
        case "$PWD/" in
            "$venv_root/"*) return ;;
            *)
                deactivate
                ;;
        esac
    fi

    # Buscar .venv en el directorio actual o superiores
    while [[ "$dir" != "/" ]]; do
        if [[ -f "$dir/.venv/bin/activate" ]]; then
            source "$dir/.venv/bin/activate"
            return
        fi
        dir="${dir:h}"
    done
}

# Node Version Manager
function auto_nvm() {
    if [[ -f "$PWD/.nvmrc" ]] && command -v nvm >/dev/null 2>&1; then
        nvm use --silent
    fi
}

# Registrar hooks
add-zsh-hook chpwd auto_venv
add-zsh-hook chpwd auto_nvm

# Ejecutar también al iniciar la terminal
auto_venv
auto_nvm

# KEYBINDINGS
function zvm_after_init() {
    bindkey '^[[1;5C' forward-word
    bindkey '^[[1;5D' backward-word
    bindkey '^H' backward-kill-word
    bindkey '^[[3;5~' kill-word
}

# FZF
export FZF_DEFAULT_OPTS='--layout=reverse'

if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
fi

# ZOXIDE
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh --cmd cd)"
fi

# STARSHIP
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi

# NVM
export NVM_DIR="$XDG_CONFIG_HOME/nvm"

if [[ -s "$NVM_DIR/nvm.sh" ]]; then
    source "$NVM_DIR/nvm.sh"
fi
