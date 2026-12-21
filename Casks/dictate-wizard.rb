cask "dictate-wizard" do
  version "2.1.0"
  sha256 "d098064e74a252ee8571e78f4af72239499e989dba58cc8a22b22ac3bcb27589"

  url "https://dictatewizard.com/downloads/DictateWizard-#{version}-universal.dmg"
  name "DictateWizard"
  desc "Fast local macOS voice dictation with AI agent self-healing dictionary"
  homepage "https://dictatewizard.com/"

  livecheck do
    url "https://dictatewizard.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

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
