cask "appshots" do
  version "1.0.3"
  sha256 "da005b16aa6cb2b4c4d6cfabb4ae38a74a84a280facb1aa68234bcd26ffa6061"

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
