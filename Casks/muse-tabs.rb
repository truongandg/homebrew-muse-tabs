cask "muse-tabs" do
  version "1.5.11"
  sha256 "602021618279432fec3d4513261e3723cdb744e153ed342a4b3988844718cc7f"

  url "https://storage.muoi.one/f/public/musetabs/Muse-Tabs-#{version}-arm64.dmg"
  name "Muse Tabs"
  desc "Run multiple Muse accounts in one app, each tab isolated"
  homepage "https://tabs.muoi.one/"

  auto_updates true
  depends_on arch: :arm64

  app "Muse Tabs.app"

  zap trash: [
    "~/Library/Application Support/Muse Tabs",
    "~/Library/Caches/com.muoi.musetabs",
    "~/Library/Preferences/com.muoi.musetabs.plist",
    "~/Library/Saved Application State/com.muoi.musetabs.savedState",
  ]

  caveats <<~EOS
    Muse Tabs is not signed with an Apple Developer certificate.
    On first launch, right-click the app and choose Open.
  EOS
end

