cask "assistant" do
  version "0.6.0"
  sha256 "dfa1afe0894a60737edf8c240ee72cdbf1d2521f2a47b2d12a4f208dc3a58089"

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

