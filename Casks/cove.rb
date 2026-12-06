cask "cove" do
  version "0.1.0"
  sha256 "ff55bcb9c0eb668ec7f98d786f60b819007994f28b3714a6e115887b530e0387"

  url "https://github.com/rakshit087/cove/releases/download/v#{version}/Cove-#{version}.dmg"
  name "Cove"
  desc "Native desktop app for Colima"
  homepage "https://github.com/rakshit087/cove"

  livecheck do
    url "https://rakshit087.github.io/cove/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on formula: "colima"

  app "Cove.app"

  caveats <<~EOS
    Cove is not signed by Apple yet. Before the first launch, run:
      xattr -dr com.apple.quarantine #{appdir}/Cove.app
    or open it once and click Open Anyway in System Settings > Privacy & Security.
  EOS

  zap trash: [
    "~/Library/Application Support/io.github.rakshit087.cove",
    "~/Library/Caches/io.github.rakshit087.cove",
    "~/Library/HTTPStorages/io.github.rakshit087.cove",
    "~/Library/Preferences/io.github.rakshit087.cove.plist",
    "~/Library/Saved Application State/io.github.rakshit087.cove.savedState",
  ]
end
