# History settings
HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# Use up/down to complete command from history (instead of looping through previous commands)
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

# Home/End beginning enf of line
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line

# CTRL+LEFT and CTRL+RIGHT for moving by words
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
# Remove characters from WORDCHARS that should not be considered part of a word for moving forward/backward
# default: *-?_-.[]~=/&;!#$%^(){}<>
WORDCHARS='*?[]~=/;!%^(){}<>'

# Handle CTRL+C in both legacy and Kitty keyboard protocol encodings.
bindkey -M emacs '^C' send-break
bindkey -M emacs $'\e[99;5u' send-break
bindkey -M viins '^C' send-break
bindkey -M viins $'\e[99;5u' send-break