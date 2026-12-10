# typed: false
# frozen_string_literal: true

class Migrate < Formula
  desc "Versioned SQL migrations for Go: batches, rollback and schema diff"
  homepage "https://github.com/linzeyan/migrate"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.6.0/migrate-0.6.0-darwin-amd64"
      sha256 "654906709bc8aac5fb3dadefd673b7c8887cdff1de72a239fc7d2787702aed0d"

      def install
        bin.install "migrate-#{version}-darwin-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/linzeyan/migrate/releases/download/v0.6.0/migrate-0.6.0-darwin-arm64"
      sha256 "1f5c9dfa2f4b1ece0618d92bc2b69f5703c8b4affa9a814c9b4f6ac5573f5cba"

      def install
        bin.install "migrate-#{version}-darwin-arm64" => "migrate"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/linzeyan/migrate/releases/download/v0.6.0/migrate-0.6.0-linux-amd64"
      sha256 "021e91248d4fa091ab0ea877b51194a13565cec807e48d7cd3e6779afdf54cf8"

      def install
        bin.install "migrate-#{version}-linux-amd64" => "migrate"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/linzeyan/migrate/releases/download/v0.6.0/migrate-0.6.0-linux-arm64"
      sha256 "f2742017b2b406d2c9adc9c909ca08b3e42c62f3c636817851a12b5a6ead52a8"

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
