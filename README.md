# NightSpec Homebrew tap

Apps by NightSpec for macOS.

```bash
brew install --cask NightSpec/tap/fanpilot
```

To update, trust the tap once (Homebrew 7 doesn't update apps from untrusted taps):

```bash
brew trust nightspec/tap
brew upgrade --cask fanpilot
```

Casks:

| Cask | App |
|---|---|
| `fanpilot` | [FanPilot](https://github.com/NightSpec/fanpilot-app): menu bar fan control for Macs (Intel in beta) |
| `fanpilot@beta` | FanPilot beta (Intel support and new features to test): `brew install --cask NightSpec/tap/fanpilot@beta` |
