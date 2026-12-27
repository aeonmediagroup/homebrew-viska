cask "viska" do
  version "0.9.10"
  sha256 "12a33803234290e52d38a69f00f7b636b1c9ebfbf1fcb866e3c6bdc1b76ae53b"

  url "https://github.com/aeonmediagroup/viska/releases/download/v#{version}/Viska_#{version}_macos-arm64.dmg",
      verified: "github.com/aeonmediagroup/viska/"
  name "Viska"
  desc "Speech-to-text dictation using local Whisper models"
  homepage "https://getviska.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Viska.app"

  uninstall launchctl: "se.idealvision.viska.host",
            quit:      "se.idealvision.viska"

  zap trash: [
    "~/Library/Application Support/viska",
    "~/Library/Caches/se.idealvision.viska",
    "~/Library/Caches/viska",
    "~/Library/LaunchAgents/se.idealvision.viska.host.plist",
    "~/Library/Preferences/se.idealvision.viska.plist",
    "~/Library/Saved Application State/se.idealvision.viska.savedState",
  ]
end
