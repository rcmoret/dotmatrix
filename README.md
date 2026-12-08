# dotmatrix

Personal dotfiles for macOS on Apple Silicon. Started life as a fork of
Hashrocket's dotmatrix; most of that has since been cut.

Assumes zsh, Homebrew at `/opt/homebrew`, [mise](https://mise.jdx.dev) for
language runtimes, and nvim as the editor.

## What's here

| File | For |
|---|---|
| `.zshrc` | shell: prompt, aliases, git helpers, fzf/bat, mise/direnv activation |
| `.zsh/functions` | completions zsh doesn't ship (`_bundler`, `_gem`) |
| `.gitconfig` | git; includes `~/.gitconfig.local` and `~/.gitconfig.colors` |
| `.gitconfig.colors-{dark,light}` | diff colors, switched with `git-colors [dark\|light]` |
| `.tmux.conf` | tmux |
| `.irbrc`, `.pryrc`, `.railsrc`, `.rspec`, `.clippy.rb` | Ruby / Rails |
| `.psqlrc`, `.ackrc`, `.ctags` | assorted tools |
| `custom/` | files linked to the same path under `$HOME` (macOS only), e.g. `Library/KeyBindings/DefaultKeyBinding.dict` |

The nvim config is **not** here. It lives in its own repo,
[rcmoret/neovim_config](https://github.com/rcmoret/neovim_config), cloned to
`~/.config/nvim`.

## Install

On a fresh Mac, git comes from the Xcode Command Line Tools (full Xcode isn't
needed). Install them first, then clone over https, since SSH keys won't be
set up yet:

```sh
xcode-select --install          # or run `git` and accept the prompt
git clone https://github.com/rcmoret/dotmatrix.git ~/dotmatrix
cd ~/dotmatrix
bin/install
```

If `xcode-select --install` fails (it sometimes does on a new macOS release),
download the Command Line Tools `.dmg` from
[developer.apple.com/download](https://developer.apple.com/download/all/).

To push from the clone later, switch the remote once SSH keys are in place:
`git remote set-url origin git@github.com:rcmoret/dotmatrix.git`.

On macOS, `bin/install` first installs Homebrew (if `/opt/homebrew/bin/brew`
is missing) and adds its `shellenv` line to `~/.zprofile`, then installs
neovim and clones the nvim config to `~/.config/nvim` if absent.

It then symlinks every top-level dotfile (except `.gitignore`), plus
`.zsh/`, into `$HOME`. It never overwrites: anything already present is
skipped. It only creates links, so after deleting a file from the repo,
`unlink` its old link in `~` yourself. To find dangling ones:

```sh
find ~ -maxdepth 1 -type l ! -exec test -e {} \; -print
```

Run all `bin/` scripts from the repo root.

After installing, run `git-colors` once to pick diff colors to match the
current macOS appearance.

## Partial install

To link only some files, list them one per line in a `FILES` file at the repo
root (it's gitignored). `bin/install`, `bin/upgrade` and `bin/uninstall` then
act on only those.

```sh
printf '.tmux.conf\n.gitconfig\n' > FILES
bin/install
```

## Local overrides

Machine-specific config and anything secret goes in untracked files that the
tracked ones pull in:

- `~/.zshrc.local`: sourced by `.zshrc`
- `~/.gitconfig.local`: included by `.gitconfig`; put `user.name` /
  `user.email` here

Runtime versions belong in `~/.config/mise/config.toml` (per machine) or in
each project, never in this repo. A `~/.tool-versions` shipped from here would
pin every project on every machine.

## Upgrade and uninstall

```sh
bin/upgrade     # git pull --rebase, then bin/install; refuses on a dirty tree
bin/uninstall   # removes only the links that point back into this repo
```
