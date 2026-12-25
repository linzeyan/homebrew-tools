# typed: false
# frozen_string_literal: true

class ApitoolGpui < Formula
  desc "Small, portable Postman-style API client, GPUI edition"
  homepage "https://github.com/linzeyan/testing"
  version "0.166.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.0/apitool-gpui-v0.166.0-x86_64-apple-darwin.tar.gz"
      sha256 "ef591c82408e43033dfecbf5acfecb4a3a9a79f31fa67d7307f89330cd7822c1"

      def install
        bin.install "apitool-gpui"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.0/apitool-gpui-v0.166.0-aarch64-apple-darwin.tar.gz"
      sha256 "548636a6cbbc8c89a4ed46e65ba1dc06e71c883ce78ab8a7435f99ef107152ec"

      def install
        bin.install "apitool-gpui"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.166.0/apitool-gpui-v0.166.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "145aa7306394aa660a3e648d81c04ea30fbacde953ecf6e67f258667b7fddd17"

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
