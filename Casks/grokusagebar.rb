cask "grokusagebar" do
  version "0.2.10"
  sha256 "379d93d44e3c81b8c2e520b8be31cff48bc4898da2ed9ce7889db9357885653d"

  url "https://github.com/SergioComeron/GrokUsageBar/releases/download/v#{version}/GrokUsageBar-#{version}-macos-notarized.zip"
  name "GrokUsageBar"
  desc "Menu bar app showing Grok Build weekly usage"
  homepage "https://sergiocomeron.com/grokusagebar/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "GrokUsageBar.app"

  uninstall launchctl: "com.sergiocomeron.GrokUsageBar.login",
            quit:      "com.sergiocomeron.GrokUsageBar"

  zap trash: [
    "~/Library/Caches/com.sergiocomeron.GrokUsageBar",
    "~/Library/HTTPStorages/com.sergiocomeron.GrokUsageBar",
    "~/Library/HTTPStorages/com.sergiocomeron.GrokUsageBar.binarycookies",
    "~/Library/LaunchAgents/com.sergiocomeron.GrokUsageBar.login.plist",
    "~/Library/Preferences/com.sergiocomeron.GrokUsageBar.plist",
  ]
end
