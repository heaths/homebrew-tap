cask "forge-inbox" do
  version "0.5.0"
  sha256 "a9a59f56b6ff1bbf3ff67c3739fba615aab3448c43fe10494b7c8adb30081d13"

  url "https://github.com/heaths/forgeinbox/releases/download/v#{version}/ForgeInbox-#{version}.dmg"
  name "Forge Inbox"
  desc "Menu bar inbox for forge notifications"
  homepage "https://github.com/heaths/forgeinbox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Forge Inbox.app"

  zap trash: "~/Library/Containers/dev.heaths.ForgeInbox"
end
