compdef eza=ls
alias ls='eza --icons auto'
alias ll='eza -lh --icons auto --git'
alias la='eza -lah --icons auto --git'
alias tree='eza --tree --icons auto'

compdef bat=cat
alias cat='bat'

alias grep='rg --color=auto'
alias diff='diff --color=auto'
alias df='df -h'
