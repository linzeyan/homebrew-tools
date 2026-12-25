cask "critical" do
  version "0.4.0"
  sha256 "95756059985e100e9a08be9e4acaf0b373c8efe9886ffe6c058865e4311f85c8"

  url "https://github.com/linzeyan/critical/releases/download/v#{version}/Critical-#{version}-macos-universal.zip"
  name "Critical"
  desc "Design a truss bridge, then drive a truck over it"
  homepage "https://linzeyan.github.io/critical/"

  depends_on :macos

  app "Critical.app"

  zap trash: "~/.local/share/critical"
end
