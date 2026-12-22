cask "vocely" do
  version "0.13.0"
  sha256 "a9e5751ef37a2a22cd6f4edb9d149d7a2cc0f66685bc8c862ce8c977d508f8f4"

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
