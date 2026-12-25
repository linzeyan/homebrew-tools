cask "critical-gpui" do
  version "0.4.0"
  sha256 "4d7461c73d243c34903f204aa9e2dc314d1ff7af8352740cdae623eea56e2311"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-gpui-#{version}-macos-universal.zip"
  name "Critical gpui"
  desc "Design a truss bridge, then drive a truck over it (gpui edition)"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical-gpui.app"
end
