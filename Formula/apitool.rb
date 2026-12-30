# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.166.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.1/apitool-v0.166.1-x86_64-apple-darwin.tar.gz"
      sha256 "5e3db5305c589a9efd9f13d763d1330eb5f5f099e6c80e828f86387ac601ee00"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.1/apitool-v0.166.1-aarch64-apple-darwin.tar.gz"
      sha256 "c64e97e6d2bbd86fd9355db7a569594b8e0b4565a32c352254252f657ac99e68"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.1/apitool-v0.166.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18df90d3c8552b49a2749bc57d1713606eaab635e858c3795c22d0bf0e60d310"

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
