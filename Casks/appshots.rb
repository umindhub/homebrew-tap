cask "appshots" do
  version "1.0.0"
  sha256 "4e27a3a65a4ce8cc06e3913bf2b26489b434b2299c16224d4361cb4a94ead931"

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
