cask "critical-gpui" do
  version "0.3.0"
  sha256 "23e40203777ebc25a5fec92b0ecf3055d9828d6cbe6f19b1f2cc17c39496b82a"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-gpui-#{version}-macos-universal.zip"
  name "Critical gpui"
  desc "Design a truss bridge, then drive a truck over it (gpui edition)"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical-gpui.app"
end
