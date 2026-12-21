# ====================
# History
# ====================

HISTFILE=~/.histfile
HISTSIZE=100000
SAVEHIST=1000000

# ====================
# OPTIONS
# ====================

# if a command doesn't exist then try to cd to it
setopt autocd nomatch

# no audio beeps, extendedglob, and notify
unsetopt beep extendedglob notify

# ====================
# KEY BINDINGS
# ====================

# INFO: type `cat` and press enter; this is for troubleshooting
# terminal-specific keybindings.

# use emacs keybinding (-v for vim)
bindkey -e

# History search
bindkey '^R' history-incremental-search-backward

# Prefix-based history search
bindkey '^[p' history-beginning-search-backward
bindkey '^[n' history-beginning-search-forward

# Disable ctrl+s (XOFF - Pause Output) and ctrl+q (XOFF - Resume Output)
# stty -ixon
# WARN: I decided to not disable it as it removes the pause and resume f(x)
# of the shell. Put this information in documentation for Dotfiles.
