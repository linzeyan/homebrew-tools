# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.163.7"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.7/apitool-v0.163.7-x86_64-apple-darwin.tar.gz"
      sha256 "223217b8f95add18d31fa189f6e074ef6aea1bc01e85e128241c00a09d99ab0b"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.7/apitool-v0.163.7-aarch64-apple-darwin.tar.gz"
      sha256 "ba69731f0f9e8dc6ca18b757dfc81a7ecaff27b46b59d65290109a2b0ea388a6"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.163.7/apitool-v0.163.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "904af7aa8f5ba93a2a31fcafe4f523cb98d98fba59b0828a257e941eeca70d4a"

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
