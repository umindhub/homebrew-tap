cask "appshots" do
  version "1.0.1"
  sha256 "e19a7a8df6f9c4d8acef021485531a01d143049c13b53adf09f489ca74c5f8fd"

  url "https://github.com/umindhub/AppShots/releases/download/v#{version}/AppShots-#{version}.dmg"
  name "AppShots"
  desc "AppShots for macOS"
  homepage "https://github.com/umindhub/AppShots"

  # Track latest non-prerelease GitHub release
  livecheck do
    url :url
    strategy :github_latest
  end

  # macOS 15 Sequoia or later (bare symbol = minimum)
  depends_on macos: :sequoia

  app "AppShots.app"
end
