cask "forge-inbox" do
  version "0.4.1"
  sha256 "08e017e2c3078c9059cc1b4c9a41af2c5d82a776c6665fb456e62dd9013b28b8"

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
