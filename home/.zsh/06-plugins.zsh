# ====================
# zsh-syntax-highlighting.zsh
# ====================

# if zsh-syntax-highlighting.zsh exists then eval it
if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
else
    echo "zsh-syntax-highlighting.zsh not found in /usr/share/zsh-syntax-highlighting/.\nPlease install them via dnf."
fi

# ====================
# zsh-auto-suggestions.zsh
# ====================

# if zsh-syntax-highlighting.zsh exists then eval it
if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
else
    echo "zsh-autosuggestions.zsh not found in /usr/share/zsh-autosuggestions/.\nPlease install them via dnf."
fi

# ====================
# cli tools
# ====================

# Set up zoxide to replace 'cd'
eval "$(zoxide init --cmd cd zsh)"

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)
