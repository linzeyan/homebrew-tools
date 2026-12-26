cask "draft" do
  version "0.1.1"
  sha256 "7489dec6aef9fdef4189480dded26f635ff0d85eb207b7363d7efa4adb697863"

  url "https://github.com/linzeyan/draft/releases/download/v#{version}/draft-#{version}-macos-arm64.zip"
  name "draft"
  desc "Read a SQL schema as an ER diagram you can pan, zoom and edit"
  homepage "https://draft-4w0.pages.dev/"

  depends_on arch: :arm64
  depends_on :macos

  app "draft-#{version}-macos-arm64/draft.app"
  binary "draft-#{version}-macos-arm64/draft"

  zap trash: "~/Library/Application Support/draft"
end
