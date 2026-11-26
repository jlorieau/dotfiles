# Completion tweaks
zstyle ':completion:*:default'      list-colors         "${(s.:.)LS_COLORS}"
zstyle ':completion:*'              list-dirs-first     true
zstyle ':completion:*'              verbose             true
zstyle ':completion:*'              matcher-list        'm:{[:lower:]}={[:upper:]}'
zstyle ':completion::complete:*'    use-cache           true
zstyle ':completion::complete:*'    cache-path          "${XDG_CACHE_HOME}/zsh/compcache"
zstyle ':completion:*:manuals'      separate-sections   true

# Enable cached completions, if present
if [[ -d "${XDG_CACHE_HOME}/zsh/fpath" ]]; then
    fpath+="${XDG_CACHE_HOME}/zsh/fpath"
fi

# Additional completions
fpath+="${XDG_DATA_HOME}/zsh/plugins/zsh-completions/src"

# Enable git-extras completions
#source "${DOTFILES}/tools/git-extras/etc/git-extras-completion.zsh"

# Make sure complist is loaded
zmodload zsh/complist

# Init completions, but regenerate compdump only once a day.
# The globbing is a little complicated here:
# - '#q' is an explicit glob qualifier that makes globbing work within zsh's [[ ]] construct.
# - 'N' makes the glob pattern evaluate to nothing when it doesn't match (rather than throw a globbing error)
# - '.' matches "regular files"
# - 'mh+20' matches files (or directories or whatever) that are older than 20 hours.
# The cache is named per zsh version, because a cache compiled by one
# version can't be read by another (e.g. macOS's zsh vs Homebrew's).
autoload -Uz compinit
if [[ -n "${XDG_CACHE_HOME}/zsh/compdump-${ZSH_VERSION}"(#qN.mh+20) ]]; then
    compinit -i -u -d "${XDG_CACHE_HOME}/zsh/compdump-${ZSH_VERSION}"
    # zrecompile fresh compdump in background
    {
        autoload -Uz zrecompile
        dump="${XDG_CACHE_HOME}/zsh/compdump-${ZSH_VERSION}"
        # Remove a compiled copy this zsh can't read, so zrecompile doesn't complain
        [[ -e "${dump}.zwc" ]] && ! zcompile -t "${dump}.zwc" &>/dev/null && rm -f "${dump}.zwc"
        zrecompile -pq "${dump}"
    } &!
else
    compinit -i -u -C -d "${XDG_CACHE_HOME}/zsh/compdump-${ZSH_VERSION}"
fi
