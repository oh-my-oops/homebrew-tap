cask "velox" do
  version "0.2.0"
  sha256 "804c00240e4a2299bc1b89d9beb199dad7be3570a5d9691863b5c98801d514a9"

  url "https://github.com/oh-my-oops/Velox/releases/download/v#{version}/velox-desktop_#{version}_aarch64.dmg"
  name "Velox Desktop"
  desc "Desktop app for Velox, the self-hosted media server"
  homepage "https://github.com/oh-my-oops/Velox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Velox Desktop.app"

  # The app is ad-hoc signed, not notarized: without this Gatekeeper refuses to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Velox Desktop.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.velox.desktop",
    "~/Library/Caches/com.velox.desktop",
    "~/Library/Preferences/com.velox.desktop.plist",
    "~/Library/Saved Application State/com.velox.desktop.savedState",
    "~/Library/WebKit/com.velox.desktop",
  ]
end
