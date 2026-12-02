cask "shotr" do
  version "0.1.0"
  sha256 "eb5b6f0446b50653d1b1e3a8add8e5f2ab67a4381a58f2bfcbbbccaf030d47d8"

  url "https://github.com/oh-my-oops/shotr/releases/download/v#{version}/shotr-#{version}-macos.dmg"
  name "shotr"
  desc "Screenshot beautifier: capture, compose, annotate, redact, export"
  homepage "https://github.com/oh-my-oops/shotr"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "shotr.app"

  # The app is ad-hoc signed, not notarized: without this Gatekeeper refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/shotr.app"]
  end

  zap trash: [
    "~/Library/Application Support/shotr",
    "~/Library/Preferences/dev.shotr.app.plist",
    "~/Library/Saved Application State/dev.shotr.app.savedState",
  ]
end
