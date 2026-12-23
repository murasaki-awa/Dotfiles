# ====================
# OS
# ====================

if command -v nvim &>/dev/null; then
    export EDITOR="nvim"
    export VISUAL="nvim"
    export SUDO_EDITOR="nvim"
    export KUBE_EDITOR="nvim"
fi

# ====================
# SOPS
# ====================

export SOPS_AGE_KEY_FILE=$HOME/.sops/key.txt

# ====================
# AWS CLI
# ====================

export AWS_CLI_AUTO_PROMPT="on-partial"

# ====================
# Vault
# ====================

export VAULT_ADDR="https://vault.cozy.lan"
