# Homebrew Tap for Tavallio

Official Homebrew Cask tap for [Tavallio for Mac](https://tavallio.ai/download/).

## Install

```bash
brew tap tavallio/tap
brew trust tavallio/tap
brew install --cask tavallio
```

Or in two commands without a separate `tap` line:

```bash
brew install --cask tavallio/tap/tavallio
```

Requires macOS 12 Monterey or later on Apple silicon. Homebrew 5+/7+ may prompt you to trust the tap once (`brew trust tavallio/tap`).

## Uninstall

```bash
brew uninstall --cask tavallio
```

To also remove local app support and cache files:

```bash
brew uninstall --zap --cask tavallio
```
