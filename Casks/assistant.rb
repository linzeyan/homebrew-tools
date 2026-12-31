cask "assistant" do
  version "0.7.2"
  sha256 "a751d6c0ab1fb9959a7403caccdcec1f65142eb8773ee161fe05e07b72494fd4"

  url "https://github.com/linzeyan/assistant/releases/download/v#{version}/Assistant.app.zip"
  name "Assistant"
  desc "Local-first AI assistant for Apple Silicon (MLX)"
  homepage "https://github.com/linzeyan/assistant"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Assistant.app"

  zap trash: [
    "~/.config/assistant",
    "~/.local/share/assistant",
  ]
end

