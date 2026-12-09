# Homebrew

Package manager for CLI tools and apps. The `Brewfile` in this repo is the list of everything installed.

## Daily commands

```sh
brew update && brew upgrade          # refresh index, upgrade everything
brew install <formula>               # CLI tool
brew install --cask <app>            # GUI app
brew search <text>                   # find a package
brew info <name>                     # version, caveats, dependencies
brew uninstall <name>
brew leaves                          # what you installed explicitly
brew list --cask                     # installed apps
brew outdated                        # what has updates
brew services start postgresql@18    # run a background service (also: stop, restart, list)
brew doctor                          # diagnose problems
brew autoremove && brew cleanup      # drop unused deps and old versions
```

## Brewfile (declarative setup)

```sh
brew bundle --file=Brewfile                  # install everything listed
brew bundle check --file=Brewfile            # is everything installed?
brew bundle cleanup --file=Brewfile          # list installed packages not in the Brewfile (--force removes them)
brew bundle dump --force --file=Brewfile     # write the current machine to a Brewfile
```

Add a tool: put `brew "name"` (or `cask "name"`) in `Brewfile`, then run `brew bundle`.

## Practice (2 min)

```sh
brew search ripgrep                  # find it
brew info ripgrep                    # read its details
brew bundle check --file=Brewfile    # compare the machine to this repo
brew bundle list --file=Brewfile --formula | head   # see what the repo installs
```

## Learn more

- [Homebrew docs](https://docs.brew.sh/) · [Brew Bundle & Brewfile](https://docs.brew.sh/Brew-Bundle-and-Brewfile) · [FAQ](https://docs.brew.sh/FAQ)
