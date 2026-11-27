# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.163.5"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.5/apitool-v0.163.5-x86_64-apple-darwin.tar.gz"
      sha256 "f5254e3a82318fabb7d08d5ec18213b439c6f1d541f77998cea0e63d9c9c448b"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.5/apitool-v0.163.5-aarch64-apple-darwin.tar.gz"
      sha256 "e4ecd13aff4b775dcb13b72d750d44ba7b7277b35d480c348bd5019c57f28117"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.5/apitool-v0.163.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce44dfb71b6cf8b651320d663820e5c3dac94ca959b5d2181ef76e14014c2531"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  def caveats
    <<~EOS
      apitool updates itself in place, which bypasses Homebrew.
      Set Settings > Updates to "never" and upgrade with:
        brew upgrade apitool
    EOS
  end
end
