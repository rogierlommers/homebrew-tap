cask "fossip" do
  version "0.1.0"
  sha256 "918bc730b06d3a91d5b57c3baa091c5152d46e5e467526ac90007f90309979df"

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
