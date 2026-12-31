# typed: false
# frozen_string_literal: true

class Gowebp < Formula
  desc "Pure-Go WebP encoder CLI"
  homepage "https://github.com/linzeyan/webp-go"
  version "0.1.4"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/webp-go/releases/download/v0.1.4/gowebp-v0.1.4-darwin-amd64"
      sha256 "4c0b5ce61c70a4b4a06e6f3a5714dca8cfd78f825e2bf1e00fc2c14f557c62bc"

      def install
        bin.install "gowebp-v#{version}-darwin-amd64" => "gowebp"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/webp-go/releases/download/v0.1.4/gowebp-v0.1.4-darwin-arm64"
      sha256 "c23ee400ab5b98f947707c497101dc9682891e1db81bf9fa5306b2da9ea4a62f"

      def install
        bin.install "gowebp-v#{version}-darwin-arm64" => "gowebp"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/webp-go/releases/download/v0.1.4/gowebp-v0.1.4-linux-amd64"
      sha256 "a0dfc6c01328beec34bac74c945ff9eb7c68a0954b2d731f1c8b85fd25914719"

      def install
        bin.install "gowebp-v#{version}-linux-amd64" => "gowebp"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/webp-go/releases/download/v0.1.4/gowebp-v0.1.4-linux-arm64"
      sha256 "e0b6eaeacea78d6be9ccb54886838109776bb818e9ccc1cf83b9f706a18aa12e"

      def install
        bin.install "gowebp-v#{version}-linux-arm64" => "gowebp"
      end
    end
  end
end
