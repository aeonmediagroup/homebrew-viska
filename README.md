# Homebrew tap for Viska

[Viska](https://getviska.app) is an open-source (GPL-3.0-only) dictation app: speech to text in any
app, with local Whisper models by default and no telemetry. Source code:
<https://github.com/aeonmediagroup/viska>.

## Install

```sh
brew install --cask aeonmediagroup/viska/viska
```

Installing with the full name, as above, trusts only this cask and nothing else in the tap.

## Requirements

- A Mac with Apple Silicon
- macOS 14 Sonoma or later (tested on macOS 15 and 27)

The app is signed with a Developer ID and notarised by Apple.

## Update and uninstall

```sh
brew upgrade --cask viska
brew uninstall --cask viska
```

`brew uninstall --zap --cask viska` also deletes Viska's settings, dictation history and downloaded
speech models. API keys and host tokens stored in the macOS keychain are not removed.

## Publisher

Aeon Media Group AB. Contact: <https://getviska.app/contact/>
