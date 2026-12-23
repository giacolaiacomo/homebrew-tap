cask "staysaid" do
  version "0.25.0"
  sha256 "51c9fba99b48ddfadea92e2a069297312449583c753236c08abfc9cbf17ef196"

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
