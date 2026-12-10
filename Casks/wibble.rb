cask "wibble" do
  version "0.1.7"
  sha256 "473a189bdf5b9f8c21945b8565ad26dd0c57d8206808fc6913139f4e6898adc5"

  url "https://wibble.pet/dl/Wibble-#{version}.dmg"
  name "Wibble"
  desc "Small 3D creature that lives on your desktop"
  homepage "https://wibble.pet"

  livecheck do
    url "https://wibble.pet/appcast.xml"
    strategy :sparkle, &:short_version
  end

  # Sparkle updates the app in place; Homebrew leaves it to it.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Wibble.app"

  # It has no Dock icon to quit it from: Homebrew asks it to.
  uninstall quit: "pet.wibble.app"

  zap trash: [
    "~/Library/Application Support/Wibble",
    "~/Library/Caches/pet.wibble.app",
    "~/Library/HTTPStorages/pet.wibble.app",
    "~/Library/HTTPStorages/pet.wibble.app.binarycookies",
    "~/Library/Logs/Wibble",
    "~/Library/Preferences/pet.wibble.app.plist",
    "~/Library/Saved Application State/pet.wibble.app.savedState",
    "~/.local/share/wibble",
  ]
end
