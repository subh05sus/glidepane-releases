# The Glidepane cask. The public releases repository (subh05sus/glidepane-releases) is its tap:
#
#   brew tap subh05sus/glidepane https://github.com/subh05sus/glidepane-releases
#   brew install --cask subh05sus/glidepane/glidepane
#
# Each release changes `version` and the hash (GitHub shows each asset's SHA-256 on the release page).
cask "glidepane" do
  version "1.0.1"
  sha256 "3a4a51722eb63a3ae9f8c035fcfb76ba89b86ceb464468f5bf338b858597c264"

  url "https://github.com/subh05sus/glidepane-releases/releases/download/v#{version}/Glidepane_#{version}_aarch64.dmg"
  name "Glidepane"
  desc "Scrolling window manager: windows on one strip you glide through"
  homepage "https://glidepane.space/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Glidepane.app"
  binary "#{appdir}/Glidepane.app/Contents/MacOS/glidepane-engine", target: "glidepane"

  # The builds aren't notarized, and macOS stops an app like that the first time it opens when it carries the
  # quarantine mark Homebrew puts on every cask download. The download was checked against the sha256 above, so the
  # mark comes off and the app opens on the first click.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Glidepane.app"],
        must_succeed: false
  end

  uninstall quit: "space.glidepane.app"

  zap trash: [
    "~/Library/Application Support/space.glidepane.app",
    "~/Library/Caches/space.glidepane.app",
    "~/Library/HTTPStorages/space.glidepane.app",
    "~/Library/WebKit/space.glidepane.app",
  ]
end
