# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.167.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.167.1/apitool-v0.167.1-x86_64-apple-darwin.tar.gz"
      sha256 "2da6b4a37193b0856ed1e596b3c98261889a06b767ca5b1a5a0dfafc6e2d6b92"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.167.1/apitool-v0.167.1-aarch64-apple-darwin.tar.gz"
      sha256 "b76980fb9a6430ac7bf6b05baaf7606343e599ed49f40c4417dd579f327dd6f2"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.167.1/apitool-v0.167.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "790eacb79ce8f3687763c1a851a841a9be724fdf8642bc7066adca6f9c8d14ce"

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
