# typed: false
# frozen_string_literal: true

class Migrate < Formula
  desc "Versioned SQL migrations for Go: batches, rollback and schema diff"
  homepage "https://github.com/linzeyan/migrate"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.7.0/migrate-0.7.0-darwin-amd64"
      sha256 "ee6a2c7f138a6e8e60861e1086083f7e2d3a856d57aad181111d7162a5a9e190"

      def install
        bin.install "migrate-#{version}-darwin-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/migrate/releases/download/v0.7.0/migrate-0.7.0-darwin-arm64"
      sha256 "cf3fee169f7baf2e53336dd22b9033a903c326d3a2b1d070844fb18e060157e3"

      def install
        bin.install "migrate-#{version}-darwin-arm64" => "migrate"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.7.0/migrate-0.7.0-linux-amd64"
      sha256 "dd0d79fee5be968cb6f34ad107059b087e3bd534f2f21fb610ab227da09d1b0d"

      def install
        bin.install "migrate-#{version}-linux-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/migrate/releases/download/v0.7.0/migrate-0.7.0-linux-arm64"
      sha256 "5fb453e29757ed4ab6f4a25198e9eb017c0676d8dc6d7e827df9f07e8b1cbc83"

      def install
        bin.install "migrate-#{version}-linux-arm64" => "migrate"
      end
    end
  end

  conflicts_with "golang-migrate", because: "both install a `migrate` binary"

  test do
    assert_match "v#{version}", shell_output("#{bin}/migrate version")
  end
end
