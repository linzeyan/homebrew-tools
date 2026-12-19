# typed: false
# frozen_string_literal: true

class ApitoolGpui < Formula
  desc "Small, portable Postman-style API client, GPUI edition"
  homepage "https://github.com/linzeyan/testing"
  version "0.164.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.1/apitool-gpui-v0.164.1-x86_64-apple-darwin.tar.gz"
      sha256 "0144f8a316eb78cabc3472a0093a5ba7602eb62a0921af3fc4972b42e574826a"

      def install
        bin.install "apitool-gpui"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.1/apitool-gpui-v0.164.1-aarch64-apple-darwin.tar.gz"
      sha256 "17f0dfc174bb00c340a66dae5533f1c5e3a34a9f3d6a0965736c41f5fea321d0"

      def install
        bin.install "apitool-gpui"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.1/apitool-gpui-v0.164.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ac6cf84196e4af0a50ba19a6c768b8da9803a0b0a90356b46c5424423f90f15"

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
