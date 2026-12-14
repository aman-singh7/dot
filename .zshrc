HISTFILE="$HOME/.zsh_history"
DISABLE_AUTO_TITLE="true"
HISTSIZE=5000
SAVEHIST=5000
ulimit -n 8192
setopt hist_save_no_dups appendhistory hist_find_no_dups inc_append_history hist_ignore_all_dups
bindkey -e
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
PROMPT='%F{#87CEEB}%~%f '
path=(
  "/opt/homebrew/bin"
  "/opt/homebrew/sbin"
  "$HOME/.local/bin"
  $path
)
typeset -U path
export FZF_DEFAULT_COMMAND='bfd --type f --hidden --exclude .git'
[[ -f "$HOME/.aliases.sh" ]] && source "$HOME/.aliases.sh"
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
zmodload zsh/complist
autoload -Uz compinit
_dump=(~/.zcompdump(N.mh+24))
if (( $#_dump )); then compinit; else compinit -C; fi
unset _dump
setopt complete_in_word always_to_end auto_menu
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{#87CEEB}-- %d --%f'
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.zcompcache
bindkey -M menuselect '^[[Z' reverse-menu-complete
