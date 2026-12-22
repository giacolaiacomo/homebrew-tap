cask "staysaid" do
  version "0.19.0"
  sha256 "c832681abea35c3427e1daa6f261e6ba0ee88d66f595ae415b5faa01641d6eba"

  url "https://github.com/giacolaiacomo/staysaid/releases/download/v#{version}/Staysaid.dmg"
  name "Staysaid"
  desc "Dictation and meeting transcripts, all on your Mac"
  homepage "https://github.com/giacolaiacomo/staysaid"

  auto_updates true
  conflicts_with cask: "vocely"
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Staysaid.app"

  uninstall quit: "it.gianlucola.vocely"

  zap trash: [
    "~/Library/Application Support/Vocely",
    "~/Library/Preferences/it.gianlucola.vocely.plist",
  ]

  caveats <<~EOS
    Staysaid was called Vocely until version 0.17.
    The first launch walks you through the permissions and downloads the models (about 2.5 GB, once).
    Meeting transcripts are plain Markdown files in ~/Staysaid; uninstalling does not remove them.
  EOS
end
