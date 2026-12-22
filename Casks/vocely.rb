cask "vocely" do
  version "0.12.0"
  sha256 "0de37e3faa11d4dbc727b810591df32fb6438d33d80aca29011e6c858a1c4ad9"

  url "https://github.com/giacolaiacomo/vocely/releases/download/v#{version}/Vocely.dmg"
  name "Vocely"
  desc "Dictation and meeting transcripts, all on your Mac"
  homepage "https://github.com/giacolaiacomo/vocely"

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Vocely.app"

  uninstall quit: "it.gianlucola.vocely"

  zap trash: [
    "~/Library/Application Support/Vocely",
    "~/Library/Preferences/it.gianlucola.vocely.plist",
  ]

  caveats <<~EOS
    The first launch walks you through the permissions and downloads the models (about 2.5 GB, once).
    Meeting transcripts are plain Markdown files in ~/Vocely; uninstalling does not remove them.
  EOS
end
