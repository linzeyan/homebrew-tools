# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.164.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.1/apitool-v0.164.1-x86_64-apple-darwin.tar.gz"
      sha256 "10483639419894db475c29611a25f6f367cf8498ccd66d1dceca1385bc6203b5"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.1/apitool-v0.164.1-aarch64-apple-darwin.tar.gz"
      sha256 "02407bcd0832b4502b16f88d6ed5edef12f8b6f138f262ad42d75c94b87a7e46"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.1/apitool-v0.164.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7806da00c631f6faeb096713d3bd0f96b08e78322ee6ad23675c9cdae287a3f"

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
