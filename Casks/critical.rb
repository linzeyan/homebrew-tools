cask "critical" do
  version "0.5.2"
  sha256 "84084357ad4c7e028298966e8b1a6654ee19430d050327be0cf2aa5435b2b485"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-#{version}-macos-universal.zip"
  name "Critical"
  desc "Design a truss bridge, then drive a truck over it"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical.app"

  zap trash: "~/.local/share/critical"
end
