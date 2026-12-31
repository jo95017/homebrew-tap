cask "typstcot" do
  version "7.2.1,1"
  sha256 "6a7eed0edad4cbef693a643f4820ef8ad53884c7530247770299a4557e18add9"

  url "https://github.com/jo95017/TypstCot/releases/download/v#{version.csv.first}-typst.#{version.csv.second}/TypstCot-#{version.csv.first}.zip"
  name "TypstCot"
  desc "Plain-text editor with Typst support, an unofficial fork of CotEditor"
  homepage "https://github.com/jo95017/TypstCot"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)-typst\.(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on macos: :tahoe

  app "TypstCot/TypstCot.app"

  zap trash: [
    "~/Library/Application Scripts/io.github.jo95017.TypstCot",
    "~/Library/Containers/io.github.jo95017.TypstCot",
  ]
end
