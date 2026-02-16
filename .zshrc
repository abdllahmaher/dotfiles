# Load user config first (optional)
# [ -f ~/.user.zsh ] && source ~/.user.zsh

# Editor
export EDITOR=code

# Prompt
PROMPT="󰣇 \W ❯ "
eval "$(starship init zsh)"

# MySQL Workbench alias
alias mysqlwb='GTK_THEME=Adwaita:light mysql-workbench'

# Fuzzy history search with Ctrl-R
if type fzf >/dev/null 2>&1; then
    [ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
    bindkey '^R' fzf-history-widget
fi

# Fish-style autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=7'

# ------------------------
# EXA Aliases
# ------------------------
alias ls='exa --icons --color=auto --group-directories-first --grid'
alias l='exa --icons --color=auto --grid --group-directories-first --git'
alias lt='exa --icons --group-directories-first --tree --level=2'
alias ld='exa --icons --color=auto --group-directories-first --only-dirs'
alias ltd='exa --icons --color=auto --group-directories-first --tree --level=2 --only-dirs'
alias matrix='cmatrix -f -a -r -u 5 -M "Your worst sin is that you have destroyed and betrayed yourself for nothing,."'
# Git project directories only
alias lg='find . -maxdepth 1 -type d -exec test -d "{}/.git" \; -printf "%f\n" | xargs -I{} exa --icons --color=auto --group-directories-first --grid {}'

# File-only listing in current dir
alias lf='find . -maxdepth 1 -type f -printf "%f\n" | xargs -I{} exa --icons --color=auto --grid {}'

# Optional: Quick cd into a directory with fzf
fcd() {
    local dir
    dir=$(find . -type d -mindepth 1 -maxdepth 2 | fzf) && cd "$dir"
}
alias srch='fcd'

export PATH=$PATH:/home/abdullah/.spicetify
export PATH="$HOME/.cargo/bin:$PATH"
alias catar="fribidi"
