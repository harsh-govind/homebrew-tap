cask "gitbar" do
  version "1.2.0"
  sha256 "ab55f4a940b8e671462b3faec785348d7260ad848e31644261bdd59566e37b28"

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
