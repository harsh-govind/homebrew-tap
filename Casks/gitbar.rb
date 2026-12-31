cask "gitbar" do
  version "1.2.1"
  sha256 "c4f030a2c2f41ebbc26496b3af5f7a9504c8b58de6ca6cab0627ab24e8b9567b"

  url "https://github.com/harsh-govind/gitbar/releases/download/v#{version}/GitBar.zip"
  name "GitBar"
  desc "Git client that lives in the menu bar"
  homepage "https://github.com/harsh-govind/gitbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "GitBar.app"

  uninstall quit: "app.gitbar.GitBar"

  zap trash: "~/Library/Preferences/app.gitbar.GitBar.plist"

  caveats <<~EOS
    GitBar isn't notarized by Apple, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security
    and choose Open Anyway.
  EOS
end
