# typed: false
# frozen_string_literal: true

class ApitoolGpui < Formula
  desc "Small, portable Postman-style API client, GPUI edition"
  homepage "https://github.com/linzeyan/testing"
  version "0.165.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.165.0/apitool-gpui-v0.165.0-x86_64-apple-darwin.tar.gz"
      sha256 "2931643e2df55350b67a458ec1583d181275ef9395ff7d0c79805f4ab6adffe6"

      def install
        bin.install "apitool-gpui"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.165.0/apitool-gpui-v0.165.0-aarch64-apple-darwin.tar.gz"
      sha256 "fabfd75c47b65e5b36ecd52324b27d4063002ab3691353843af1a16a5fecac71"

      def install
        bin.install "apitool-gpui"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.165.0/apitool-gpui-v0.165.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d69a1c4832ce01fe0522ca453e5cfb51ea700d79936d4e2ea5cf3f8cbe3e216c"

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
