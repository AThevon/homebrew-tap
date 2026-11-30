cask "wibble" do
  version "0.1.4"
  sha256 "f50880731fadac90ff10e6543d4839b629c8f2798c25f34bb8b17b9b3816cac7"

  url "https://wibble.pet/dl/Wibble-#{version}.dmg"
  name "Wibble"
  desc "Small 3D creature that lives on your desktop"
  homepage "https://wibble.pet"

  livecheck do
    url "https://wibble.pet/appcast.xml"
    strategy :sparkle
  end

  # Sparkle updates the app in place; Homebrew leaves it to it.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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
  ]
end
