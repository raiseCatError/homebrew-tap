cask "meowdisplay" do
  version "2.2.0"
  sha256 "9006068c1d0f69ce24b28ca32a78b219a999d0c83a1e0176813fd20a690e4ca4"

  url "https://github.com/raiseCatError/meowdisplay/releases/download/v#{version}/MeowDisplay.dmg"
  name "MeowDisplay"
  desc "Mirror, extend and control your desktop from phones, tablets and computers"
  homepage "https://meowdisplay.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MeowDisplay.app"

  uninstall quit: "com.raisecaterror.meowdisplay.mac"

  zap trash: [
    "~/Library/Caches/com.raisecaterror.meowdisplay.mac",
    "~/Library/HTTPStorages/com.raisecaterror.meowdisplay.mac",
    "~/Library/Preferences/com.raisecaterror.meowdisplay.mac.plist",
    "~/Library/Saved Application State/com.raisecaterror.meowdisplay.mac.savedState",
  ]
end
