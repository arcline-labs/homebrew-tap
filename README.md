# NoSleep for Homebrew

[NoSleep](https://nosleepapp.com) keeps a Mac running with the lid closed and shows its live screen on your phone.

```sh
brew install --cask arcline-labs/tap/nosleep && open -a NoSleep
```

You always get the newest version. macOS 14 or later, Apple silicon and Intel. Homebrew downloads the package from nosleepapp.com, installs it only if it carries NoSleep's signature, and asks for your Mac password. Homebrew says "No checksum defined", because the file changes with every version. This version is not notarized by Apple.

| | |
|---|---|
| Update | NoSleep asks you when there is a new version |
| Install the newest version again | `brew reinstall --cask nosleep` |
| Remove, keep settings | `brew uninstall --cask nosleep` |
| Remove everything, also the closed-lid setup | `brew uninstall --zap --cask nosleep` |

Help: support page at [nosleepapp.com/contact](https://nosleepapp.com/contact)
