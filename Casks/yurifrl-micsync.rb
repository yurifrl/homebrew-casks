cask "yurifrl-micsync" do
  version "1.0.6"
  sha256 "42c4b2102af1e5836a6b5ae040c25cb7ea78a69bba9d1136c707cd35727f450e"

  url "https://github.com/yurifrl/MicSync/releases/download/v#{version}/MicSync-#{version}.dmg"
  name "MicSync"
  desc "Menu bar app that syncs mic mute state across Google Meet and Slack huddles"
  homepage "https://github.com/yurifrl/MicSync"

  depends_on macos: :ventura

  app "MicSync.app"

  zap trash: [
    "~/Library/Application Support/com.yurifrl.micsync",
    "~/Library/Caches/com.yurifrl.micsync",
    "~/Library/Preferences/com.yurifrl.micsync.plist",
  ]
end
