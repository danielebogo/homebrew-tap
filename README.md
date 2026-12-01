# Codex Bridge Homebrew tap

This private tap packages the Apple Silicon build of Codex Bridge. The GitHub CLI must be signed in with read access to the Codex Bridge repository. The command obtains the ZIP using `gh`, checks it against the cask's SHA-256, then hands the verified archive to Homebrew.

```bash
brew tap danielebogo/tap git@github.com:danielebogo/homebrew-tap.git
brew trust --command danielebogo/tap/codex-bridge
brew trust --cask danielebogo/tap/codex-bridge
brew codex-bridge install
```

Open the app from **Applications** and choose **Install Bridge** for a fresh setup. If the exact release is already in Applications, the install command adopts it into Homebrew.

```bash
brew codex-bridge upgrade
brew codex-bridge uninstall
```

Use the commands above to manage Codex Bridge. Homebrew removes individual cask trust on uninstall, so run the `brew trust --cask` command again before reinstalling.

Finish active turns and quit Codex before operations that stop its running service. Upgrades preserve the LaunchAgent and restart its service after replacing the app. Uninstall restores Codex's direct route and removes the bridge's managed launcher. The existing user data directory is retained.

After publishing a new Codex Bridge release, update the version, ZIP asset API URL and SHA-256 in the cask together.
