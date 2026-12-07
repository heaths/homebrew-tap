cask "forge-inbox" do
  version "0.1.0"
  sha256 "f23aa0587af7f8d71ae33c995ba76f49b632833585d61fd33cde6ef5c3b903e8"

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
