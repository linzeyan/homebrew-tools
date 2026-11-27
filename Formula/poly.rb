# typed: false
# frozen_string_literal: true

class Poly < Formula
  desc "Lint and format CLI for 30+ languages, shared with the poly VSCode extension"
  homepage "https://github.com/linzeyan/vscode-syntax"
  version "0.21.9"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.9/poly-darwin-x64"
      sha256 "625ba8ed9c1e6e5d9468ed763075ff695173406553014f618e75f4027d720a14"

      def install
        bin.install "poly-darwin-x64" => "poly"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.9/poly-darwin-arm64"
      sha256 "00a54dc27b9f6d0672bf8ba6d506e4fffa91c718ead1e87bab7b98457cdaa244"

      def install
        bin.install "poly-darwin-arm64" => "poly"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.9/poly-linux-x64"
      sha256 "d2c19da9dcfead1fcbbc0ffda48820b3da134369613e2dff6644488b3144d5f4"

      def install
        bin.install "poly-linux-x64" => "poly"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.9/poly-linux-arm64"
      sha256 "92c0947ced51bcf2b46c074fccb81ca692b63f64ff662879d0ee278feabf4a08"

      def install
        bin.install "poly-linux-arm64" => "poly"
      end
    end
  end
end
