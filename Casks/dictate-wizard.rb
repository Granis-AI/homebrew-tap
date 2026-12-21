cask "dictate-wizard" do
  version "2.0.1"
  sha256 "7b54d83cc16dae28e9a3427cbfc3ee95a2251f6f6a50311f2aa7dfab439ddf10"

  url "https://dictatewizard.com/downloads/DictateWizard-#{version}-universal.dmg"
  name "DictateWizard"
  desc "Fast local macOS voice dictation with AI agent self-healing dictionary"
  homepage "https://dictatewizard.com/"

  livecheck do
    url "https://dictatewizard.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "DictateWizard.app"
  binary "#{appdir}/DictateWizard.app/Contents/MacOS/dictate-wizard-cli", target: "dictate-wizard"
  binary "#{appdir}/DictateWizard.app/Contents/MacOS/dictate-wizard-cli", target: "dw"

  uninstall quit: "ai.granis.dictatewizard"

  zap trash: [
    "~/.config/dictate-wizard",
    "~/Library/Application Support/DictateWizard",
    "~/Library/Caches/ai.granis.dictatewizard",
    "~/Library/Preferences/ai.granis.dictatewizard.plist",
    "~/Library/Saved Application State/ai.granis.dictatewizard.savedState",
  ]
end
