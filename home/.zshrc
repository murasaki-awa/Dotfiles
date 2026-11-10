# ==================================================
# LOAD CONFIGURATIONS
# ==================================================

ZSH_CONFIG="$HOME/.zsh"

for config_file in "$ZSH_CONFIG"/*.zsh; do
  [[ -f "$config_file" ]] && source "$config_file"
done
