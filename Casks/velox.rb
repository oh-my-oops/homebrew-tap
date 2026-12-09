cask "velox" do
  version "0.3.0"
  sha256 "16aa7f562ed6daf99c713eba86d32dce41d3e3c5ed19c137687cb60cc9a204a5"

  url "https://github.com/oh-my-oops/Velox/releases/download/v#{version}/velox-desktop_#{version}_aarch64.dmg"
  name "Velox Desktop"
  desc "Desktop app for Velox, the self-hosted media server"
  homepage "https://github.com/oh-my-oops/Velox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Velox Desktop.app"

  # The app is ad-hoc signed, not notarized: without this Gatekeeper refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Velox Desktop.app"]
  end

  # org.ohmyoops.velox.desktop since 0.3.0, com.velox.desktop before.
  zap trash: [
    "~/Library/Application Support/com.velox.desktop",
    "~/Library/Application Support/org.ohmyoops.velox.desktop",
    "~/Library/Caches/com.velox.desktop",
    "~/Library/Caches/org.ohmyoops.velox.desktop",
    "~/Library/Preferences/com.velox.desktop.plist",
    "~/Library/Preferences/org.ohmyoops.velox.desktop.plist",
    "~/Library/Saved Application State/com.velox.desktop.savedState",
    "~/Library/Saved Application State/org.ohmyoops.velox.desktop.savedState",
    "~/Library/WebKit/com.velox.desktop",
    "~/Library/WebKit/org.ohmyoops.velox.desktop",
    "~/Library/WebKit/velox-desktop",
  ]
end
