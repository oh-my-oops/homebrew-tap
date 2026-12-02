<p align="center"><img src="https://ohmyoops.org/assets/logo.png" width="96" alt="oh my oops!"></p>

# oh-my-oops Homebrew tap

macOS apps from [oh my oops!](https://ohmyoops.org), installed and updated with Homebrew.

```sh
brew tap oh-my-oops/tap
brew trust oh-my-oops/tap      # Homebrew 7+ only loads taps you trust
brew install --cask velox      # Velox Desktop
brew install --cask autosync   # AutoSync
```

Updates come with the rest of your apps:

```sh
brew upgrade
```

| Cask | App | Project |
|---|---|---|
| `velox` | Velox Desktop — app for the self-hosted media server | [oh-my-oops/Velox](https://github.com/oh-my-oops/Velox) |
| `autosync` | AutoSync — clipboard sync and file sending between your devices | [oh-my-oops/auto-sync](https://github.com/oh-my-oops/auto-sync) |
| `shotr` | shotr — screenshot beautifier: capture, annotate, redact, export | [oh-my-oops/shotr](https://github.com/oh-my-oops/shotr) |

Apps are Apple Silicon builds (shotr is universal: Intel too), signed ad-hoc (not notarized by Apple). The cask removes macOS's
quarantine flag after install so the app opens normally.

## Maintainers

Casks follow the projects' GitHub Releases. A scheduled workflow (`.github/workflows/bump.yml`)
runs `scripts/bump.sh` every 3 hours: when a project publishes a new release, it updates the cask's
`version` and `sha256` and pushes. To bump right away: `scripts/bump.sh [cask]`, then commit, or run
the workflow by hand.

To add an app: put `Casks/<name>.rb` here with a `url` on
`https://github.com/oh-my-oops/<repo>/releases/download/v#{version}/...`. The project must be
public, otherwise Homebrew cannot download the file.
