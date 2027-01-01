# typed: false
# frozen_string_literal: true

class Poly < Formula
  desc "Lint and format CLI for 30+ languages, shared with the poly VSCode extension"
  homepage "https://github.com/linzeyan/vscode-syntax"
  version "0.22.3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.3/poly-darwin-x64"
      sha256 "4c93f5fada5d1182139627357d910a8fddc9ec1478615f40721051946852d666"

      def install
        bin.install "poly-darwin-x64" => "poly"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.3/poly-darwin-arm64"
      sha256 "b4b2eaa732de07a0007165ada02436b655319229aaa8e150a45b8139494cbd9e"

      def install
        bin.install "poly-darwin-arm64" => "poly"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.3/poly-linux-x64"
      sha256 "b3102c13466b0490f979257c6ea221b482e2e2fa28d03f2b7dea6afafd7ce372"

      def install
        bin.install "poly-linux-x64" => "poly"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/vscode-syntax/releases/download/v0.22.3/poly-linux-arm64"
      sha256 "ae0cf178254b4f5e5ceead4210fa6d688bd68a59f08d98e4c550e2f40b830309"

      def install
        bin.install "poly-linux-arm64" => "poly"
      end
    end
  end
end
