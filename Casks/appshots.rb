cask "appshots" do
  version "1.0.5"
  sha256 "caf4a4c64a8b79cc308a7600cf08901f57fa49b7c2fe26e6ec6306b5375005aa"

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
