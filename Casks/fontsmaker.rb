cask "fontsmaker" do
  version "0.2.0"
  sha256 "ac49aa838aeaccaace17fcd1bde3068112644b624096d2cd9022dd10e69b757f"

  url "https://github.com/linzeyan/FontsMaker/releases/download/v#{version}/FontsMaker-#{version}-macos-universal.zip"
  name "FontsMaker"
  desc "Make reading fonts: embolden, pseudo-vertical and simplified-to-traditional"
  homepage "https://github.com/linzeyan/FontsMaker"

  depends_on macos: :sonoma

  app "FontsMaker.app"

  # The app carries only an ad-hoc signature, so Gatekeeper blocks it on first
  # launch while the quarantine flag is set.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/FontsMaker.app"]
  end

  # Holds the font library and the fonts installed to this Mac.
  zap trash: [
    "~/Library/Application Support/FontsMaker",
    "~/Library/Preferences/app.fontsmaker.FontsMaker.plist",
  ]
end
