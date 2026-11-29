# append
#   path+=('/home/xxx/bin')
# prepend
#   path=('/home/david/pear/bin' $path)

# Add custom functions and completions
fpath_custom=${ZDOTDIR}/fpath
fpath=(${fpath_custom} ${fpath})

# Local paths (add to front)
path=(/usr/local/bin /usr/local/sbin ${path})

if [[ "${OSTYPE}" = darwin* ]]; then
    # Check whether homebrew available under new path (Apple silicon)
    if (( ! ${+commands[brew]} )) && [[ -x /opt/homebrew/bin/brew ]]; then
        path=(/opt/homebrew/bin ${path})
    fi

    if (( ${+commands[brew]} )); then
        autoload -z evalcache
        evalcache brew shellenv
    fi

    # Add homebrew site functions (completions)
    [[ -d ${HOMEBREW_PREFIX}/share/zsh/site-functions ]] && \
      fpath+="${HOMEBREW_PREFIX}/share/zsh/site-functions"
fi

# Enable local binaries and man pages
path=(${HOME}/.local/bin ${HOME}/Code/scripts ${path})
MANPATH="${XDG_DATA_HOME}/man:${MANPATH}"

# MacTeX: /Library/TeX/texbin always points at the current TeX Live year
[[ -d /Library/TeX/texbin ]] && path=(/Library/TeX/texbin ${path})

# rustup (Homebrew installs it outside the usual bin folder) and cargo-installed tools
[[ -d ${HOMEBREW_PREFIX}/opt/rustup/bin ]] && path=(${HOMEBREW_PREFIX}/opt/rustup/bin ${path})
[[ -d ${CARGO_HOME}/bin ]] && path=(${CARGO_HOME}/bin ${path})
