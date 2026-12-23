cask "critical" do
  version "0.3.0"
  sha256 "f48cb6203a6e89c1bd9eb833c218b9255bebfab1e421f2625482dd71bc36d32f"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-#{version}-macos-universal.zip"
  name "Critical"
  desc "Design a truss bridge, then drive a truck over it"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical.app"

  zap trash: "~/.local/share/critical"
end
