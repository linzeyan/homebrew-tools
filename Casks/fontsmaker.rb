cask "fontsmaker" do
  version "0.2.1"
  sha256 "ca9b9819749228f88279d0bb59252ad71479ba2356058f3a75b7b414c7324192"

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
