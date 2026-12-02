cask "ai-status-bar" do
  version "0.2.2"
  sha256 "5af554db1a2f5d6e4a309ea9959290070f6d6272afcd9649dd270378ebaa5f01"

  url "https://github.com/sshykvlv/ai-status-bar/releases/download/v#{version}/AIStatusBar.zip",
      verified: "github.com/sshykvlv/ai-status-bar/"
  name "AI Status Bar"
  desc "Menu-bar app showing remaining Claude, Codex, Grok and Antigravity usage limits"
  homepage "https://aistatusbar.ykv.lv"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "AIStatusBar.app"

  zap trash: [
    "~/Library/Caches/lv.ykv.aistatusbar",
    "~/Library/Preferences/lv.ykv.aistatusbar.plist",
    "~/Library/Saved Application State/lv.ykv.aistatusbar.savedState",
  ]
end
