cask "critical" do
  version "0.5.1"
  sha256 "f1d3cd86b9e8c3a58c8039c2669e97ca52eaad8a2f52958dcb95d13920a02c03"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-#{version}-macos-universal.zip"
  name "Critical"
  desc "Design a truss bridge, then drive a truck over it"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical.app"

  zap trash: "~/.local/share/critical"
end
