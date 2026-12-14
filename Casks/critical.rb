cask "critical" do
  version "0.2.0"
  sha256 "1da043c1c56e99d3bb5c61e69af3e52edcd25cc1591b30b23c8df21299b231a8"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-#{version}-macos-universal.zip"
  name "Critical"
  desc "Design a truss bridge, then drive a truck over it"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical.app"

  zap trash: "~/.local/share/critical"
end
