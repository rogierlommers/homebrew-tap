cask "fossip" do
  version "0.2.0"
  sha256 "43974c91d04c3f798515031a9b53163c9988995f7d4b4a60b4f2b4510959c023"

  url "https://github.com/rogierlommers/fossip/releases/download/macos-v#{version}/Fossip-#{version}.zip"
  name "Fossip"
  desc "Podcast player for a self-hosted Fossip server"
  homepage "https://github.com/rogierlommers/fossip"

  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sequoia

  app "Fossip.app"

  zap trash: [
    "~/Library/Application Scripts/org.rogierlommers.fossip.macos",
    "~/Library/Containers/org.rogierlommers.fossip.macos",
  ]

  caveats <<~EOS
    Fossip needs a running Fossip server. To set one up, see:
      https://github.com/rogierlommers/fossip
  EOS
end
