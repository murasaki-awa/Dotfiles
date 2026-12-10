# =================================
# Toggle theme mode
# =================================

# NOTE:
# color-scheme options are: prefer-light, default, & prefer-dark
function change-theme() {
  case "$1" in
  light)
    gsettings set org.gnome.desktop.interface color-scheme prefer-light
    kitten themes --config-file-name kitty-auto.conf "Dawnfox"
    ;;
  default)
    gsettings set org.gnome.desktop.interface color-scheme default
    kitten themes --config-file-name kitty-auto.conf "Dawnfox"
    ;;
  dark)
    gsettings set org.gnome.desktop.interface color-scheme prefer-dark
    kitten themes --config-file-name kitty-auto.conf "Carbonfox"
    ;;
  *)
    echo "Unkown mode: ${current_mode}. Available options are: light, default, and dark."
    ;;
  esac
}

# =================================
# Change AWS CLI's config variables
# =================================

function set-aws-cfg() {
  case "$1" in
  ministack)
    export AWS_ENDPOINT_URL="http://localhost:4566"
    export AWS_DEFAULT_REGION="us-east-1"
    export AWS_ACCESS_KEY_ID="test"
    export AWS_SECRET_ACCESS_KEY="test"
    ;;
  garage)
    export AWS_ENDPOINT_URL="https://garage.cozy.lan"
    export AWS_DEFAULT_REGION="garage"
    export AWS_ACCESS_KEY_ID="test"
    export AWS_SECRET_ACCESS_KEY="test"
    ;;
  *)
    echo "Wrong argument passed. Valid values: 'ministack' or 'garage'"
    return 1
    ;;
  esac

  echo "AWS config variables changed:"
  export -p | grep "AWS"
}

# =================================
# Make directory and CD into it
# =================================

function mkcd() {
  if [[ -d $1 ]]; then
    echo "Directory $1 already exists."
    exit 1
  else
    mkdir $1 && cd $1
  fi
}

# =================================
# Get Current Date in ISO 8601
# =================================

function timestamp() {
  curl https://utctime.app/api/now | yq .utc_iso
}

# =================================
# Cheatsheets from cheat.sh
# =================================

function cheat() {
  curl cheat.sh/$1
}
