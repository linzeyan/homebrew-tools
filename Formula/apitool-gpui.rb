# typed: false
# frozen_string_literal: true

class ApitoolGpui < Formula
  desc "Small, portable Postman-style API client, GPUI edition"
  homepage "https://github.com/linzeyan/testing"
  version "0.166.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.1/apitool-gpui-v0.166.1-x86_64-apple-darwin.tar.gz"
      sha256 "4cbb8c0878d0d6d6a45b40f015aeec5a974f4965d688d6e623fc77d502718a89"

      def install
        bin.install "apitool-gpui"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.1/apitool-gpui-v0.166.1-aarch64-apple-darwin.tar.gz"
      sha256 "a64656d08b2d88eb648374f2abff0c950e110ad04e214274421acaa2ce42f9b4"

      def install
        bin.install "apitool-gpui"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.1/apitool-gpui-v0.166.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89a95ca1de95a67ba3c655ae7afed7097133f4a27b3a3bdce3681da9529af0d8"

      def install
        bin.install "apitool-gpui"
      end
    end
  end

  def caveats
    <<~EOS
      apitool-gpui updates itself in place, which bypasses Homebrew.
      Set Settings > Updates to "never" and upgrade with:
        brew upgrade apitool-gpui
      apitool-cli comes with the egui edition: brew install apitool
    EOS
  end
end
