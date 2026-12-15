cask "stage5-translator" do
  arch arm: "arm64", intel: "x64"

  version "1.36.3"
  sha256 arm:   "82cc0c62fc2399782507e2ea33d3029bec22f809e0d2218942ab7c7416f375e4",
         intel: "b1296892d9a9ca7754fea2afc162c81cb9494b874a2dad9d6497b7093c1751b1"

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
