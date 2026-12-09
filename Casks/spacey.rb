cask "spacey" do
  version "0.3.0"
  sha256 "0b2f5b2dfe83015eddc3c6815f9d5c303771cc5dc86dad29c6bdc1b23b1ff8fb"

  url "https://github.com/rakshit087/spacey/releases/download/v#{version}/Spacey-#{version}.dmg"
  name "Spacey"
  name "Spacey: Cleaner for Mac"
  desc "Calm, careful disk cleaner that shows every file before it goes"
  homepage "https://rakshit087.github.io/spacey/"

  livecheck do
    url "https://rakshit087.github.io/spacey/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Spacey.app"

  zap trash: [
    "~/.config/spacey",
    "~/Library/Application Support/com.rakshit087.spacey",
    "~/Library/Caches/com.rakshit087.spacey",
    "~/Library/HTTPStorages/com.rakshit087.spacey",
    "~/Library/Preferences/com.rakshit087.spacey.plist",
    "~/Library/Saved Application State/com.rakshit087.spacey.savedState",
    "~/Library/WebKit/com.rakshit087.spacey",
  ]
end
