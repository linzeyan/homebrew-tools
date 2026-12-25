# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.166.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.0/apitool-v0.166.0-x86_64-apple-darwin.tar.gz"
      sha256 "f07b06957e1d4f150bce5273895838abb9cd360a4f3a76c5795381df9f4eced3"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.0/apitool-v0.166.0-aarch64-apple-darwin.tar.gz"
      sha256 "682f1d74c39bc08e9d1d1755103aad3d46ad837a13420ae7cbdfcc652ff36631"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.0/apitool-v0.166.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3dedc0811f7542f5c99940dca8147563736512f5f8e622287e2a695660d0313b"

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
