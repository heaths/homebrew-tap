cask "forge-inbox" do
  version "0.4.0"
  sha256 "601f0b8afa5648584586d6ee0193dec24d0da77b4d7693fb44d1ed28af3f06b6"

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
