cask "yt-local-downloader" do
  version "1.2026.320"
  sha256 "b25f2866ae1372cb357e1715674744edd46c2a1d67445315131858ff13ef3ffa"

  url "https://malkindev.com/downloads/YT-Local-Downloader-#{version}.dmg"
  name "YT Local Downloader"
  desc "Downloads YouTube videos to a local folder"
  homepage "https://malkindev.com/yt-downloader/"

  livecheck do
    url :homepage
    regex(/YT-Local-Downloader-(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: ">= :monterey"

  app "YT Local Downloader.app"

  # The app keeps no data of its own; these are what macOS, WebKit and the
  # bundled yt-dlp create while it runs.
  zap trash: [
    "~/.cache/yt-dlp",
    "~/Library/Application Support/com.local.youtubelocaldownloader",
    "~/Library/Caches/com.local.youtubelocaldownloader",
    "~/Library/HTTPStorages/com.local.youtubelocaldownloader",
    "~/Library/Preferences/com.local.youtubelocaldownloader.plist",
    "~/Library/Saved Application State/com.local.youtubelocaldownloader.savedState",
    "~/Library/WebKit/com.local.youtubelocaldownloader",
  ]
end
