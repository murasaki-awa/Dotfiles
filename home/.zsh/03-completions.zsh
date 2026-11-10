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

if docker version > /dev/null 2>&1; then
  source <(docker completion zsh)
fi

# ====================
# Talos control
# ====================

if talosctl version > /dev/null 2>&1; then
  source <(talosctl completion zsh)
fi

# ====================
# Kube Control
# ====================

if kubectl version > /dev/null 2>&1; then
  source <(kubectl completion zsh)
fi

# ====================
# Flux
# ====================

if flux version > /dev/null 2>&1; then
  command -v flux >/dev/null && . <(flux completion zsh)
fi

# ====================
# Hashicorp Tools
# ====================

if terraform version > /dev/null 2>&1; then
  complete -o nospace -C /usr/bin/terraform terraform
fi

if vault version > /dev/null 2>&1; then
  complete -o nospace -C /usr/bin/vault vault
fi
