# typed: false
# frozen_string_literal: true

class Poly < Formula
  desc "Lint and format CLI for 30+ languages, shared with the poly VSCode extension"
  homepage "https://github.com/linzeyan/vscode-syntax"
  version "0.22.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.0/poly-darwin-x64"
      sha256 "66a2515c528f81d2ebf51e1804d0696201d8ed6829d0d05eef19b6a5e06bde94"

      def install
        bin.install "poly-darwin-x64" => "poly"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.0/poly-darwin-arm64"
      sha256 "2a4099ed0bdec16bec4c99262d204613f93d31ca9604394a509c617266c69d75"

      def install
        bin.install "poly-darwin-arm64" => "poly"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.0/poly-linux-x64"
      sha256 "4bc151f28c34d5d1c3c6e0c19a712feac7fede77ab7efda6cf8524d10f4fb43f"

      def install
        bin.install "poly-linux-x64" => "poly"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.0/poly-linux-arm64"
      sha256 "10a97f4289f5a67631f2d542b88fa6038070b36a93832bfef9de2ac56462c336"

      def install
        bin.install "poly-linux-arm64" => "poly"
      end
    end
  end
end
