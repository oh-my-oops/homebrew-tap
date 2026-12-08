cask "autosync" do
  version "0.2.2"
  sha256 "cce411f827318e9bb3970b4df852f1b8b6c80582d065148256c103a6f4b108ce"

  url "https://github.com/oh-my-oops/auto-sync/releases/download/v#{version}/AutoSync-v#{version}-macos-arm64.zip"
  name "AutoSync"
  desc "Sync clipboard and send files between your devices"
  homepage "https://github.com/oh-my-oops/auto-sync"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "AutoSync.app"

  # The app is ad-hoc signed, not notarized: without this Gatekeeper refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/AutoSync.app"]
  end

  uninstall quit: "tech.autosync.app"

  zap trash: [
    "~/Library/Application Support/tech.autosync.app",
    "~/Library/Caches/tech.autosync.app",
    "~/Library/LaunchAgents/AutoSync.plist",
    "~/Library/Preferences/tech.autosync.app.plist",
    "~/Library/Saved Application State/tech.autosync.app.savedState",
    "~/Library/WebKit/tech.autosync.app",
  ]
end
