# TODO: This is an ancient code I wrote with no
# idea what's going on. Please, create a
# documentation when you have time for this.

setopt prompt_subst #allow for variable substitution in the prompt

# ====================
# provide version control information
# ====================
autoload -Uz vcs_info
precmd() { vcs_info; } #run on each new prompt
zstyle ':vcs_info:*' formats '%s(%F{red}%b %f)'

# ====================
# visual
# ====================
NEWLINE=$'\n'
PS1='%F{yellow}%n@%m%f %F{green}%~%f $vcs_info_msg_0_${NEWLINE}%F{gray}❱%f '
