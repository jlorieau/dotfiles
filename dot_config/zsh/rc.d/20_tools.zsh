# fzf: Ctrl-R fuzzy history search, Ctrl-T fuzzy file picker, Alt-C fuzzy cd
if (( ${+commands[fd]} )); then
    # List files with fd: faster, and skips .git and git-ignored files
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
    export FZF_CTRL_T_COMMAND="${FZF_DEFAULT_COMMAND}"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
fi
(( ${+commands[fzf]} )) && source <(fzf --zsh)

# zoxide: "z <part of a folder name>" jumps to a folder you've visited before
(( ${+commands[zoxide]} )) && eval "$(zoxide init zsh)"

# direnv: loads a folder's .envrc when you cd into it (for example, to
# activate a project's .venv); run "direnv allow" once in each folder
(( ${+commands[direnv]} )) && eval "$(direnv hook zsh)"
