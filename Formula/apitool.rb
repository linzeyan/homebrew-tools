# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.163.6"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.6/apitool-v0.163.6-x86_64-apple-darwin.tar.gz"
      sha256 "97cf1e85355fb71ed29c77e5b6716640ecf99e447f1b66ffeab8778f478e3f68"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.6/apitool-v0.163.6-aarch64-apple-darwin.tar.gz"
      sha256 "f964c15bdb752354f76cf5c7ac7b67e8a9f4da0626eeac301912754e1e7c4ba6"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.6/apitool-v0.163.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44e1b8ce21a32e9d0def6e38417724afd1557fd195a1270f2d608a76715a08ee"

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
