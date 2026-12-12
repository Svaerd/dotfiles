# Prompt
# Simple prompt: user@host /path > with colored directory
PROMPT='%n@%m %F{cyan}%~%f > '

# fzf
source <(fzf --zsh)

# zoxide
eval "$(zoxide init zsh)"

export PATH="$HOME/.local/bin:$PATH"

# Environment variables
export EDITOR=nvim
export XDG_DESKTOP_PORTAL_BACKEND=xdg-desktop-portal-hyprland

# History
export HISTFILE=~/.zsh_history
export HISTSIZE=10000
export SAVEHIST=10000
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

# Interactive session configuration
if [[ -o interactive ]]; then
    # Completions
    autoload -Uz compinit && compinit
    zstyle ':completion:*' menu select
    zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

    # No greeting
    unsetopt zsh_greeting 2>/dev/null
    fastfetch

    # Use starship
    eval "$(starship init zsh)"

    # Quickshell sequences
    if [[ -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt ]]; then
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    fi

    # Functions
    function y {
        local tmp=$(mktemp -t "yazi-cwd.XXXXXX")
        yazi "$@" --cwd-file="$tmp"
        if cwd=$(cat -- "$tmp") && [[ -n "$cwd" ]] && [[ "$cwd" != "$PWD" ]]; then
            builtin cd -- "$cwd"
        fi
        rm -f -- "$tmp"
    }

    # Aliases
    alias clear="printf '\033[2J\033[3J\033[1;1H'" # fix: kitty doesn't clear properly
    alias celar="printf '\033[2J\033[3J\033[1;1H'"
    alias claer="printf '\033[2J\033[3J\033[1;1H'"
    alias ls='eza --icons always'
    alias lsa='eza --icons --all'
    alias q='qs -c ii'
    alias cl='clear'
    alias cd='z'
    alias g='gemini'
    alias t='tmuxinator'
    alias dpip='/home/host4/Projects/datalisis/bin/pip'
    alias dpy='/home/host4/Projects/datalisis/bin/python'
    alias packettracer="QT_QPA_PLATFORM=xcb packettracer"
    alias rm='gtrash put'
    alias rr='gtrash restore'

    # Abbreviations (converted to aliases - for true fish-like abbreviations, use zsh-abbr plugin)
    alias fan="sudo echo 'level ' | sudo tee /proc/acpi/ibm/fan "
    alias s='sudo -E -s'
    alias lg='lazygit'
    alias ys='yay -S --needed --noconfirm'
    alias yr='yay -Rns'
    alias yy='yay'
    alias cx='chmod +x'
    alias ch='cd ~/.config/hypr/'
    alias td='tmuxinator datalisis'
    alias o='opencode'
    alias or='opencode run'
    alias n='nvim'
    # alias nm=`NVIM_APPNAME=nvim-MagicVim nvim`
    alias el='ekphos ~/Documents/ITS/lecture-materials'
    alias en='ekphos ~/Notes'
    alias ep='ekphos ~/Projects'
fi

# Auto-Warpify
[[ -o interactive && "$TERM_PROGRAM" == "WarpTerminal" ]] && printf '\eP$f{"hook": "SourcedRcFileForWarp", "value": { "shell": "zsh"}}\x9c'

# printf '\eP$f{"hook": "SourcedRcFileForWarp", "value": { "shell": "zsh"}}\x9c'

# GHcup env set up
[ -f "/home/host2/.ghcup/env" ] && . "/home/host2/.ghcup/env" # ghcup-env
export PATH="/usr/lib/jvm/java-26-openjdk/bin:$PATH"

# Added by Antigravity CLI installer
export PATH="/home/host2/.local/bin:$PATH"

# opencode
export PATH=/home/host2/.opencode/bin:$PATH
export PATH="$HOME/.cargo/bin:$PATH"

# >>> elio shell integration >>>
elio() {
    case "${1-}" in
        shell|portal|-*)
            command elio "$@"
            return $?
            ;;
    esac

    local arg tmp cwd status_code
    for arg in "$@"; do
        case "$arg" in
            --chooser-file|--chooser-file=*)
                command elio "$@"
                return $?
                ;;
        esac
    done

    tmp="$(mktemp -t "elio-cwd.XXXXXX")" || return
    command elio --cwd-file "$tmp" "$@"
    status_code=$?

    if [ -s "$tmp" ]; then
        cwd="$(cat -- "$tmp")"
        rm -f -- "$tmp"
        if [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && [ -d "$cwd" ]; then
            cd -- "$cwd" || return $?
        fi
    else
        rm -f -- "$tmp"
    fi

    return "$status_code"
}
# <<< elio shell integration <<<

if [[ -o interactive ]]; then
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
