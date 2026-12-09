# typed: false
# frozen_string_literal: true

class Migrate < Formula
  desc "Versioned SQL migrations for Go: batches, rollback and schema diff"
  homepage "https://github.com/linzeyan/migrate"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.2.0/migrate-0.2.0-darwin-amd64"
      sha256 "d395e8dcea7c854e38414171bdf15af5ae2b851fa358033038ad3854f154ebac"

      def install
        bin.install "migrate-#{version}-darwin-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/migrate/releases/download/v0.2.0/migrate-0.2.0-darwin-arm64"
      sha256 "fed650868b20fbc44f9d45ae28fa3d314a5073b425d14f7d7c00df4dda6b0613"

      def install
        bin.install "migrate-#{version}-darwin-arm64" => "migrate"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.2.0/migrate-0.2.0-linux-amd64"
      sha256 "898002d37c8015acf6f4b30e1fa90288c7a315f40a745e068ffb9066847384d9"

      def install
        bin.install "migrate-#{version}-linux-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/migrate/releases/download/v0.2.0/migrate-0.2.0-linux-arm64"
      sha256 "9f63733f9c2668f9fd5fa6a54e07af2323382e9496ebf4c82a79ad0607d8e50a"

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
