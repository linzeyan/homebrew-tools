# typed: false
# frozen_string_literal: true

class Migrate < Formula
  desc "Versioned SQL migrations for Go: batches, rollback and schema diff"
  homepage "https://github.com/linzeyan/migrate"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.9.0/migrate-0.9.0-darwin-amd64"
      sha256 "6592f9ea997bc60cfb2a7561b6a8b6f0e0cccf0ddc7bbf2503f6fc58a76bc7b2"

      def install
        bin.install "migrate-#{version}-darwin-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/migrate/releases/download/v0.9.0/migrate-0.9.0-darwin-arm64"
      sha256 "f17be9001f1c7a5a932c53f8a8a49e9a3298e89c1905737d70c190563a8b6c5e"

      def install
        bin.install "migrate-#{version}-darwin-arm64" => "migrate"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.9.0/migrate-0.9.0-linux-amd64"
      sha256 "505b4008174b2194cd1b441b5fa6419ca7cd037caab9975c2216456584c27a3e"

      def install
        bin.install "migrate-#{version}-linux-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/migrate/releases/download/v0.9.0/migrate-0.9.0-linux-arm64"
      sha256 "0c95a066a0e565194055337b671f02d31a0d30cc09690c91d41b0eb8d3559950"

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
