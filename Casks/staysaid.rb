cask "staysaid" do
  version "0.21.0"
  sha256 "eb9155baa6f602c1992f767dd9fb8a0ebd2931777c3bee051bed6e48460a0932"

  url "https://github.com/giacolaiacomo/staysaid/releases/download/v#{version}/Staysaid.dmg"
  name "Staysaid"
  desc "Dictation and meeting transcripts, all on your Mac"
  homepage "https://github.com/giacolaiacomo/staysaid"

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Staysaid.app"

  uninstall quit: "it.gianlucola.vocely"

  zap trash: [
    "~/Library/Application Support/Staysaid",
    "~/Library/Preferences/it.gianlucola.vocely.plist",
  ]

  caveats <<~EOS
    The first launch walks you through the permissions and downloads the models (about 2.5 GB, once).
    Meeting transcripts are plain Markdown files in ~/Staysaid; uninstalling does not remove them.
  EOS
end
