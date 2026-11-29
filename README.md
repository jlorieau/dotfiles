# Dotfiles

My shell, terminal and app settings, managed with [chezmoi](https://www.chezmoi.io).
The source lives in `~/.local/share/chezmoi` and on GitHub at
[jlorieau/dotfiles](https://github.com/jlorieau/dotfiles). `chezmoi apply`
installs it into the home folder. Most files are linked, not copied, so
editing `~/.config/kitty/kitty.conf` edits the file here.

Secrets (AWS, SSH config) are stored encrypted with [age](https://age-encryption.org).
They can only be read with the private key in `~/.config/chezmoi/key.txt`,
which is never in this repo. A copy is kept in my password manager.

## Set up a new Mac

Before you start, have the age key (`key.txt`) from the password manager to
hand, and sign in to the App Store, which the Brewfile's `mas` apps need.

1. **Install Apple's command-line tools** (they include git):

       xcode-select --install

2. **Install Homebrew**, then make it available in this terminal:

       /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
       eval "$(/opt/homebrew/bin/brew shellenv)"

3. **Install chezmoi and age:**

       brew install chezmoi age

4. **Put the age key in place.** Copy the contents of `key.txt` from the
   password manager, then:

       mkdir -p ~/.config/chezmoi
       pbpaste > ~/.config/chezmoi/key.txt
       chmod 600 ~/.config/chezmoi/key.txt
       grep 'public key' ~/.config/chezmoi/key.txt

   The last line shows the public key (`age1…`); you'll need it next.

5. **Download and apply the dotfiles.** `jlorieau` is short for
   `github.com/jlorieau/dotfiles`. Paste the public key when asked:

       chezmoi init --apply jlorieau

   This links the settings into place, decrypts the secrets, runs
   `brew bundle` (the longest step), clones the zsh plugins and sets the
   macOS defaults. If the repo is private, sign in first with
   `brew install gh && gh auth login`.

6. **Open a new terminal.** The prompt should be Starship. If anything
   looks wrong, `chezmoi doctor` checks the setup.

7. **Finish by hand.** These aren't in the repo on purpose:
   - **SSH key:** make one for this machine with `ssh-keygen -t ed25519`,
     then add `~/.ssh/id_ed25519.pub` to GitHub and the backup server.
   - **GPG keys:** import them from the password manager with
     `gpg --import`.
   - **Commit signing:** settings for one machine only go in
     `~/.config/git/local.config`, which isn't managed here (see the
     `[include]` at the end of `dot_config/git/config`).
   - **App sign-ins:** Docker Desktop, `gh`, Gemini, LM Studio, VPN.
   - **Project environments:** run `uv sync` or `npm install` in each
     project as you start working on it.

## Set up Linux (e.g. the Ubuntu VM)

The Brewfile, the macOS settings and the `Library` links are skipped
automatically on Linux.

    sudo apt install git zsh direnv zoxide fzf
    curl -sS https://starship.rs/install.sh | sh
    sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin
    mkdir -p ~/.config/chezmoi        # then save key.txt there, as in step 4
    ~/.local/bin/chezmoi init --apply jlorieau
    chsh -s "$(command -v zsh)"

chezmoi has age built in, so the `age` package isn't needed. The fzf key
bindings need fzf 0.48 or newer; if your distribution's fzf is older, install
it from [GitHub](https://github.com/junegunn/fzf).

## Everyday use

| Task | Command |
| --- | --- |
| See what `apply` would change | `chezmoi diff` |
| Apply changes | `chezmoi apply -v` |
| Edit a setting | Edit the file in `~/.config` directly. For encrypted files, templates and scripts, use `chezmoi edit --apply <file>` |
| Start managing a file or folder | `chezmoi add ~/.config/foo` |
| Start managing a secret | `chezmoi add --encrypt <file>` |
| Stop managing something (keeps the file) | `chezmoi forget <file>` |
| List what isn't managed yet | `chezmoi unmanaged ~/.config` |
| Commit and push | `chezmoi git add -A`, `chezmoi git -- commit -m "…"`, `chezmoi git push` |
| Get changes made on another machine | `chezmoi update` (pulls from GitHub, then applies) |
| Open a shell in the source folder | `chezmoi cd` |
| List Homebrew packages installed but not in the Brewfile | `brew bundle cleanup --file=$(chezmoi source-path)/Brewfile` (add `--force` to uninstall them) |

When adding an app's folder, add only its settings: many apps keep caches,
logs or databases next to them. Put anything you want skipped in
`.chezmoiignore`.

## Keeping secrets out of this public repo

Three checks, from first to last:

- **`chezmoi add`** refuses a file that looks like it contains a secret
  (`[add] secrets = "error"` in the config). Add real secrets encrypted:
  `chezmoi add --encrypt --secrets=ignore FILE`.
- **Every commit** is scanned by [gitleaks](https://github.com/gitleaks/gitleaks)
  (`.githooks/pre-commit`); a commit with a possible secret is stopped.
  `.gitleaks.toml` lists files it skips. For a false positive only, commit
  with `git commit --no-verify`. The hook is switched on by
  `run_once_after_30-git-hooks.sh.tmpl` on each machine.
- **GitHub push protection** (Settings → Code security) rejects pushes
  containing known token formats.

Because files are linked into this folder, editing a managed file changes
the repo directly, without `chezmoi add`, so the commit check is the one
that matters. To scan the whole history: `gitleaks git .` from this folder.

## How the source is organized

| Source | Installs as |
| --- | --- |
| `dot_zshenv` | `~/.zshenv`: sets `ZDOTDIR` and loads `~/.config/zsh/env.d` |
| `dot_config/zsh/` | `~/.config/zsh/`: `env.d` (environment), `rc.d` (interactive), `fpath` (functions) |
| `dot_config/<app>/` | `~/.config/<app>/` |
| `dot_config/starship.toml` | The prompt |
| `dot_ssh/`, `dot_config/private_aws/` | Encrypted secrets |
| `Library/Application Support/…/symlink_*.tmpl` | macOS only: links from app folders to `~/.config` |
| `.chezmoiexternal.toml` | zsh plugins, cloned into `~/.local/share/zsh/plugins` and refreshed weekly |
| `Brewfile` | Apps and tools, installed by `run_onchange_before_10-brew-bundle.sh.tmpl` whenever it changes |
| `run_once_before_00-create-folders.sh` | Creates the cache and data folders zsh uses |
| `run_onchange_after_20-macos-defaults.sh.tmpl` | macOS settings |
| `run_once_after_30-git-hooks.sh.tmpl` | Switches on the gitleaks pre-commit hook |
| `private_dot_local/bin/encrypted_executable_backup-apple-mail.age` | `~/.local/bin/backup-apple-mail`: copies Apple Mail's data to the NAS |
| `Library/LaunchAgents/com.local.backup-apple-mail.plist.tmpl` | Runs that backup daily at 12:30 |
| `run_onchange_after_40-backup-apple-mail-app.sh.tmpl` | Builds `~/Applications/Backup Apple Mail.app`, the only thing given Full Disk Access (macOS protects `~/Library/Mail`) |
| `.githooks/`, `.gitleaks.toml` | The hook and its settings (not installed into the home folder) |
| `.chezmoiremove` | Old links that `apply` removes |
| `.chezmoi.toml.tmpl` | Becomes `~/.config/chezmoi/chezmoi.toml` on `chezmoi init` |

Name prefixes: `dot_` becomes a leading `.`, `private_` makes a file or
folder readable only by you, `executable_` makes a file executable,
`symlink_` creates a link, and `encrypted_` is decrypted with age. A `.tmpl`
suffix fills in values such as `{{ .chezmoi.homeDir }}` or
`{{ .chezmoi.os }}`.

## The age key

- Without `key.txt`, the encrypted files can't be read: keep the copy in the
  password manager current.
- If the key is ever exposed, make a new one with `age-keygen`, run
  `chezmoi init` to enter the new public key, then re-add each secret with
  `chezmoi add --encrypt`.

## Finishing the move from ~/Code/dotfiles

One-time steps, for the Mac that used the old setup:

1. Replace the `pubring.kbx` link with the real file:

       cp ~/.config/gnupg/pubring.kbx /tmp/pubring.kbx
       rm ~/.config/gnupg/pubring.kbx && mv /tmp/pubring.kbx ~/.config/gnupg/

2. Once everything has worked for a week or so, archive `~/Code/dotfiles`.
   To go back before then, run its `deploy.sh` (delete the `git clean -ffd`
   line first).
