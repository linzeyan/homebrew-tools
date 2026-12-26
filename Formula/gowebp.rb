# typed: false
# frozen_string_literal: true

class Gowebp < Formula
  desc "Pure-Go WebP encoder CLI"
  homepage "https://github.com/linzeyan/webp-go"
  version "0.1.3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/webp-go/releases/download/v0.1.3/gowebp-v0.1.3-darwin-amd64"
      sha256 "5bc600a9d36bf946b07ddd7803037f5ac20f20a223de61e22a40eb5342281a10"

      def install
        bin.install "gowebp-v#{version}-darwin-amd64" => "gowebp"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/webp-go/releases/download/v0.1.3/gowebp-v0.1.3-darwin-arm64"
      sha256 "bcdfc822b8f6da238f95f032106b6521b603d6ebc3373ad398ac99c3c1fb2a78"

      def install
        bin.install "gowebp-v#{version}-darwin-arm64" => "gowebp"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/webp-go/releases/download/v0.1.3/gowebp-v0.1.3-linux-amd64"
      sha256 "4d1288c80d5bfce77ce4cd017895cb8386283ec4efcee2c54f389d95cecabd7f"

      def install
        bin.install "gowebp-v#{version}-linux-amd64" => "gowebp"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/webp-go/releases/download/v0.1.3/gowebp-v0.1.3-linux-arm64"
      sha256 "c7f1f8aafc34c4b2e2c0a32756d1e73e694f55596e7db7d8168b3e16a56979eb"

      def install
        bin.install "gowebp-v#{version}-linux-arm64" => "gowebp"
      end
    end
  end
end
