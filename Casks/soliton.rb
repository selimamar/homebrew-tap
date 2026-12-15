cask "soliton" do
  version "0.4.1"
  sha256 "5c4e7958e76bb0a7144ceeb0a4f49a7d49d506d2e48f1653c016280228883834"

  url "https://github.com/selimamar/soliton/releases/download/v#{version}/Soliton-#{version}.zip"
  name "Soliton"
  desc "Follow training runs and simulations while they run"
  homepage "https://github.com/selimamar/soliton"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Soliton.app"

  zap trash: "~/Library/Containers/io.github.selimamar.soliton"

  caveats <<~EOS
    Soliton isn't notarised by Apple, so macOS blocks it the first time.
    Open it once, then choose System Settings → Privacy & Security →
    Open Anyway. Or, from a terminal:
      xattr -dr com.apple.quarantine /Applications/Soliton.app

    After each update, macOS asks once more whether Soliton may read its
    server token from your keychain: choose Always Allow.
  EOS
end
