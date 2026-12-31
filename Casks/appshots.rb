cask "appshots" do
  version "1.0.4"
  sha256 "6c1e95b683b2bd8f875467605e78b68de273e5019a30afe9aef370de6a535b35"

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
