tap "homebrew/services"
brew "mas"                          # mac app store(https://github.com/mas-cli/mas)

# editors
brew "emacs"

# terminal tools
brew "bat"					        # source highlighting alt to cat
brew "tmux"                         # terminal multiplexer
brew "go-task"                      # simplified Makefile alternative
brew "mpv"                          # media player

# development tools
brew "uv"                           # python versions, environments and packages (replaces python@3.12)
brew "ruff"                         # python formatter and linter (replaces black)
brew "rustup"                       # rust toolchains, incl. rustfmt (replaces brew rust); run "rustup default stable"
brew "jq"                           # JSON processor
brew "pygments", link: :overwrite   # syntax highlighter
cask "visual-studio-code"           # Code IDE

# fonts
cask "font-cascadia-code"
cask "font-fira-code"

# security
cask "keepassxc"                    # password manager with GUI
brew "gnupg"                        # GNU implementation of OpenPGP
brew "pinentry"                     # dialog boxes for gnupg
mas "Bitwarden", id: 1352778147     # password manager

# OS tools
brew "libnfs"                        # NFS mount library
#brew "syncthing", restart_service: true  # distributed file synchronizer
brew "zsh"                           # Z-shell
cask "kitty"                         # terminal emulator
mas "BetterSnapTool", id: 417375580  # window management

# productivity tools
brew "ispell"                        # international spell checker for editors
brew "typst"                         # Typography Latex alternative
cask "obsidian"                      # note taker and organizer
cask "syncthing-app"                 # Syncthing file synchronizer
mas "Keynote", id: 409183694         # presentations
mas "Pages", id: 409201541           # document editor
mas "Numbers", id: 409203825         # spreadsheet
# brew "vale"                        # markup-aware language linter
# mas "StopTheMadness", id: 1376402589  # browser customizer

# File organization
brew "ocrmypdf"                      # PDF OCR
brew "poppler"                       # PDF rendering library

# online services
brew "awscli"                        # AWS command-line interface

# downloading
brew "yt-dlp"                        # youtube and other side video downloader
#cask "qbittorrent"                  # bittorrent client

# Visual Code extensions
vscode "alefragnani.project-manager"        # Easily switch between projects
vscode "GitHub.remotehub"                   # Remotely browse and edit any GitHub repository
vscode "GitHub.vscode-pull-request-github"  # Pull Request and Issue Provider for GitHub
vscode "mhutchie.git-graph"                 # Better source control panel
vscode "ms-python.python"                   # Python IntelliSense, Linting, code formatting, etc.
vscode "ms-python.vscode-pylance"           # Language server for Python in VS Code
vscode "ms-vscode.azure-repos"              # Remotely browse and edit any Azure Repos
vscode "ms-vscode.remote-repositories"      # Remotely browse and edit git repositories
vscode "rust-lang.rust-analyzer"            # Rust language support for Visual Studio Code
vscode "stkb.rewrap"                        # Hard word wrapping for comments and other text at a given column
vscode "charliermarsh.ruff"                # Python formatting and linting with ruff

# Added with the move to chezmoi
brew "chezmoi"                      # dotfiles manager
brew "age"                          # encrypts the secrets in the dotfiles
brew "gitleaks"                     # scans commits for secrets (pre-commit hook)
brew "starship"                     # shell prompt (replaces powerlevel10k)
brew "fzf"                          # fuzzy finder: Ctrl-R history, Ctrl-T files
brew "fd"                           # fast find; used by fzf
brew "ripgrep"                      # fast grep (rg)
brew "zoxide"                       # jump to folders with "z"
brew "direnv"                       # per-folder environments (.envrc)
brew "diff-so-fancy"                # git diff pager (replaces the submodule)
brew "git-lfs"                      # used by the lfs filter in git/config
brew "node"                         # npm, for the Quantum Professor projects

# MacTeX (TeX Live) is installed from https://tug.org/mactex/, not by Homebrew.
