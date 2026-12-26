# ManofJELLO/homebrew-tap

Homebrew casks for ManofJELLO's macOS apps.

## AeroSpace_Jello

[AeroSpace_Jello](https://github.com/ManofJELLO/AeroSpace_Jello) is a fork of
[AeroSpace](https://github.com/nikitabobko/AeroSpace) that preserves the
tiled layout when a window enters and exits macOS native fullscreen.

```bash
brew install --cask ManofJELLO/tap/aerospace-jello
```

Conflicts with the upstream `aerospace` cask; uninstall that first.

## Custard Fish

[Custard Fish](https://github.com/ManofJELLO/custard-fish) is a
voice assistant in the menu bar for Claude, Codex, Antigravity or OpenCode
(Apple silicon, macOS 13 or later).

```bash
brew install --cask ManofJELLO/tap/custard-fish
fsc fetch-models
```

It was called Fishsticks & Custard up to 0.31: `brew upgrade` moves you to the new name.
