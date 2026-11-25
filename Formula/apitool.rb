# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.163.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.2/apitool-v0.163.2-x86_64-apple-darwin.tar.gz"
      sha256 "a5b87a004150f460fface9d65480010b7df9fafe8e85c4d62ab0913f6d35d02b"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.2/apitool-v0.163.2-aarch64-apple-darwin.tar.gz"
      sha256 "8ca8687c81853b19e8533114a8b74f811ddfaaf72632ba8abfc31b228cdff76c"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.2/apitool-v0.163.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6b383020ad811b2f1c60ecbe4f9ae7dceb29560d2aa7860030dcfee37fe1397"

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
