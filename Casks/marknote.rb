cask "marknote" do
  version "0.11.0"
  sha256 "90f3a49a72ae007f0cefcf617a70edc23b87d0997d947719ed1e48c6c97a8276"

  url "https://github.com/Cacao-s/marknote-official/releases/download/v#{version}/MarkNote_aarch64.app.tar.gz"
  name "marknote"
  desc "A modern, local-first WYSIWYG Markdown editor built with Tauri, React, and CodeMirror 6."
  homepage "https://marknote.pages.dev"

  depends_on arch: :arm64

  app "MarkNote.app"
end