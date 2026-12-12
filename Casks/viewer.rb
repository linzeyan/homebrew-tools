cask "viewer" do
  version "0.1.0"
  sha256 "1d20cf43ed20fa0e1ed3d7e4627f39b6d3ab78b1585d0d75ce7e5ea83160482c"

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
