# typed: false
# frozen_string_literal: true

class Poly < Formula
  desc "Lint and format CLI for 30+ languages, shared with the poly VSCode extension"
  homepage "https://github.com/linzeyan/vscode-syntax"
  version "0.22.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.2/poly-darwin-x64"
      sha256 "0f69578b6b27a6df0a9be0fc0ccadb47eef3c8511d208356000a8f75f09cc6e3"

      def install
        bin.install "poly-darwin-x64" => "poly"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.2/poly-darwin-arm64"
      sha256 "06df8c0bc836a59d4bcf9c2a03a71a6126ffd85aef74b2b945371b3d6a9adb2d"

      def install
        bin.install "poly-darwin-arm64" => "poly"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.2/poly-linux-x64"
      sha256 "46bb192e1ea5848791c8f13995f1bdf0e7dd9ef7551e33a37bdb3848d3c4b3c2"

      def install
        bin.install "poly-linux-x64" => "poly"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.2/poly-linux-arm64"
      sha256 "4da1656578dcd1d83900a38657ec52b15edc1a8365f6bacee400d931bd84153b"

      def install
        bin.install "poly-linux-arm64" => "poly"
      end
    end
  end
end
