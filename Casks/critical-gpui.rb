cask "critical-gpui" do
  version "0.5.2"
  sha256 "ba1fd3df0a803d7d6670be9104a930ce940bb8cebf80925e41cc6fbda3f127f2"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-gpui-#{version}-macos-universal.zip"
  name "Critical gpui"
  desc "Design a truss bridge, then drive a truck over it (gpui edition)"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical-gpui.app"
end
