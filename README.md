# Homebrew for Ypsi

[Ypsi](https://github.com/IamMikeHelsel/Ypsi-Display) is a free, MIT-licensed
display utility for Mac. This tap builds the **1.1.0 source preview** on your
Mac using full Xcode 26 or later. Command Line Tools alone are insufficient.
Check [Mac and monitor support](https://github.com/IamMikeHelsel/Ypsi-Display/blob/testing/docs/compatibility.md)
before installing. You need macOS 26 or later.

**Before installing**, read the [EULA and hardware risks](https://github.com/IamMikeHelsel/Ypsi-Display/blob/source-1.1.0-preview.2/EULA.txt).
Ypsi can help you operate hardware at its limits or outside the manufacturer’s
recommended settings. Physical changes can persist after quitting and can damage
equipment. The EULA and MIT license are also available offline in Settings.

[Sponsor Ypsi](https://github.com/IamMikeHelsel/Ypsi-Display/blob/testing/SPONSORS.md)
to help test more displays. All features are free.

## Install and launch

Review [the formula](Formula/ypsi.rb), then run the full package name.

```sh
brew install IamMikeHelsel/ypsi/ypsi
ypsi
```

Prefer the short name? On Homebrew versions with [per-item trust](https://docs.brew.sh/Tap-Trust),
add this tap and trust just the Ypsi formula first.

```sh
brew tap IamMikeHelsel/ypsi
brew trust --formula IamMikeHelsel/ypsi/ypsi
brew install Ypsi
ypsi
```

Choose one installation method. A new Homebrew installation needs the tap for a short
name. This formula is maintained by Ypsi, independently of the Homebrew project.

## How it works

Homebrew checks the source archive against the pinned SHA-256, builds the app
for your Mac and signs it locally. The launcher opens `$(brew --prefix ypsi)/libexec/Ypsi.app`.
The app stays in Homebrew's directory and uses separate settings from the
Developer ID build. The source preview is not a notarized binary distribution.
There is no need to change Gatekeeper, SIP or system privacy settings.

Quit Ypsi before upgrading or removing it.

```sh
brew update
brew upgrade IamMikeHelsel/ypsi/ypsi
brew test IamMikeHelsel/ypsi/ypsi
```

To remove it, use `brew uninstall IamMikeHelsel/ypsi/ypsi`. Settings stay on the Mac.
Export saved setups before switching to a future stable cask. Track the
[release channels](https://github.com/IamMikeHelsel/Ypsi-Display/blob/testing/docs/release-channels.md)
for the first notarized build.

| File or folder | Purpose |
|---|---|
| README.md | Installation, updates and removal |
| [Formula/](Formula/README.md) | Pinned Ypsi source build |
| [LICENSE](LICENSE) | MIT license |
