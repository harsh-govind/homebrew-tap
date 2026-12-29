cask "gitbar" do
  version "1.1.0"
  sha256 "7b18050a49b7993a0680b458d63a769c200bb428eb35dab83163797efab1db01"

  url "https://github.com/harsh-govind/gitbar/releases/download/v#{version}/GitBar.zip"
  name "GitBar"
  desc "Git client that lives in the menu bar"
  homepage "https://github.com/harsh-govind/gitbar"

  livecheck do
    url :url
    strategy :github_latest
  end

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
