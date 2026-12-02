cask "ai-status-bar" do
  version "0.2.3"
  sha256 "3f4bec2d45b01e279b42b41d600992b68dba5d5e583cd6406b70952196a89578"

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
