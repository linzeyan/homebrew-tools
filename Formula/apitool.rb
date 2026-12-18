# typed: false
# frozen_string_literal: true

class Apitool < Formula
  desc "Small, portable Postman-style API client (GUI and CLI)"
  homepage "https://github.com/linzeyan/testing"
  version "0.164.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.0/apitool-v0.164.0-x86_64-apple-darwin.tar.gz"
      sha256 "b837eb36566526a84fa68e2410136221587ac7b0b7fda9f3bdbdf56203e094b3"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.0/apitool-v0.164.0-aarch64-apple-darwin.tar.gz"
      sha256 "04447a72eb83c28e61f1c1a8cde5b07776b621669e836c96eb9c0fb14ca5d775"

      def install
        bin.install "apitool", "apitool-cli"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/testing/releases/download/v0.164.0/apitool-v0.164.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37b5f9a3e2400568a6ee756697be0e79c450e565ceb18e8ab898eb72cf36bc36"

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
