# Preferred editor and pager
# Open files in a running Emacs; -a '' starts one in the background if needed
export EDITOR="emacsclient -t -a ''"
export VISUAL="${EDITOR}"
export PAGER=less

# XDG basedir spec compliance
if [[ ! -v XDG_CONFIG_HOME ]]; then
    export XDG_CONFIG_HOME="${HOME}/.config"
fi
if [[ ! -v XDG_CACHE_HOME ]]; then
    export XDG_CACHE_HOME="${HOME}/.cache"
fi
if [[ ! -v XDG_DATA_HOME ]]; then
    export XDG_DATA_HOME="${HOME}/.local/share"
fi
if [[ ! -v XDG_STATE_HOME ]]; then
    export XDG_STATE_HOME="${HOME}/.local/state"
fi
if [[ ! -v XDG_RUNTIME_DIR ]]; then
    export XDG_RUNTIME_DIR="${TMPDIR:-/tmp}/runtime-${USER}"
fi

# Disable zsh sessions used by MacOS
export SHELL_SESSIONS_DISABLE=1

# Enable terminal colors and customize colors
export CLICOLOR=1

# The following codes are used by LSCOLORS
# a     black
# b     red
# c     green
# d     brown
# e     blue
# f     magenta
# g     cyan
# h     light grey
# A     bold black, usually shows up as dark grey
# B     bold red
# C     bold green
# D     bold brown, usually shows up as yellow
# E     bold blue
# F     bold magenta
# G     bold cyan
# H     bold light grey; looks like bright white
# x     default foreground or background
#
# The order of attributes is as follows:
# 1.   directory
# 2.   symbolic link
# 3.   socket
# 4.   pipe
# 5.   executable
# 6.   block special
# 7.   character special
# 8.   executable with setuid bit set
# 9.   executable with setgid bit set
# 10.  directory writable to others, with sticky bit
# 11.  directory writable to others, without sticky bit
export LSCOLORS="ExGxcxdxcxegedabagacad"

# best effort to make tools compliant to XDG basedir spec
# see: https://wiki.archlinux.org/title/XDG_Base_Directory
export ANSIBLE_LOCAL_TEMP="${XDG_RUNTIME_DIR}/ansible/tmp"
export AWS_CONFIG_FILE="${XDG_CONFIG_HOME}/aws/config"
export CARGO_HOME="${XDG_DATA_HOME}"/cargo
export RUSTUP_HOME="${XDG_DATA_HOME}/rustup"
export DOCKER_CONFIG="${XDG_CONFIG_HOME}/docker"
export GOPATH="${XDG_DATA_HOME}/go"
export GEM_HOME="${XDG_DATA_HOME}/gem"
export GEM_SPEC_CACHE="${XDG_CACHE_HOME}/gem"
export GEMRC="${XDG_CONFIG_HOME}/gem/gemrc"
export GNUPGHOME="${XDG_CONFIG_HOME}/gnupg"
export GTK2_RC_FILES="${XDG_CONFIG_HOME}/gtk-2.0/gtkrc"
export LESSHISTFILE="${XDG_DATA_HOME}/lesshst"
export MPLCONFIGDIR="${XDG_CONFIG_HOME}/matplotlib"
export NPM_CONFIG_USERCONFIG="${XDG_CONFIG_HOME}/npm/config"
export NPM_CONFIG_CACHE="${XDG_CACHE_HOME}/npm"
export PERL_CPANM_HOME="${XDG_CACHE_HOME}/cpanm"
export PYTHONSTARTUP="${XDG_CONFIG_HOME}/python/pythonstartup.py"
export PYTHON_HISTORY="${XDG_STATE_HOME}/python_history"  # Python 3.13+
export IPYTHONDIR="${XDG_CONFIG_HOME}/ipython"
export JUPYTER_CONFIG_DIR="${XDG_CONFIG_HOME}/jupyter"
export WORKON_HOME="${XDG_DATA_HOME}/virtualenvs"
export SOLARGRAPH_CACHE="${XDG_CACHE_HOME}/solargraph"
export WINEPREFIX="${XDG_DATA_HOME}/wine"