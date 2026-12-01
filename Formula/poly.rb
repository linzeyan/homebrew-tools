# typed: false
# frozen_string_literal: true

class Poly < Formula
  desc "Lint and format CLI for 30+ languages, shared with the poly VSCode extension"
  homepage "https://github.com/linzeyan/vscode-syntax"
  version "0.21.10"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.10/poly-darwin-x64"
      sha256 "3f5355a28ffc39b282a9ab9af89d561b56443a7d1b06866cdeec42c54139c33d"

      def install
        bin.install "poly-darwin-x64" => "poly"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.10/poly-darwin-arm64"
      sha256 "c32e1eec91b85c1c51061e9d72c00a4a5b198257f6719e064eff369eb23ef5c5"

      def install
        bin.install "poly-darwin-arm64" => "poly"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.10/poly-linux-x64"
      sha256 "fa24106c0ea3cc9aff90cfbf4a8ce696053b719f9d5f05aa7662006bb3b7a7dd"

      def install
        bin.install "poly-linux-x64" => "poly"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.21.10/poly-linux-arm64"
      sha256 "ed34a16db57f0ea62933ca8848ad68f9d3869231f6f00439a89b0febc3d17570"

      def install
        bin.install "poly-linux-arm64" => "poly"
      end
    end
  end
end
