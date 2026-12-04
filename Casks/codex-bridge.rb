cask "codex-bridge" do
  version "0.1.10"
  sha256 "299b5686695f2c88a298e885991990d3fd8e0491dd396131602a0f7e0e589ecd"

  url "https://github.com/danielebogo/codexbridge/releases/download/v#{version}/Codex.Bridge-#{version}-arm64.zip"
  name "Codex Bridge"
  desc "Use Claude Code and Grok models from Codex"
  homepage "https://github.com/danielebogo/codexbridge"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura
  container type: :zip

  app "Codex Bridge.app"

  uninstall early_script: {
    executable: "/bin/bash",
    args:       ["-c", <<~'SH'],
      set -e
      plist="$HOME/Library/LaunchAgents/com.codex-claude-bridge.plist"
      if [ -f "$plist" ]; then
        server="$(plutil -extract ProgramArguments.1 raw -o - "$plist")"
        if [ "$server" = "/Applications/Codex Bridge.app/Contents/Resources/bridge/src/server.js" ]; then
          echo 'Use brew codex-bridge uninstall or brew codex-bridge upgrade to manage the running bridge.' >&2
          exit 1
        fi
      fi
    SH
  },
            quit:         "com.danielebogo.codexbridge"

  caveats "Open Codex Bridge from Applications and choose Install Bridge for a new setup. Use brew codex-bridge to manage the app and its service."
end
