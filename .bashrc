#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
#PS1='󰣇 \W ❯ '
eval "$(starship init bash)"
alias mysqlwb='GTK_THEME=Adwaita:light mysql-workbench'

export PATH=$PATH:/home/abdullah/.spicetify
