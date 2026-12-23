cask "staysaid" do
  version "0.24.0"
  sha256 "7340d1ab3818a0bb31ee0002bebe07724203a184616954e96d22ed836243d2bb"

  url "https://github.com/giacolaiacomo/staysaid/releases/download/v#{version}/Staysaid.dmg"
  name "Staysaid"
  desc "Dictation and meeting transcripts, all on your Mac"
  homepage "https://github.com/giacolaiacomo/staysaid"

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Staysaid.app"

  uninstall quit: "it.gianlucola.staysaid"

  zap trash: [
    "~/Library/Application Support/Staysaid",
    "~/Library/Preferences/it.gianlucola.staysaid.plist",
  ]

  caveats <<~EOS
    The first launch walks you through the permissions and downloads the models (about 2.5 GB, once).
    Meeting transcripts are plain Markdown files in ~/Staysaid; uninstalling does not remove them.
  EOS
end
