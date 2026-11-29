# human file sizes
(( ${+commands[df]} )) && alias df="df -h"
(( ${+commands[du]} )) && alias du="du -ch"

# listing aliases
(( ${+commands[ls]} )) && alias ll="ls -ahlF"

# tmux
(( ${+commands[tmux]} )) && {
    alias stmux="tmux new-session 'sudo --login'"
}

# mpv aliases
(( ${+commands[mpv]} )) && alias mpvr="find . -atime -24h -type f|xargs mpv"

# In kitty, ssh through "kitten ssh": it copies kitty's terminal definition
# and shell integration to the other machine
[[ "${TERM}" = xterm-kitty ]] && (( ${+commands[kitten]} )) && alias ssh="kitten ssh"
