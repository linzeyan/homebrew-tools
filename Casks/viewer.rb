cask "viewer" do
  version "0.2.0"
  sha256 "9ebaaaef128a644bbf5f83c029bf5bcc9e388f23d09f70fe8a7fbcb073ad5bff"

  url "https://github.com/linzeyan/viewer/releases/download/v#{version}/Viewer-#{version}-macos-arm64.zip"
  name "Viewer"
  desc "Lightweight, low-memory image viewer"
  homepage "https://linzeyan.github.io/viewer/"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Viewer.app"

  zap trash: "~/Library/Preferences/com.zeyanlin.viewer.plist"

  caveats <<~EOS
    Viewer is not notarized, so Gatekeeper blocks the first launch. Run once:
      xattr -dr com.apple.quarantine /Applications/Viewer.app
  EOS
end
