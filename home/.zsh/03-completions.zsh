# ====================
# Init
# ====================

# Configure completion settings
zstyle ':completion:*' menu select

# Initialize native Zsh completion
autoload -Uz compinit
compinit

# Enable Bash Completion Compatibility required by hashicorp tools
autoload -U +X bashcompinit && bashcompinit

# ====================
# Docker
# ====================
zmodload zsh/zprof

if command -v docker > /dev/null 2>&1; then
  source <(docker completion zsh)
fi

# ====================
# Talos control
# ====================

if command -v talosctl > /dev/null 2>&1; then
  source <(talosctl completion zsh)
fi

# ====================
# Kube Control
# ====================

if command -v kubectl > /dev/null 2>&1; then
  source <(kubectl completion zsh)
fi

# ====================
# Flux
# ====================

if command -v flux > /dev/null 2>&1; then
  source <(flux completion zsh)
fi

# ====================
# Hashicorp Tools
# ====================

if command -v terraform > /dev/null 2>&1; then
  complete -o nospace -C /usr/bin/terraform terraform
fi

if command -v vault > /dev/null 2>&1; then
  complete -o nospace -C /usr/bin/vault vault
fi

zprof
