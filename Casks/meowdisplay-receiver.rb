cask "meowdisplay-receiver" do
  version "2.2.0"
  sha256 "201fa72e6a2b25d7161cdddc5749e70ea4a4871962b544ba845a7ca7476a6967"

  url "https://github.com/raiseCatError/meowdisplay/releases/download/v#{version}/MeowDisplayReceiver.dmg"
  name "MeowDisplay Receiver"
  desc "Receiver that turns a spare computer into a MeowDisplay screen"
  homepage "https://meowdisplay.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "MeowDisplay Receiver.app"

  uninstall quit: "com.raisecaterror.meowdisplay.mac.receiver"

  zap trash: [
    "~/Library/Caches/com.raisecaterror.meowdisplay.mac.receiver",
    "~/Library/HTTPStorages/com.raisecaterror.meowdisplay.mac.receiver",
    "~/Library/Preferences/com.raisecaterror.meowdisplay.mac.receiver.plist",
    "~/Library/Saved Application State/com.raisecaterror.meowdisplay.mac.receiver.savedState",
  ]
end
