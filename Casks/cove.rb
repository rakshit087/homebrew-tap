cask "cove" do
  version "0.1.1"
  sha256 "34b2ea337c5b15a3651f98d49080d90c781d2044545d7c54cbe4390cb776642b"

  url "https://github.com/rakshit087/cove/releases/download/v#{version}/Cove-#{version}.dmg"
  name "Cove"
  desc "Native desktop app for Colima"
  homepage "https://github.com/rakshit087/cove"

  livecheck do
    url "https://rakshit087.github.io/cove/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma
  depends_on formula: "colima"

  app "Cove.app"

  zap trash: [
    "~/Library/Application Support/io.github.rakshit087.cove",
    "~/Library/Caches/io.github.rakshit087.cove",
    "~/Library/HTTPStorages/io.github.rakshit087.cove",
    "~/Library/Preferences/io.github.rakshit087.cove.plist",
    "~/Library/Saved Application State/io.github.rakshit087.cove.savedState",
  ]
end
