# typed: false
# frozen_string_literal: true

class Poly < Formula
  desc "Lint and format CLI for 30+ languages, shared with the poly VSCode extension"
  homepage "https://github.com/linzeyan/vscode-syntax"
  version "0.21.8"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.8/poly-darwin-x64"
      sha256 "36c2a5290f7611a649f2e2c3453480dbd13bbe615a06e254f465b832f18caf34"

      def install
        bin.install "poly-darwin-x64" => "poly"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.8/poly-darwin-arm64"
      sha256 "c5c26a8e38993ee1325c199199e2d8894fbad777550bda8f1b0c1e5f580a76de"

      def install
        bin.install "poly-darwin-arm64" => "poly"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.8/poly-linux-x64"
      sha256 "9527a81816d0cbaad858f98364012770ad0d8c546c858cf6cc8b56904d8e8c03"

      def install
        bin.install "poly-linux-x64" => "poly"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.8/poly-linux-arm64"
      sha256 "e57931d8364ca909bbda1be1c313672535cc6aa74842e5fad4597170a1c81b0a"

      def install
        bin.install "poly-linux-arm64" => "poly"
      end
    end
  end
end
