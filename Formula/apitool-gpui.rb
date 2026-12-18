# typed: false
# frozen_string_literal: true

class ApitoolGpui < Formula
  desc "Small, portable Postman-style API client, GPUI edition"
  homepage "https://github.com/linzeyan/testing"
  version "0.164.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.0/apitool-gpui-v0.164.0-x86_64-apple-darwin.tar.gz"
      sha256 "a69bdffbd186c06ba74846bc76b1ff918df1ee5b11927296a094c26f20cdb491"

      def install
        bin.install "apitool-gpui"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.0/apitool-gpui-v0.164.0-aarch64-apple-darwin.tar.gz"
      sha256 "271d5d62f7ec0fc5ab44c01279c53bfbd5a8cabc8be7a86f8713bfa45c730943"

      def install
        bin.install "apitool-gpui"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.0/apitool-gpui-v0.164.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b8e726ed1ea98123d86342bb2e24bd8b207fed1f23da8a5b269c054c80c3e7c"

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
