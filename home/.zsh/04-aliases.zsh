# =================================
# Quality of Life
# =================================

# core
alias '..'="cd .."
alias '.2'="cd ../.."
alias '.3'="cd ../../.."
alias '.4'="cd ../../../.."

# cli tools
alias j="just"
alias n="nvim"
alias t='talosctl'
alias lgit='lazygit'

# kubernetes
alias k='kubectl'
alias kx='f() { [ "$1" ] && kubectl config use-context $1 || kubectl config current-context ; } ; f'
alias kn='f() { [ "$1" ] && kubectl config set-context --current --namespace $1 || kubectl config view --minify | grep namespace | cut -d" " -f6 ; } ; f'

# user utilities
alias grep="rg"

# system utilities
alias la="ls -aho --color=auto"
alias 'which-key'="bindkey -M emacs | bat"

# =================================
# SSH/SSHFS/SFTP
# =================================

alias mntpxd="sshfs root@192.168.1.22:/mnt/pve/local-hdd/data"
alias mntpxj="sshfs root@192.168.1.22:/mnt/pve/local-hdd/data/jellyfin"
alias mntpxr="sshfs root@192.168.1.22:/mnt/pve/local-hdd/data/restic"

# =================================
# KITTY
# =================================

alias ssh="kitten ssh"

#alias dks="kitty --session ~/.config/kitty/sessions/devops.kitty-session"
#alias dsks="kitty --session ~/.config/kitty/sessions/devops-ssh.kitty-session"
#alias kks="kitty --session ~/.config/kitty/sessions/kitty.kitty-session"
#alias nks="kitty --session ~/.config/kitty/sessions/nvim.kitty-session"
#alias pks="kitty --session ~/.config/kitty/sessions/proxmox.kitty-session"
#alias tks="kitty --session ~/.config/kitty/sessions/tmux.kitty-session"

# =================================
# EDIT FILES
# =================================

alias aliases="nvim ~/Dotfiles/home/.zsh/04-aliases.zsh"

alias zshrc="nvim ~/Dotfiles/home/.zshrc"
alias szshrc="source ~/.zshrc"

alias bashrc="nvim ~/.bashrc"
alias sbashrc="source ~/.bashrc"

alias initnvim="nvim ~/Dotfiles/nvim/init.lua"

alias scripts="cd ~/Dotfiles/scripts/ && n ."

# =================================
# SYSTEMCTL
# =================================

alias sctldr="sudo systemctl daemon-reload"
alias sctle="sudo systemctl enable"
alias sctlen="sudo systemctl enable --now"
alias sctld="sudo systemctl disable"
alias sctldn="sudo systemctl disable --now"
alias sctlst="sudo systemctl start"
alias sctlsp="sudo systemctl stop"
alias sctlr="sudo systemctl restart"
alias sctls="sudo systemctl status"

alias jctlxeu="sudo journalctl -xeu"
alias jctlfu="sudo journalctl -fu"

# =================================
# SYSTEMD-ANALYZE
# =================================

alias 'sd-as'="sudo systemd-analyze security"
alias 'sd-at'="sudo systemd-analyze time"

# =================================
# DOCKER
# =================================

alias sdbl='sudo docker build'
alias sdcin='sudo docker container inspect'
alias sdcls='sudo docker container ls'
alias sdclsa='sudo docker container ls -a'
alias sdib='sudo docker image build'
alias sdi='sudo docker image inspect'
alias sdils='sudo docker image ls'
alias sdipu='sudo docker image push'
alias sdipru='sudo docker image prune -a'
alias sdirm='sudo docker image rm'
alias sdit='sudo docker image tag'
alias sdlo='sudo docker container logs'
alias sdnc='sudo docker network create'
alias sdncn='sudo docker network connect'
alias sdndcn='sudo docker network disconnect'
alias sdni='sudo docker network inspect'
alias sdnls='sudo docker network ls'
alias sdnrm='sudo docker network rm'
alias sdpo='sudo docker container port'
alias sdps='sudo docker ps'
alias sdpsa='sudo docker ps -a'
alias sdpu='sudo docker pull'
alias sdr='sudo docker container run'
alias sdrit='sudo docker container run -it'
alias sdrm='sudo docker container rm'
alias 'sdrm!'='sudo docker container rm -f'
alias sdst='sudo docker container start'
alias sdrs='sudo docker container restart'
alias sdsta='sudo docker stop $(sudo docker ps -q)'
alias sdstp='sudo docker container stop'
alias sdsts='sudo docker stats'
alias sdtop='sudo docker top'
alias sdvi='sudo docker volume inspect'
alias sdvls='sudo docker volume ls'
alias sdvprune='sudo docker volume prune'
alias sdxc='sudo docker container exec'
alias sdxcit='sudo docker container exec -it'

# =================================
# DOCKER COMPOSE
# =================================

alias sdco='sudo docker compose'
alias sdcb='sudo docker compose build'
alias sdce='sudo docker compose exec'
alias sdcps='sudo docker compose ps'
alias sdcrestart='sudo docker compose restart'
alias sdcrm='sudo docker compose rm'
alias sdcr='sudo docker compose run'
alias sdcstop='sudo docker compose stop'
alias sdcup='sudo docker compose up'
alias sdcupb='sudo docker compose up --build'
alias sdcupd='sudo docker compose up -d'
alias sdcupdb='sudo docker compose up -d --build'
alias sdcdn='sudo docker compose down'
alias sdcl='sudo docker compose logs'
alias sdclf='sudo docker compose logs -f'
alias sdclF='sudo docker compose logs -f --tail=0'
alias sdcpull='sudo docker compose pull'
alias sdcstart='sudo docker compose start'
alias sdck='sudo docker compose kill'

# =================================
# ANSIBLE
# =================================

alias ap="ansible-playbook"
alias ad="ansible-doc"

# =================================
# TERRAFORM
# =================================

alias tfv="terraform validate"
alias tfpo="terraform plan -out"
alias tfpop="terraform plan -out plan"
alias tfa="terraform apply"
alias tfap="terraform apply plan"
alias tfpdodad="terraform plan -destroy -out=destroy.plan && terraform apply destroy.plan"

# =================================
# RESTIC
# =================================

alias res="restic -r sftp:pxserver:/restic/workstation_repo --verbose"

# =================================
# Flatpak
# =================================

alias fpi="flatpak install"
alias fpuisdd="flatpak uninstall --system --delete-data"
alias fpui="flatpak uninstall"
alias fpi="flatpak info"
alias fpud="flatpak update"
alias fps="flatpak search"

# =================================
# Memes
# =================================

alias yoink="sudo dnf install"
alias yeet="sudo dnf remove"
alias sniff="sudo dnf search"
alias lore="sudo dnf info"
alias glowup="sudo dnf update"
alias ascend="sudo dnf upgrade"

alias rip="sudo rm -rf"
alias please="sudo !!"
