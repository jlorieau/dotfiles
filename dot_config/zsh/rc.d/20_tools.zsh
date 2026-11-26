# fzf: Ctrl-R fuzzy history search, Ctrl-T fuzzy file picker, Alt-C fuzzy cd
(( ${+commands[fzf]} )) && source <(fzf --zsh)

# zoxide: "z <part of a folder name>" jumps to a folder you've visited before
(( ${+commands[zoxide]} )) && eval "$(zoxide init zsh)"

# direnv: loads a folder's .envrc when you cd into it (for example, to
# activate a project's .venv); run "direnv allow" once in each folder
(( ${+commands[direnv]} )) && eval "$(direnv hook zsh)"
