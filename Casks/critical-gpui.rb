cask "critical-gpui" do
  version "0.5.1"
  sha256 "1153eed3f5940d97f198e2bc020e77c33cf1d94551be7610e9a577ff06a27ddc"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-gpui-#{version}-macos-universal.zip"
  name "Critical gpui"
  desc "Design a truss bridge, then drive a truck over it (gpui edition)"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical-gpui.app"
end
