cask "2d-games" do
  version "1.0.0"
  sha256 "fa891656f8791497a7e22c27a4548601cfd2b7af4772268bcf8b84fbf87a673b"

  url "https://github.com/jo95017/2Dgames/releases/download/mac-#{version}/2d-games-#{version}-mac.zip"
  name "2D Games"
  desc "Collection of retro-style games for children and grown-ups"
  homepage "https://github.com/jo95017/2Dgames"

  livecheck do
    url "https://github.com/jo95017/2Dgames.git"
    regex(/^mac-(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  depends_on arch: :arm64
  depends_on :macos

  suite "2D Games"

  zap trash: [
    "~/Library/Application Support/brick-bounce",
    "~/Library/Application Support/castle-cannon",
    "~/Library/Application Support/clean-plate",
    "~/Library/Application Support/creature-detective",
    "~/Library/Application Support/fairy-lights",
    "~/Library/Application Support/gem-drop",
    "~/Library/Application Support/legion-bridge",
    "~/Library/Application Support/moon-cheese",
    "~/Library/Application Support/moon-guard",
    "~/Library/Application Support/museum-night-1",
    "~/Library/Application Support/museum-night-2",
    "~/Library/Application Support/museum-night-3",
    "~/Library/Application Support/picnic-chess",
    "~/Library/Application Support/playground-tag",
    "~/Library/Application Support/river-hop",
    "~/Library/Application Support/robot-orders",
    "~/Library/Application Support/snail-trail",
    "~/Library/Application Support/stamp-mystery",
    "~/Library/Application Support/storm-petrel",
    "~/Library/Application Support/tea-tray-derby",
    "~/Library/Application Support/tile-palace",
    "~/Library/Application Support/word-rocket",
  ]
end
