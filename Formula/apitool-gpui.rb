# typed: false
# frozen_string_literal: true

class ApitoolGpui < Formula
  desc "Small, portable Postman-style API client, GPUI edition"
  homepage "https://github.com/linzeyan/testing"
  version "0.167.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.167.1/apitool-gpui-v0.167.1-x86_64-apple-darwin.tar.gz"
      sha256 "8db14b1b36913a1aec82e98dfb7da0d508b3ed9a2da2272af4c9f177d984c079"

      def install
        bin.install "apitool-gpui"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.167.1/apitool-gpui-v0.167.1-aarch64-apple-darwin.tar.gz"
      sha256 "6e17efeddbb9ab79933fc3ba40a5cbe36de20240ef986a667c4f7d7888862632"

      def install
        bin.install "apitool-gpui"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.167.1/apitool-gpui-v0.167.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ce4db10003929af60ac04466ef8101d8377d5a9f1a75fac6af2aeff96533672"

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
