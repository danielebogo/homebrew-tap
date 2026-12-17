cask "codex-bridge" do
  version "0.2.2"
  sha256 "e873b2c80f62f2312cd6b1172d42fc7235d2fd54a1287721c79cede875e607e2"

  url "https://github.com/danielebogo/codexbridge/releases/download/v#{version}/Codex.Bridge-#{version}-arm64.zip"
  name "Codex Bridge"
  desc "Use Claude, Grok and Gemini models from Codex"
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
