# Codex Bridge Homebrew tap

Install [Codex Bridge](https://github.com/danielebogo/codexbridge) on an Apple Silicon Mac running macOS Ventura or later. Homebrew downloads the public release ZIP and verifies its SHA-256. Installing does not require a GitHub account or the GitHub CLI.

```bash
brew install --cask danielebogo/tap/codex-bridge
```

Open **Codex Bridge** from **Applications** and choose **Install Bridge** or **Migrate Existing Bridge** in the menu bar. Then quit and reopen Codex. If macOS blocks the first launch of the current build, follow [Apple’s instructions to open the app](https://support.apple.com/en-us/102445).

For upgrades and removal, trust the tap's service-management command once:

```bash
brew trust --command danielebogo/tap/codex-bridge
```

Finish active turns and quit Codex before changing its running service.

```bash
brew codex-bridge upgrade
brew codex-bridge uninstall
```

Upgrades preserve the LaunchAgent and restart its service after replacing the app. Uninstall restores Codex's direct route and removes the bridge's managed launcher. Your existing bridge data is retained.

To adopt a matching release already in **Applications**, tap the repo and trust the individual command and cask:

```bash
brew tap danielebogo/tap
brew trust --command danielebogo/tap/codex-bridge
brew trust --cask danielebogo/tap/codex-bridge
brew codex-bridge install
```

## Updating the cask

After publishing a new Codex Bridge release, set the version and SHA-256 of its Apple Silicon ZIP in the cask. The download URL uses the cask version in both the release tag and filename.
