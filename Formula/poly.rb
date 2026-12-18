# typed: false
# frozen_string_literal: true

class Poly < Formula
  desc "Lint and format CLI for 30+ languages, shared with the poly VSCode extension"
  homepage "https://github.com/linzeyan/vscode-syntax"
  version "0.21.11"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.11/poly-darwin-x64"
      sha256 "4e1f1adf07991bf237453b29b3f233838a96fbd1e372a63bb591f949044330b1"

      def install
        bin.install "poly-darwin-x64" => "poly"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.11/poly-darwin-arm64"
      sha256 "dbc6a08487a4c09021920e2193f38b5c9f44d0f5a0322311c54302d2d7d56fc2"

      def install
        bin.install "poly-darwin-arm64" => "poly"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.11/poly-linux-x64"
      sha256 "55b71abf593dba39dc495f456e224603cecb0ceb40a79857134adad399734e4a"

      def install
        bin.install "poly-linux-x64" => "poly"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.11/poly-linux-arm64"
      sha256 "586be4fdfc664176217ceef90cd49e4b261e400ef8d41effac10f96747b310a5"

      def install
        bin.install "poly-linux-arm64" => "poly"
      end
    end
  end
end
