cask "flowbar" do
  version :latest
  sha256 :no_check

  url "https://flowbar.dev/download/FlowBar-0.1.0.dmg"
  name "FlowBar"
  desc "One-tap buttons under Claude Code for links, commands, keys and shipping"
  homepage "https://flowbar.dev/"

  auto_updates true
  depends_on macos: :ventura

  app "FlowBar.app"

  zap trash: [
    "~/.flowbar",
    "~/Library/Caches/dev.flowbar.mac",
    "~/Library/Preferences/dev.flowbar.mac.plist",
  ]
end
