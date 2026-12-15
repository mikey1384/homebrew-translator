cask "stage5-translator" do
  arch arm: "arm64", intel: "x64"

  version "1.37.0"
  sha256 arm:   "4f499abbbde9e708421a1847d5828c9bdc00079ab627e829a775616a45f15377",
         intel: "ab46a9c34b574723ec46a198b889fd443a87173db272da56eb125c2d76c31b53"

  url "https://github.com/mikey1384/translator/releases/download/v#{version}/Translator-#{version}-darwin-#{arch}.zip",
      verified: "github.com/mikey1384/translator/"
  name "Translator"
  desc "Video discovery, subtitle translation, editing, dubbing, and export workstation"
  homepage "https://translator.tools/"

  livecheck do
    url :url
    regex(/^v(\d+\.\d+\.\d+)(?:-mac)?$/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Translator.app"
end
