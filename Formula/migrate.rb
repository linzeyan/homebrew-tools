# typed: false
# frozen_string_literal: true

class Migrate < Formula
  desc "Versioned SQL migrations for Go: batches, rollback and schema diff"
  homepage "https://github.com/linzeyan/migrate"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.5.0/migrate-0.5.0-darwin-amd64"
      sha256 "3cb8bf25d8c7a06639106f038880b5a445b276d3b986a74e9519048277d6c096"

      def install
        bin.install "migrate-#{version}-darwin-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/migrate/releases/download/v0.5.0/migrate-0.5.0-darwin-arm64"
      sha256 "07d78e3d74f0fa7351994f191d0491d5eb73978f9a9a02a5f1a4ed4da50cd15f"

      def install
        bin.install "migrate-#{version}-darwin-arm64" => "migrate"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.5.0/migrate-0.5.0-linux-amd64"
      sha256 "43288d1c96a6f7c8069b509c03b7567547d86f767c0ae42ec4a77d46ee65efd8"

      def install
        bin.install "migrate-#{version}-linux-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/migrate/releases/download/v0.5.0/migrate-0.5.0-linux-arm64"
      sha256 "d916715cc1105ff3f620c3e32716652fe334c5e8b815f03943fba1417039eb24"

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
