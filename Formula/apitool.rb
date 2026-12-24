# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.165.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.165.0/apitool-v0.165.0-x86_64-apple-darwin.tar.gz"
      sha256 "7ac70984ec3cb30ba696f336c23338cb386e24a9590f5d5f38a042fd32abbacb"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.165.0/apitool-v0.165.0-aarch64-apple-darwin.tar.gz"
      sha256 "705c561e09feb16792eab92549716846c9e55c12cc944f56e6479621e1f8653f"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.165.0/apitool-v0.165.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "def095c6dde01f3b0cc4124d2d12b98869153880763109efa2c53edc57ade6c5"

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
