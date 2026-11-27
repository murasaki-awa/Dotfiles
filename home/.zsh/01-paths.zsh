# ====================
# PATH
# ====================

# NOTE: += is used to append path to $PATH
# If = is used then it will add only the below
# values (i.e. /usr/local/bin:/usr/bin won't exist in the path)

path+=(
  $HOME/Playground/binaries
  $HOME/.local/bin
)

export PATH
